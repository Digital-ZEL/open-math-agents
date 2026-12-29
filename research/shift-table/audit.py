"""Independently prove the costs of the exceptional rows by nested sets."""
from collections import Counter
from functools import lru_cache
from math import gcd
from pathlib import Path
import sys


@lru_cache(maxsize=None)
def sets(n, slack):
    """Bit masks for all n-element subsets of N with sum n(n-1)/2 + slack."""
    if n == 0:
        return (0,) if slack == 0 else ()
    if slack < 0:
        return ()
    # A set either starts at 0, or loses n units of slack on decrementing.
    return tuple((mask << 1) | 1 for mask in sets(n-1, slack)) + tuple(
        mask << 1 for mask in sets(n, slack-n))


def tile(points, lengths):
    """Pair the least free vertex and recurse on the remaining vertices."""
    @lru_cache(maxsize=None)
    def visit(mask, ds):
        if not ds:
            return mask == 0
        bit = mask & -mask
        if bit << ds[-1] > mask:
            return False
        g = gcd(*ds)
        if g > 1:
            parity = 0
            left = mask
            while left:
                b = left & -left
                parity ^= 1 << ((b.bit_length()-1) % g)
                left -= b
            if parity:
                return False
        for i, d in enumerate(ds):
            if i and ds[i-1] == d:
                continue
            mate = bit << d
            if mask & mate and visit(mask ^ bit ^ mate, ds[:i]+ds[i+1:]):
                return True
        return False
    try:
        return visit(points, lengths)
    finally:
        visit.cache_clear()


def possible(ds, h, e):
    m = len(ds)
    slack = 2*e + sum(ds) - m*m
    if slack < 0:
        return False
    # The first max(0,h-slack) places are singles. Delete them.
    h = min(h, slack)
    for i in range(slack+1):
        for singles in sets(h, i):
            for full in sets(h+2*m, slack-i):
                if singles & full == singles and tile(full ^ singles, ds):
                    return True
    return False


def audit(path):
    seen, counts = {}, Counter()
    def value(ds):
        v = 0
        for k in range(1,len(ds)+1):
            p = ds[:k]
            g = gcd(*p)
            t = k % g
            v = max(v, (k*k + t*(g-t) - sum(p)+1)//2, seen.get(p, 0))
        return v
    last = (0,())
    for row in Path(path).read_text().splitlines():
        m,e,*raw = map(int,row.split())
        ds = tuple(raw)
        if not (2<=m<=10 and len(ds)==m and 0<min(ds) and sorted(ds)==raw
                and last<(m,ds) and value(ds)<e<=m*(m-1)//2):
            raise ValueError(row)
        # Check every lower level, without needing the residue or prefix bound.
        for cost in range(max(0,(m*m-sum(ds)+1)//2),e):
            if possible(ds,4*m-4,cost):
                raise ArithmeticError(('smaller cost',row,cost))
        if not possible(ds,0,e):
            raise ArithmeticError(('no template',row))
        last = (m,ds)
        counts[m] += 1
        seen[ds] = e
    print('Nested-set checks',len(seen),dict(counts),flush=True)


if __name__ == '__main__':
    audit(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('exceptions.txt'))
