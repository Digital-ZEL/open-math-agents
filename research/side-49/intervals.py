"""Minimum-support signed cubes with zero among the sums. Standard Python 3.10+."""
import argparse
from functools import lru_cache
import json
from pathlib import Path
from half import labels
from verify import require

ROOT = Path(__file__).resolve().parent
HEX = ((1,0,0),(1,1,0),(0,1,0),(0,1,1),(0,0,1),(1,0,1))
EXTRA = {(49,1807):3602, (49,1808):3603, (52,2006):4056, (99,7356):14702}


@lru_cache(None)
def load(name):
    return json.loads((ROOT/name).read_bytes())


@lru_cache(None)
def patterns():
    return {(j,m):(p,cycles) for j,m,p,cycles in load("patterns.json")}


def parameters(n):
    require(n>=47 and n%2, "odd side >= 47 required")
    r,b = (3,3) if n==47 else ((n-13)//12, 4+((n-13)%12)//2)
    j = b%6
    q = (3*n*n-75-24*j)//12
    require(12*r+2*b+5==n and 3*n*n==75+24*j+12*q, "size identity")
    return r,b,j,q


def cross(r,k):
    """Disjoint triples of pairs across clusters and the center."""
    M = 6*r
    usable = {i for i in range(M) if i%r}
    gaps = [usable.copy() for _ in range(3)]
    choices = []
    for d in sorted(usable):
        p = (2*d+int(d>=3*r))%M
        if p in usable and (p-d)%M in usable:
            choices.append((d,p))
    if (r,k)==(3,5):
        choices.append((10,5))
    for d,p in choices[:M-6-k]:
        for G,x in zip(gaps,[(p-d)%M,p,d]):
            G.remove(x)
        for i in range(M):
            yield i,(i+d)%M,(i+p)%M
    for axis,G in enumerate(gaps):
        require(len(G)==k,"wrong complement")
        for j,g in enumerate(sorted(G)):
            for i in range(M):
                ix = [i,(i+g)%M]
                ix.insert(axis,M+j)
                yield tuple(ix)


def geometry(n):
    r,b,j,q = parameters(n)
    tiles = load("tiles.json")
    for row in tiles[str(b)]:
        yield [tuple(12*r+x for x in pt) for pt in row]
    for i in range(r):
        for row in tiles["clusters"]:
            yield [tuple(n-1 if x==12 else 2*(i+r*(x//2))+x%2 for x in pt) for pt in row]
    for triple in cross(r,b+2):
        yield [tuple(2*i+e for i,e in zip(triple,bits)) for bits in HEX]


def cuts(params):
    a,b,c,e,f = params
    return [a+2,a+2,b,a+b+1,e,a+e+2,f,a+f+1,c,a+c+2]+[min(b+c,e+f)]*2


def core(j,m,q):
    params,cycles = patterns()[j,m]
    offsets = cuts(params)
    for cycle in cycles:
        yield [x+q*sum(d<=x for d in offsets) for x in cycle]
    a,b,c,e,f = params
    for i in range(q):
        A = 2*(q-i)+a
        yield [A,2*q+b+i,8*q+c+i,A+1,4*q+e+i,6*q+f+i]


def decompose(m):
    removed = []
    while m>=48 or 24<=m<=29 or 36<=m<=44:
        p = m//15+1 if m>=75 else m//12
        removed.append((m,p))
        m -= 12*p
    return m, removed


def weights(j,m,q):
    residual,removed = decompose(m)
    keep = q-sum(p for _,p in removed)
    require(keep>=0,"not enough hexagons")
    yield from core(j,residual,keep)
    for end,p in reversed(removed):
        if end<75:
            for row in load("strips.json")[str(end)]:
                yield [-x for x in row]
        else:
            t = end-12*p+1
            for row in labels(p,3*p-t):
                yield [-t-x for x in row]


def info(n,a):
    require(type(n) is int and type(a) is int and n>=47,"use integer side >= 47 and integer start")
    N = 3*n*n
    t = max(a,1-N-a)
    result = dict(side=n,start=a,last=a+N-1,minimum=N//2)
    if t>0:
        require((n,t) in EXTRA, "outside this theorem and the four extra examples")
        result.update(minimum=EXTRA[n,t],example=t)
    elif n%2:
        r,b,j,q = parameters(n)
        m,strip = decompose(-t)
        result.update(negative_after_reflection=-t,clusters=r,center=2*b+5,squares=3*j,
                      hexagons=q,residual=m,removed_hexagons=[p for _,p in strip])
    return result


def construct(n,a):
    meta = info(n,a)
    t = max(a,1-3*n*n-a)
    sign = 1 if t==a else -1
    if t>0:
        return [[p,sign*x] for p,x in load(f"Cube-{n}-{t}.json")]
    if n%2==0:
        from middle import build
        return build(n,a)[1]
    _,_,j,q = parameters(n)
    cells = []
    for ring,values in zip(geometry(n),weights(j,-t,q),strict=True):
        cells.extend([list(pt),sign*x] for pt,x in zip(ring,values,strict=True))
    require(len(cells)==meta["minimum"], "support size")
    return sorted(cells)


def verify(n,a,cells):
    meta = info(n,a)
    totals = [0]*(3*n*n)
    seen = set()
    for p,w in cells:
        require(type(w) is int and w!=0 and len(p)==3 and
                all(type(i) is int and 0<=i<n for i in p), "bad entry")
        x,y,z = p
        k = (n*x+y)*n+z
        require(k not in seen, "duplicate cell")
        seen.add(k)
        totals[x*n+y] += w
        totals[n*n+x*n+z] += w
        totals[2*n*n+y*n+z] += w
    require(len(seen)==meta["minimum"] and sorted(totals)==list(range(a,a+3*n*n)),
            "wrong support or line sums")
    return meta


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("side",type=int)
    parser.add_argument("start",type=int)
    opt = parser.add_mutually_exclusive_group()
    opt.add_argument("--cells",action="store_true",help="export a checked sparse cube")
    opt.add_argument("--check",type=Path,help="check a saved sparse cube")
    opt.add_argument("--formula",action="store_true",help="evaluate only, with no array allocation")
    args = parser.parse_args()
    n,a = args.side,args.start
    if args.formula:
        print(json.dumps(info(n,a)))
    else:
        cells = json.loads(args.check.read_bytes()) if args.check else construct(n,a)
        data = verify(n,a,cells)
        print(json.dumps(cells if args.cells else data,separators=(",",":")))
