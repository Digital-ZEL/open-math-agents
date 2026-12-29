"""Generate a positive optimal cube, or its negative reflection, for sides 12r+17."""
import argparse
from functools import lru_cache
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
TILES = json.loads((ROOT / "tiles.json").read_bytes())
HEX = ((1,0,0),(1,1,0),(0,1,0),(0,1,1),(0,0,1),(1,0,1))
CYCLES = ((8,63,9,34,16,41,36,40,30,28,26,21,18,62,13,61,17,29,44,20,32,19),
          (14,35,31,22,45,24,55,10,25,56,12,48,11,15,23))
CUT_A = (10,10,19,28,34,44,49,58,63,73,82,82)
CUT_B = (14,14,24,30,37,44,48,55,61,69,78,78)


def require(ok,message):
    if not ok:
        raise ValueError(message)


def formula(n,a):
    require(type(n) is int and (n==17 or n>=53 and n%12==5),"use n=17 or n=53+12k, k>=0")
    require(type(a) is int,"integer start required")
    t = max(a,1-3*n*n-a)
    q = (n*n-25)//4
    require(7<=t<=7+q,"reflected start outside the two-row construction")
    return dict(side=n,start=a,reflected_start=t,minimum=(3*n*n+1)//2,u=q+7-t,v=t-7)


def fixed(x,u,v):
    return x+u*sum(c<=x for c in CUT_A)+v*(1+sum(c<=x for c in CUT_B))


def rows(u,v):
    for cycle in CYCLES:
        yield [fixed(x,u,v) for x in cycle]
    for i in range(u):
        d = 8+2*u+v-2*i
        yield [d,19+2*u+3*v+i,63+8*u+10*v+i,d+1,34+4*u+5*v+i,49+6*u+8*v+i]
    for i in range(v):
        d = 12+2*u+3*v-2*i
        yield [d,24+3*u+3*v+i,55+7*u+8*v+i,d+1,30+4*u+4*v+i,48+6*u+7*v+i]


def cross(r):
    m = 6*r
    eligible = {x for x in range(m) if x%r}
    gaps = [eligible.copy() for _ in range(3)]
    left = m-14
    for d in sorted(eligible):
        if left==0:
            break
        p = (2*d+int(d>=3*r))%m
        if p not in eligible or (p-d)%m not in eligible:
            continue
        for gap,key in zip(gaps,[(p-d)%m,p,d]):
            gap.remove(key)
        for i in range(m):
            yield i,(i+d)%m,(i+p)%m
        left -= 1
    require(left==0,"difference shortage")
    for axis,gap in enumerate(gaps):
        require(len(gap)==8,"wrong complement")
        for j,g in enumerate(sorted(gap)):
            for i in range(m):
                triple = [i,(i+g)%m]
                triple.insert(axis,m+j)
                yield triple


@lru_cache(maxsize=1)
def geometry(n):
    r = (n-17)//12
    rings = [[[12*r+x for x in p] for p in row] for row in TILES["center"]]
    if r:
        for i in range(r):
            for row in TILES["cluster"]:
                rings.append([[n-1 if x==12 else 2*(i+r*(x//2))+x%2 for x in p] for p in row])
        for triple in cross(r):
            rings.append([[2*i+e for i,e in zip(triple,bits)] for bits in HEX])
    require(list(map(len,rings))==[22,15]+[6]*((n*n-25)//4),"wrong cycle counts")
    return rings


def construct(n,a):
    info = formula(n,a)
    sign = 1 if a==info["reflected_start"] else -1
    cells = [[[n-4,n-5,n-5],sign*info["reflected_start"]]]
    for ring,values in zip(geometry(n),rows(info["u"],info["v"]),strict=True):
        cells.extend([[p.copy(),sign*w] for p,w in zip(ring,values,strict=True)])
    return cells


def check(n,a,cells):
    info = formula(n,a)
    require(isinstance(cells,list) and len(cells)==info["minimum"],"wrong support")
    seen = set()
    sums = [0]*(3*n*n)
    for p,w in cells:
        require(len(p)==3 and all(type(i) is int and 0<=i<n for i in p),"bad coordinate")
        require(type(w) is int and w!=0 and tuple(p) not in seen,"zero or repeated cell")
        seen.add(tuple(p))
        x,y,z = p
        sums[n*y+z] += w
        sums[n*n+n*x+z] += w
        sums[2*n*n+n*x+y] += w
    require(sorted(sums)==list(range(a,a+3*n*n)),"wrong sums")
    return info


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n",type=int)
    parser.add_argument("a",type=int)
    opt = parser.add_mutually_exclusive_group()
    opt.add_argument("--formula",action="store_true")
    opt.add_argument("--check",type=Path)
    args = parser.parse_args()
    try:
        if args.formula:
            result = formula(args.n,args.a)
        elif args.check:
            result = check(args.n,args.a,json.loads(args.check.read_bytes()))
        else:
            result = construct(args.n,args.a)
            check(args.n,args.a,result)
        print(json.dumps(result,separators=(",",":")))
    except ValueError as exc:
        parser.error(str(exc))
