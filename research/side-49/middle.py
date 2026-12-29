"""Optimal signed cubes for the middle intervals and repeated fivefold splits.

Run with an even side >= 4 and a start. For the scaled results, supply the
odd row multiplier with --multiplier. --cells exports a sparse array.
"""
import argparse
from functools import lru_cache
import json
from pathlib import Path
from half import labels
from verify import require, check

RING = [(1,0,0),(1,1,0),(0,1,0),(0,1,1),(0,0,1),(1,0,1)]
FIRST = [(0,0,1),(0,1,1),(1,0,0),(1,0,1),(1,1,0),(1,1,1)]
THREE = {
    7: [[12,24,13,7,26,16],[14,11,21,9,31,8],[10,17,18,23,15,19]],
    8: [[15,8,19,24,18,17],[25,12,21,9,13,16],[26,14,20,11,28,10]],
    9: [[27,13,17,15,23,12],[9,22,11,18,25,19],[21,16,26,10,14,20]]
}


@lru_cache(None)
def seeds():
    tables = json.loads(Path(__file__).with_name("seeds.json").read_bytes())
    return {(int(q),t): rows for q, cases in tables.items() for t,rows in cases}


def boundary(q,t):
    if q == 3:
        yield from THREE[t]
    else:
        for row in labels(q,3*q-t):
            yield [t+x for x in row]


def middle(q,t):
    """Actual values, as opposed to offsets. No zero start in this recursion."""
    require(2 <= q and 2-12*q <= t <= 6 and t != 0, "outside the induction")
    if t < 1-6*q:
        for row in middle(q,1-12*q-t):
            yield [-x for x in row]
    elif q <= 12:
        yield from seeds()[q,t]
    else:
        b = (3*q-t)//15
        yield from middle(b,t)
        yield from boundary(q-b,t+12*b)


def depth(q,t):
    """Return the least admissible depth for a seed start of at least seven."""
    require(t>=7, "tier starts must be at least seven")
    m = (t+2)//3
    d,first,width = 0,m,5
    while first <= q:
        if q < first+width:
            return d
        d,first,width = d+1,5*first+m,5*width
    return None


def tier(q,t,d):
    if d == 0:
        yield from boundary(q,t)
    else:
        b = (q-(t+2)//3)//5
        yield from tier(b,t,d-1)
        yield from boundary(q-b,t+12*b)


def zero(q):
    """The earlier all-even zero construction, with one exceptional block."""
    m = q-1
    yield [1,6*m+6,2*m+2,3*m+2,7*m+8,2*m+3]
    for j in range(m):
        a = 2*(m-j)
        # Reverse the roles of x and z in the old ordinary block.
        yield [a,2*m+3+j,8*m+10+j,a+1,4*m+4+j,6*m+8+j]


def parameters(n,a,w=1):
    require(type(n) is int and n>=4 and n%2==0 and type(a) is int,
            "use even side >= 4 and an integer start")
    k = n//2
    require(type(w) is int and w>=1 and w%2==1 and k*k%w==0, "bad multiplier")
    q = k*k//w
    t = max(a,1-12*k*k-a)
    T,rem = divmod(t+w//2,w)
    require(q>=2 and rem==0 and (w==1 or T>=1), "outside scaled families")
    d = depth(q,T) if T>6 else None
    require(T<=6 or d is not None, "outside these formulas")
    return dict(side=n,start=a,minimum=6*k*k,reflected_start=t,seed_rows=q,
                seed_start=T,multiplier=w,depth=d)


def expand(rows,w):
    h = w//2
    for row in rows:
        for i in range(w):
            yield [w*x-h+(i+(j%2)*h)%w for j,x in enumerate(row)]


def build(n,a,w=1):
    info = parameters(n,a,w)
    q,T,d = info["seed_rows"],info["seed_start"],info["depth"]
    if T == 0:
        rows = zero(q)
    elif d is None:
        rows = middle(q,T)
    else:
        rows = tier(q,T,d)
    k = n//2
    sign = 1 if a==info["reflected_start"] else -1
    cells = []
    for l,row in enumerate(expand(rows,w)):
        i,j = divmod(l,k)
        z = (i+j)%k
        pos = FIRST if l==0 and T==0 else RING
        for (u,v,r),x in zip(pos,row):
            cells.append([[2*i+u,2*j+v,2*z+r],sign*x])
    cells.sort()
    require(len(cells)==info["minimum"], "support size")
    return info,cells


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("side", type=int)
    parser.add_argument("start", type=int)
    parser.add_argument("--multiplier", type=int, default=1)
    parser.add_argument("--cells", action="store_true")
    args = parser.parse_args()
    info,cells = build(args.side,args.start,args.multiplier)
    require(check(args.side,args.start,cells)==info["minimum"], "verification")
    print(json.dumps(cells if args.cells else info,separators=(",",":")))
