"""Independent enumeration of unrestricted disjoint pairs and half-line checks."""
from collections import Counter
from itertools import combinations_with_replacement
from random import Random
from bench_shifts import brute
from distinct_shifts import _window_search, _windows, check_assignment, distinct_shifts


def verify(k,a,ds,b,expected):
    floor = k*(2*a+k-1)//2 + sum(-d for d in ds if d<0)
    # Exercise the new algorithm even when the fast formula or the earlier
    # near-equality test would decide the instance.
    complete,w,states = _window_search(k,a,ds,b,floor,None,None)
    assert complete and states>0
    if w is None:
        assert expected is None,(k,a,ds,b,expected)
        return 'infeasible'
    assert check_assignment(k,a,ds,w,b)==expected,(k,a,ds,b,w,expected)
    # Expand the witness here to check it without using the production checker.
    originals = [x for l,r in w['unpaired'] for x in range(l,r+1)]
    originals += [x for x,y in w['pairs']]
    all_labels = originals+[y for x,y in w['pairs']]
    assert len(originals)==k and sum(originals)==expected
    assert len(set(all_labels))==len(all_labels)==k+len(ds)
    assert min(all_labels)>=a and (b is None or max(all_labels)<=b)
    windows = {d:(l,r) for d,l,r in _windows(k,a,list(map(abs,ds)),b)}
    for (x,y),s in zip(w['pairs'],ds,strict=True):
        l,r = windows[abs(s)]
        assert y-x==s and l<=min(x,y)<=r and r-l+1<=8*len(ds)-7
    return 'exact'


def audit():
    stats = Counter()
    for width in range(2,12):
        a = 3-width
        for k in range(1,width):
            for m in range(1,min(4,k,width-k)+1):
                for row in combinations_with_replacement(range(1,width),m):
                    ds = [(-1)**(i+width)*x for i,x in enumerate(row)]
                    b = a+width-1
                    stats[verify(k,a,ds,b,brute(k,a,ds,b))] += 1
    print('Exhaustive bounded',sum(stats.values()),dict(stats),flush=True)
    rng = Random(29)
    stats = Counter()
    for n in range(900):
        width = rng.randrange(21,46)
        a = rng.randrange(-50,51)
        m = 1+n%3
        k = rng.randint(m,width-m)
        ds = [rng.choice([-1,1])*rng.randrange(1,width) for _ in range(m)]
        b = a+width-1
        stats[verify(k,a,ds,b,brute(k,a,ds,b))] += 1
    print('Wider bounded',sum(stats.values()),dict(stats),flush=True)
    stats = Counter()
    for m in range(1,4):
        for row in combinations_with_replacement(range(1,8),m):
            ds = [(-1)**i*x for i,x in enumerate(row)]
            a = -3
            for k in (m,2*m+3,5*m):
                # Get a feasible sum by greedy packing alone. Since the other
                # k-1 originals cost at least P(k-1), no optimal endpoint can
                # exceed the resulting bound plus the largest shift.
                used = set(range(a,a+k-m))
                value = sum(used)
                for d in ds:
                    x = a
                    while x in used or x+abs(d) in used:
                        x += 1
                    used.update((x,x+abs(d)))
                    value += x+max(0,-d)
                b = value-(k-1)*(2*a+k-2)//2+max(row)
                stats[verify(k,a,ds,None,brute(k,a,ds,b))] += 1
    print('Half-line comparison',sum(stats.values()),dict(stats),flush=True)


def compare():
    stats = Counter()
    for k,a,b in [(6,0,21),(20,0,34),(10**100,-11,None),(100,0,120)]:
        for row in combinations_with_replacement([1,2,3,4,5,7,9,12,14,16,18,19,20,21],3):
            r = distinct_shifts(k,a,list(row),b,window_states=0)
            t = distinct_shifts(k,a,list(row),b)
            assert t['status']!='bounds'
            if r['status']=='bounds':
                stats[t['status']] += 1
            else:
                assert t['status']==r['status'] and t['minimum']==r['minimum']
                stats['already decided'] += 1
    print('Four grids',sum(stats.values()),dict(stats))


if __name__=='__main__':
    audit()
    compare()
