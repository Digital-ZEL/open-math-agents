"""Exact half-line minima from the verified ten-shift exception table."""
from collections import defaultdict
from functools import lru_cache
from hashlib import sha256
from math import gcd
from pathlib import Path
from zipfile import ZipFile

DIGEST = "c8cb5e383124586abe54d822bf3f407bf980e12696ca55668b9ad6342abbdc6e"


@lru_cache(maxsize=1)
def _table():
    source = Path(__file__).resolve()
    if source.with_name("exceptions.txt").is_file():
        data = source.with_name("exceptions.txt").read_bytes()
    else:
        archive = source.parents[1]/"references"/"shift-table-2026-12-29.zip"
        with ZipFile(archive) as z:
            data = z.read("shift-table/exceptions.txt")
    if sha256(data).hexdigest() != DIGEST:
        raise ValueError("shift table digest mismatch")
    out = {}
    for row in data.splitlines():
        m, value, *lengths = map(int, row.split())
        if m != len(lengths):
            raise ValueError("malformed row")
        out[tuple(lengths)] = value
    if len(out) != 31828:
        raise ValueError("incomplete shift table")
    return out


def _reduce(ds):
    """Use the earlier half-line gap lemma only when more than ten pairs remain."""
    size = len(ds)
    while size > 10:
        for j in range(size):
            gap = ds[j] - (ds[j-1] if j else 0)
            if gap >= (size+3*j-3 if j else size):
                size = j
                break
        else:
            break
    return size


def _starts(ds, value):
    """Optional construction with the known cost. No negative result is inferred."""
    m = len(ds)
    used, lows = set(), []
    def search(i, left, charge, slack):
        if i == m:
            return left == 0
        d = ds[i]
        hi = min(m-1+(charge+1)//2, left, 2*m-1+slack-d)
        if i and ds[i-1] == d:
            hi = min(hi, lows[-1]-1)
        lo = max(0, m-d-(charge+1)//2)
        for x in range(hi, lo-1, -1):
            y = x+d
            if x in used or y in used:
                continue
            cost = max(0,2*x-2*m+1)+max(0,2*m-1-2*y)
            extra = max(0,x-2*m+1)+max(0,y-2*m+1)
            if cost > charge or extra > slack:
                continue
            used.update((x,y))
            lows.append(x)
            if search(i+1, left-x, charge-cost, slack-extra):
                return True
            lows.pop()
            used.remove(x)
            used.remove(y)
        return False
    if not search(0, value+m*(m-1)//2, 2*value, 2*value+sum(ds)-m*m):
        raise ArithmeticError("failed to construct the tabulated optimum")
    return lows


def shift_table(shifts, count=None, lower=0, witness=False):
    """Return a formula for all counts and optionally a checked assignment."""
    if type(shifts) is not list or any(type(d) is not int for d in shifts):
        raise ValueError("shifts must be a list of integers")
    if type(lower) is not int or type(witness) is not bool:
        raise ValueError("integer lower and boolean witness required")
    m = len(shifts)
    if count is not None and (type(count) is not int or count < m):
        raise ValueError("count must be an integer at least the number of shifts")
    if 0 in shifts:
        return dict(status="infeasible", minimum=None, reason="a zero shift repeats a label")
    ds = tuple(sorted(map(abs, shifts)))
    q = _reduce(ds)
    if q > 10:
        return dict(status="inconclusive", minimum=None, retained=q,
                    reason="more than ten lengths remain after the gap reduction")
    table = _table()
    trace = []
    total = g = value = 0
    for r,d in enumerate(ds[:q],1):
        total += d
        g = gcd(g,d)
        s = r % g
        bound = max(value, (r*r+s*(g-s)-total+1)//2)
        exception = table.get(ds[:r])
        value = bound if exception is None else exception
        trace.append(dict(size=r, bound=bound, exception=exception, excess=value))
    correction = sum(-d for d in shifts if d < 0)
    excess = value+correction
    result = dict(status="constant", retained=q, min_count=m, excess=excess,
                  prefix_steps=trace, negative_correction=correction,
                  formula="k*(2*a+k-1)//2 + excess for k >= min_count",
                  minimum=None if count is None else count*(2*lower+count-1)//2+excess)
    if witness:
        # After reducing to q, prepend m-q singles. Undo each deletion by
        # using the largest remaining singles in increasing order.
        k = m if count is None else count
        move = lower+k-m
        starts = [x+m-q for x in _starts(ds[:q],value)]
        size = m
        groups = []
        while size > q:
            j = next(i for i in range(size)
                     if ds[i]-(ds[i-1] if i else 0) >= (size+3*i-3 if i else size))
            groups.append((j,size))
            size = j
        for j,end in reversed(groups):
            starts.extend(range(m-end,m-j))
        pairs = defaultdict(list)
        for d,x in zip(ds,starts,strict=True):
            pairs[d].append([move+x,move+x+d])
        ordered = []
        for d in shifts:
            pair = pairs[abs(d)].pop()
            ordered.append(pair if d > 0 else pair[::-1])
        if (len({z for p in ordered for z in p}) != 2*m
            or any(x < move or y < move or y-x != d for (x,y),d in zip(ordered,shifts))
            or sum(x-move for x,y in ordered) != m*(m-1)//2+excess):
            raise ArithmeticError("invalid assignment")
        result.update(witness_count=k, witness=dict(pairs=ordered,
                      unpaired=[] if k==m else [[lower,move-1]]))
    return result
