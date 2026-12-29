"""Generate a positive optimal cube, or its negative reflection, on every odd side from 57."""
import argparse
from functools import lru_cache
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
TILES = json.loads((ROOT / "shells.json").read_bytes())
EARLY = json.loads((ROOT / "first.json").read_bytes())
CENTERS = (17,21,23,25,27,31)
HEX = ((1,0,0),(1,1,0),(0,1,0),(0,1,1),(0,0,1),(1,0,1))
CYCLES = ((8,63,9,34,16,41,36,40,30,28,26,21,18,62,13,61,17,29,44,20,32,19),
          (14,35,31,22,45,24,55,10,25,56,12,48,11,15,23))
CUT_A = (10,10,19,28,34,44,49,58,63,73,82,82)
CUT_B = (14,14,24,30,37,44,48,55,61,69,78,78)


def require(ok,message):
    if not ok:
        raise ValueError(message)


def plan(n):
    require(type(n) is int and (n in CENTERS or n==53 or n>=57 and n%2),"use an odd n >= 57, 53 or a center")
    c = next(c for c in CENTERS if (n-c)%12==0)
    r = (n-c)//12
    h = 5 if c==17 else 7
    k = (c-h)//2
    require((r==0 or r>=3) and 6<=k<=12,"invalid dimensions")
    return c,r,h,k


def formula(n,a):
    c,r,h,k = plan(n)
    require(type(a) is int,"integer start required")
    t = max(a,1-3*n*n-a)
    q = (n*n-25)//4
    require(1<=t<=7+q,"reflected start outside the covered range")
    return dict(side=n,start=a,reflected_start=t,minimum=(3*n*n+1)//2,
                center=c,clusters=r,shared=h,pairs=k,u=q-max(0,t-7),v=max(0,t-7))


def first_rows(t,q):
    (a,b,c,e,f),cycles,other = EARLY[t-1]
    require(other is False and abs(b+c-e-f)==1,"invalid early seed")
    z = min(b+c,e+f)
    cuts = [a+2,a+2,b,a+b+1,e,a+e+2,f,a+f+1,c,a+c+2,z,z]
    require(cuts==sorted(cuts) and t<cuts[0] and cuts[-1]<=t+75,"early cuts")
    for row in cycles:
        yield [x+sum(d<=x for d in cuts)*q for x in row]
    for i in range(q):
        d = 2*(q-i)+a
        yield [d,2*q+b+i,8*q+c+i,d+1,4*q+e+i,6*q+f+i]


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


def cross(r,k):
    m = 6*r
    eligible = {x for x in range(m) if x%r}
    gaps = [eligible.copy() for _ in range(3)]
    left = m-6-k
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
        require(len(gap)==k,"wrong complement")
        for j,g in enumerate(sorted(gap)):
            for i in range(m):
                triple = [i,(i+g)%m]
                triple.insert(axis,m+j)
                yield triple


@lru_cache(maxsize=1)
def geometry(n):
    c,r,h,k = plan(n)
    rings = [[[n-5+x for x in p] for p in row] for row in TILES["core"]]
    for row in TILES[f"{c-5}-5"]:
        rings.append([[12*r+x for x in p] for p in row])
    if r:
        for i in range(r):
            for row in TILES[f"12-{h}"]:
                rings.append([[n-h+x-12 if x>=12 else 2*(i+r*(x//2))+x%2 for x in p] for p in row])
        for triple in cross(r,k):
            rings.append([[2*i+e for i,e in zip(triple,bits)] for bits in HEX])
    require(list(map(len,rings))==[22,15]+[6]*((n*n-25)//4),"wrong cycle counts")
    return rings


def construct(n,a):
    info = formula(n,a)
    sign = 1 if a==info["reflected_start"] else -1
    cells = [[[n-4,n-5,n-5],sign*info["reflected_start"]]]
    t = info["reflected_start"]
    labels = first_rows(t,info["u"]) if t<7 else rows(info["u"],info["v"])
    for ring,values in zip(geometry(n),labels,strict=True):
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
