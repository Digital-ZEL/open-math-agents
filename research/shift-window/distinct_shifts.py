"""Minimize a sum of distinct integers when prescribed shifts must use fresh labels.

A witness stores unpaired labels as disjoint closed intervals. A pair [u,v]
means u contributes to the sum and v is the extra label u + shifts[i].
The mixed-length fallback needs at most 8m-7 starts per pair for m shifts.
The default search is capped. Pass window_states=None for uncapped search
on up to twelve shifts, after the faster formula and matching checks.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from math import gcd

THEOREM = "DistinctShifts.modular"
MAX_SLACK = 12
MAX_PAIRS = 12
STATE_LIMIT = 60000


def _need(test, message):
    if not test:
        raise ValueError(message)


def _domain(count, lower, shifts, upper, sum_limit):
    _need(type(count) is int and count>=0 and type(lower) is int, "integer count >= 0 and lower required")
    _need(type(shifts) is list and all(type(d) is int for d in shifts), "shifts must be a list of integers")
    _need(upper is None or type(upper) is int and upper>=lower, "invalid upper endpoint")
    _need(sum_limit is None or type(sum_limit) is int, "sum_limit must be an integer")


def check_assignment(count, lower, shifts, witness, upper=None):
    """Check the exact objective without expanding any long intervals."""
    _domain(count,lower,shifts,upper,None)
    _need(type(witness) is dict and set(witness)=={"pairs","unpaired"}, "expected pairs and unpaired")
    pairs, unpaired = witness["pairs"], witness["unpaired"]
    _need(type(pairs) is list and len(pairs)==len(shifts) and type(unpaired) is list, "wrong array lengths")
    def row(item):
        _need(type(item) is list and len(item)==2 and all(type(x) is int for x in item), "expected integer pairs")
        return item
    spans = []
    total = 0
    used = len(shifts)
    for pair,d in zip(pairs,shifts,strict=True):
        u,v = row(pair)
        _need(v-u==d, "wrong signed difference")
        spans.extend([(u,u),(v,v)])
        total += u
    for segment in unpaired:
        a,b = row(segment)
        _need(a<=b, "empty interval")
        spans.append((a,b))
        used += b-a+1
        total += (a+b)*(b-a+1)//2
    _need(used==count, "wrong number of original labels")
    previous = lower-1
    for a,b in sorted(spans):
        _need(a>previous and (upper is None or b<=upper), "overlap or label outside interval")
        previous = b
    return total


def _cut(r, running, modulus):
    b = r % modulus
    gain = b*(modulus-b)
    return dict(pairs=r,length_sum=running,gcd=modulus,
                residue_gain=gain,excess_at_least=(r*r+gain-running+1)//2)


def _prefixes(lengths):
    """Check all prefixes and also homogeneous divisor classes on short inputs."""
    running = modulus = bound = 0
    steps = []
    for r,d in enumerate(lengths,1):
        running += d
        modulus = gcd(modulus,d)
        step = _cut(r,running,modulus)
        bound = max(bound,step["excess_at_least"])
        steps.append(step)
    # A long shift with a large common divisor can help even after a shorter
    # incommensurate shift has reduced the prefix gcd to one.
    extra = None
    if len(lengths)<=32:
        divisors = set()
        for d in lengths:
            divisors.update({d,*(gcd(d,g) for g in divisors)})
            if len(divisors)>256:
                break
        for g in sorted(divisors-{1}):
            group = [d for d in lengths if d%g==0]
            running = modulus = 0
            for r,d in enumerate(group,1):
                running += d
                modulus = gcd(modulus,d)
                step = _cut(r,running,modulus)
                if step["excess_at_least"]>bound:
                    bound = step["excess_at_least"]
                    extra = dict(step,lengths=group[:r])
    return bound,steps,extra


def _tails(n,delta,first):
    """All increasing sets of n labels with sum P(n) + delta, in order."""
    def partitions(k,left,cap):
        if not left:
            yield (0,)*k
        elif k:
            for x in range(min(cap,left),0,-1):
                if left-x <= (k-1)*x:
                    for p in partitions(k-1,left-x,x):
                        yield p+(x,)
    for extras in partitions(n,delta,delta):
        yield tuple(first+i+x for i,x in enumerate(extras))


def _witness(shifts,first,common,singles,edges):
    groups = defaultdict(list)
    for u,v in edges:
        groups[v-u].append((u,v))
    pairs = []
    for d in shifts:
        u,v = groups[abs(d)].pop()
        pairs.append([u,v] if d>0 else [v,u])
    intervals = [[first,first+common-1]] if common else []
    for v in singles:
        if intervals and intervals[-1][1]==v-1:
            intervals[-1][1] = v
        else:
            intervals.append([v,v])
    return dict(pairs=pairs,unpaired=intervals)


class _Budget(Exception):
    pass


def _search(count,lower,shifts,upper,lengths,start):
    """An unfinished level never contributes an exclusion."""
    m = len(shifts)
    spent = 0
    levels = []
    def visit():
        nonlocal spent
        if spent>=STATE_LIMIT:
            raise _Budget
        spent += 1

    @lru_cache(maxsize=12000)
    def match(points,ds):
        visit()
        if not ds:
            return ()
        if ds[-1]>points[-1]-points[0] or (sum(points)-sum(ds))%2:
            return None
        g = gcd(*ds)
        if g>1 and any(k%2 for k in Counter(x%g for x in points).values()):
            return None
        u = points[0]
        for i,d in enumerate(ds):
            if i and d==ds[i-1]:
                continue
            if u+d in points:
                rem = tuple(b for b in points[1:] if b!=u+d)
                result = match(rem,ds[:i]+ds[i+1:])
                if result is not None:
                    return ((u,u+d),)+result
        return None

    excess = start
    try:
        while m<=MAX_PAIRS:
            slack = 2*excess+sum(lengths)-m*m
            if slack>MAX_SLACK:
                break
            # Both nested sets start with this entire common prefix.
            common = max(0,count-m-slack)
            base = lower+common
            nested = 0
            for left in range(slack+1):
                for L in _tails(count-m-common,left,base):
                    lows = set(L)
                    for R in _tails(count+m-common,slack-left,base):
                        visit()
                        if (upper is not None and R and R[-1]>upper) or not lows.issubset(R):
                            continue
                        nested += 1
                        window = tuple(p for p in R if p not in lows)
                        edges = match(window,lengths)
                        if edges is not None:
                            return excess,_witness(shifts,lower,common,L,edges),levels,spent,"attained"
            levels.append(dict(excess=excess,slack=slack,nested_sets=nested))
            excess += 1
    except _Budget:
        return excess,None,levels,spent,"state_limit"
    finally:
        match.cache_clear()
    return excess,None,levels,spent,"pair_limit" if m>MAX_PAIRS else "slack_limit"


def _uniform(k,a,shifts,b,d):
    """Balance pairs across the d chains, including when the interval is tight."""
    m = len(shifts)
    h,r = divmod(m,d)
    q,s = divmod(k,d)
    # First k labels in residue j give q + [j<s] positions for original
    # labels. The last w-k labels give v + [j in cyclic interval] for mates.
    if b is None:
        v,t = h+1,0
    else:
        v,t = divmod(b-a+1-k,d)
    limit = d if q>h else s
    ranges = [(0,d)] if v>h else [(s,min(d,s+t)),(0,max(0,s+t-d))]
    extra = set()
    for lo,hi in ranges:
        extra.update(range(lo,min(limit,hi,lo+r-len(extra))))
    _need(len(extra)==r,"residue capacity")
    edges,removed = [],[]
    for j in (range(d) if h else sorted(extra)):
        many = h+int(j in extra)
        unused = q+int(j<s)-many
        first = a+j+unused*d
        for i in range(many):
            u = first+2*i*d
            edges.append((u,u+d))
            removed.append(first+i*d)
    # Compress the unused positions of the first k labels.
    intervals = []
    start = a
    for p in sorted(removed)+[a+k]:
        if start<p:
            intervals.append([start,p-1])
        start = p+1
    out = _witness(shifts,a,0,(),edges)
    out["unpaired"] = intervals
    return out


def _simple(k,a,shifts,upper,lengths):
    """First-fit gives a finite upper bound on the half-line."""
    fixed = k-len(shifts)
    start = a+fixed
    used = set()
    edges = []
    for d in lengths:
        u = start
        while u in used or u+d in used:
            u += 1
        if upper is not None and u+d>upper:
            return None
        used.update((u,u+d))
        edges.append((u,u+d))
    return _witness(shifts,a,fixed,(),edges)


def _finite(k,a,shifts,b,lengths):
    """Exact small interval fallback, with a separate state and time-independent cap."""
    width = b-a+1
    full = (1<<width)-1
    ds = lengths[::-1]
    seen = 0

    @lru_cache(None)
    def best(free):
        nonlocal seen
        if seen>=STATE_LIMIT:
            raise _Budget
        seen += 1
        i = (width-free.bit_count())//2
        if i==len(ds):
            singles = [a+j for j in range(width) if free>>j&1][:k-len(ds)]
            return sum(singles),tuple(singles),()
        d = ds[i]
        choices = free & (free>>d)
        winner = None
        while choices:
            bit = choices & -choices
            choices ^= bit
            u = a+bit.bit_length()-1
            result = best(free ^ bit ^ (bit<<d))
            if result is not None and (winner is None or u+result[0]<winner[0]):
                winner = u+result[0],result[1],((u,u+d),)+result[2]
        return winner
    try:
        row = best(full)
        return True, None if row is None else _witness(shifts,a,0,row[1],row[2]),seen
    except _Budget:
        return False,None,seen
    finally:
        best.cache_clear()


def _intervals(a, count, blocked):
    """The count cheapest labels outside a small finite set, in closed runs."""
    out = []
    for z in sorted(blocked):
        if not count:
            break
        take = min(count, z-a)
        if take:
            out.append([a,a+take-1])
            count -= take
        a = z+1
    if count:
        out.append([a,a+count-1])
    return out


def _windows(k,a,lengths,b):
    """One optimum has every low endpoint in its respective interval."""
    center = a+k-len(lengths)
    radius = 4*(len(lengths)-1)
    for d in sorted(set(lengths)):
        cap = center+radius if b is None else b-d
        yield d,max(a,min(center,cap)-radius),min(center+radius,cap)


def _window_search(k,a,shifts,b,floor,incumbent,limit):
    """Search a number of positions depending on m alone, independent of k and d.

    floor and incumbent are certified bounds in the original orientation.
    The incumbent is kept by the caller. A cutoff never raises the floor.
    """
    lengths = tuple(map(abs,shifts))
    m = len(lengths)
    correction = sum(-d for d in shifts if d<0)
    base = k*(2*a+k-1)//2+correction
    pivot = 2*(a+k)-1
    # Charge selected labels above the cheapest k and holes below the cut.
    # Twice the charge is integral. It is additive on disjoint pairs.
    def cost(x,d):
        return max(0,2*x-pivot)+max(0,pivot-2*(x+d))
    choices = {}
    for d,lo,hi in _windows(k,a,lengths,b):
        choices[d] = sorted((cost(x,d),-x) for x in range(lo,hi+1))
    groups = sorted(Counter(lengths).items(),key=lambda t:(len(choices[t[0]]),t[0]))
    order = [(d,n-i) for d,n in groups for i in range(n)]
    blocked,edges = set(),[]
    best,solution,states = incumbent,None,0

    def visit(i,start,charge,total):
        nonlocal best,solution,states
        if limit is not None and states>=limit:
            raise _Budget
        states += 1
        # Relax all unplaced pairs to single original labels.
        remaining = k-i
        stop = a+remaining
        bound = total + remaining*(2*a+remaining-1)//2 + correction
        for z in sorted(blocked):
            if z>=stop:
                break
            bound += stop-z
            stop += 1
        if best is not None and bound>=best:
            return
        if i==m:
            w = _witness(shifts,a,0,(),edges)
            w["unpaired"] = _intervals(a,remaining,blocked)
            best = check_assignment(k,a,shifts,w,b)
            _need(best==bound and best>=floor,"window witness conflicts with bound")
            solution = w
            return
        d,repeat = order[i]
        options = choices[d]
        for j in range(start,len(options)-repeat+1):
            extra,neg = options[j]
            if best is not None and (best==floor or
                    charge+repeat*extra>2*(best-base-1)):
                break
            x = -neg
            y = x+d
            if x in blocked or y in blocked:
                continue
            blocked.update((x,y))
            edges.append((x,y))
            visit(i+1,j+1 if repeat>1 else 0,charge+extra,total+x)
            edges.pop()
            blocked.remove(x)
            blocked.remove(y)
    try:
        visit(0,0,0,0)
        done = True
    except _Budget:
        done = False
    return done,solution,states


def distinct_shifts(count, lower, shifts, upper=None, sum_limit=None, witness=None,
                    window_states=60000):
    """Return a certified optimum, explicit bounds, or a proved obstruction."""
    _domain(count,lower,shifts,upper,sum_limit)
    _need(window_states is None or type(window_states) is int and window_states>=0,
          "window_states must be a nonnegative integer or null")
    given = None if witness is None else check_assignment(count,lower,shifts,witness,upper)
    out = dict(theorem=THEOREM,minimum=None,lower_bound=None,upper_bound=None)
    if given is not None:
        out["supplied_sum"] = given

    def impossible(reason):
        _need(given is None,"witness contradicts exclusion")
        out.update(status="infeasible",reason=reason)
        if sum_limit is not None:
            out["within_limit"] = False
        return out

    m = len(shifts)
    if m>count:
        return impossible("more shifts than original labels")
    if 0 in shifts:
        return impossible("a zero shift repeats its original label")
    lengths = tuple(sorted(map(abs,shifts)))
    if upper is not None:
        if count+m>upper-lower+1:
            return impossible("interval too short for disjoint labels")
        if lengths and lengths[-1]>upper-lower:
            return impossible("shift exceeds interval width")
    base = count*(2*lower+count-1)//2
    correction = sum(-d for d in shifts if d<0)
    excess,steps,extra = _prefixes(lengths)
    if extra is not None:
        out["stronger_subset"] = extra
    out.update(baseline=base,negative_correction=correction,prefixes=steps)
    if lengths and lengths[0]==lengths[-1]:
        d = lengths[0]
        if upper is not None:
            q,r = divmod(upper-lower+1,2*d)
            out["pair_capacity"] = q*d+max(0,r-d)
            if m>out["pair_capacity"]:
                return impossible("not enough disjoint pairs in the residue chains")
        candidate = _uniform(count,lower,shifts,upper,d)
    else:
        candidate = _simple(count,lower,shifts,upper,lengths)
    value = None if candidate is None else check_assignment(count,lower,shifts,candidate,upper)
    if given is not None and (value is None or given<value):
        candidate,value = witness,given
    if value==base+correction+excess:
        out.update(reason="attained residue bound",excluded_levels=[],states=0)
    else:
        excess,result,levels,spent,reason = _search(count,lower,shifts,upper,lengths,excess)
        out.update(reason=reason,excluded_levels=levels,states=spent)
        if result is not None:
            candidate = result
            value = check_assignment(count,lower,shifts,candidate,upper)
            _need(value==base+correction+excess,"internal matching error")
    floor = base+correction+excess
    if value!=floor and upper is not None and upper-lower<20:
        finished,solution,visited = _finite(count,lower,shifts,upper,lengths)
        out["finite_states"] = visited
        if finished:
            if solution is None:
                _need(candidate is None,"finite search contradicts construction")
                return impossible("exhausted disjoint pairs in finite interval")
            candidate = solution
            value = check_assignment(count,lower,shifts,candidate,upper)
            _need(value>=floor and (given is None or value<=given),"finite search conflict")
            out.update(reason="minimum over all disjoint pairs",analytic_floor=floor)
            floor = value
    if value!=floor and 0<m<=MAX_PAIRS:
        done,solution,visited = _window_search(count,lower,shifts,upper,floor,value,window_states)
        out.update(window_states=visited,window_complete=done,starts_per_pair=8*m-7,
                   window_theorem="ShiftWindow.locality")
        if solution is not None:
            candidate = solution
            value = check_assignment(count,lower,shifts,candidate,upper)
        if done:
            if value is None:
                return impossible("no matching in the complete start windows")
            out.update(reason="minimum over the complete start windows",analytic_floor=floor)
            floor = value
    out.update(lower_bound=floor,upper_bound=value)
    if candidate is not None:
        _need(value>=floor,"witness contradicts bound")
        out["witness"] = candidate
    if upper is not None and floor>count*(2*upper-count+1)//2:
        return impossible("sum bound exceeds the largest possible sum")
    if value==floor:
        out.update(status="exact",minimum=floor)
    else:
        out["status"] = "bounds"
    if sum_limit is not None:
        out["within_limit"] = False if floor>sum_limit else True if value is not None and value<=sum_limit else None
    return out


def shift_kernel(count, lower, shifts, solve=True, window_states=60000):
    """Reduce a half-line instance to O(m) labels of magnitude O(m²).

    The exact offset includes the orientation change for negative shifts.
    Each tail removal is undone with the largest unused original labels.
    The finite-interval problem need not admit this reduction.
    """
    _domain(count,lower,shifts,None,None)
    _need(type(solve) is bool,"solve must be a boolean")
    _need(window_states is None or type(window_states) is int and window_states>=0,
          "window_states must be a nonnegative integer or null")
    if len(shifts)>count or 0 in shifts:
        return dict(status="infeasible",minimum=None,
                    reason="need a different original label for each nonzero shift, with no zero shifts")
    lengths = sorted(map(abs,shifts))
    cuts = []
    m = len(lengths)
    while m:
        for q in range(m):
            gap = lengths[q]-(lengths[q-1] if q else 0)
            threshold = m+3*q-3 if q else m
            if gap>=threshold:
                cuts.append(dict(before=m,kept=q,gap=gap,threshold=threshold))
                m = q
                break
        else:
            break
    k = min(count,max(0,5*m-4))
    small = dict(count=k,lower=0,shifts=lengths[:m])
    correction = sum(-d for d in shifts if d<0)
    offset = count*(2*lower+count-1)//2 - k*(k-1)//2 + correction
    out = dict(status="reduced",model=small,offset=offset,cuts=cuts,
               prefix=count-k,negative_correction=correction,
               window_theorem="ShiftWindow.locality")
    if not solve:
        return out
    result = distinct_shifts(**small,window_states=window_states)
    _need(result["status"]!="infeasible","a half-line matching must exist")
    out.update(status=result["status"],minimum=None,lower_bound=offset+result["lower_bound"],
               reduced_minimum=result["minimum"])
    if result["status"]!="exact":
        return out
    move = lower+count-k
    edges = [(x+move,y+move) for x,y in result["witness"]["pairs"]]
    free = _intervals(lower,count-m,{z for pair in edges for z in pair})
    for step in reversed(cuts):
        tail = lengths[step["kept"]:step["before"]]
        chosen = []
        while len(chosen)<len(tail):
            l,r = free[-1]
            take = min(r-l+1,len(tail)-len(chosen))
            chosen.extend(range(r,r-take,-1))
            if take==r-l+1:
                free.pop()
            else:
                free[-1][1] -= take
        edges.extend((x,x+d) for x,d in zip(reversed(chosen),tail,strict=True))
    witness = _witness(shifts,lower,0,(),edges)
    witness["unpaired"] = free
    value = check_assignment(count,lower,shifts,witness)
    _need(value==out["lower_bound"],"lifted cost disagrees with the reduction")
    out.update(minimum=value,upper_bound=value,witness=witness)
    return out
