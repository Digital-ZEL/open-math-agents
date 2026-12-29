"""One minimum set of positions for every positive start before the first jump."""
import argparse
from functools import lru_cache
import json
import lzma
from pathlib import Path
import struct

ROOT = Path(__file__).resolve().parent
SMALL = (7,9,11,13,15,19,33,37,39,43,51)
DIRECT = (5,17,21,23,25,27,29,31,35)
PAIRED = {41:(12,5),45:(12,9),47:(12,11),49:(16,1),55:(16,7)}
CENTERS = (17,21,23,25,27,31)
HEX = ((1,0,0),(1,1,0),(0,1,0),(0,1,1),(0,0,1),(1,0,1))


def require(ok,msg):
    if not ok:
        raise ValueError(msg)


def data_file(name):
    return (ROOT/name).read_bytes()


@lru_cache(None)
def data():
    return json.loads(data_file("theta.json"))


@lru_cache(None)
def tiles():
    return json.loads(data_file("shells.json"))


def select(q,t):
    require(type(q) is int and q>=0 and type(t) is int and 1<=t<=3*q+25,"bad plateau start")
    if t<=q+1:
        return 1,q+1-t,t-1
    if t<=q+23:
        return t-q,q,0
    u,r = divmod(t-q-24,2)
    return 24+r,u,q-u


def plan(n):
    if n in SMALL:
        return {"method":"table"}
    if n in DIRECT:
        return dict(method="direct",center=n,clusters=0)
    if n in PAIRED:
        m,h = PAIRED[n]
        return dict(method="paired",center=m+h,clusters=2,group=m,shared=h)
    c = next(c for c in CENTERS if (n-c)%12==0)
    r = (n-c)//12
    h = 5 if c==17 else 7
    k = (c-h)//2
    require(r>=3 and 6<=k<=12,"invalid grouping")
    return dict(method="frames",center=c,clusters=r,shared=h,pairs=k,group=12)


def formula(n,a):
    require(type(n) is int and n>=5 and n%2 and type(a) is int,"odd side >= 5 and integer start required")
    t = max(a,1-3*n*n-a)
    q = (n*n-25)//4
    seed,u,v = select(q,t)
    meta = plan(n)
    if n not in SMALL:
        meta.update(q=q,seed=seed,u=u,v=v)
    return dict(side=n,start=a,reflected_start=t,reflected=t!=a,
                minimum=(3*n*n+1)//2,first=1,last=3*q+25,**meta)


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
        require(len(gap)==k,"incorrect complement")
        for j,g in enumerate(sorted(gap)):
            for i in range(m):
                triple = [i,(i+g)%m]
                triple.insert(axis,m+j)
                yield triple


def boxes(triple):
    return [[2*i+e for i,e in zip(triple,bits,strict=True)] for bits in HEX]


def rings(n,info):
    c,r = info["center"],info["clusters"]
    if c>5:
        for row in tiles()[f"{c-5}-5"]:
            yield [[n-c+x for x in p] for p in row]
    if not r:
        return
    h,m = info["shared"],info["group"]
    for i in range(r):
        def label(x):
            if x>=m:
                return n-h+x-m
            if r==2:
                return i*m+x
            return 2*(i+r*(x//2))+x%2
        for row in tiles()[f"{m}-{h}"]:
            yield [[label(x) for x in p] for p in row]
    if r==2:
        k = m//2
        for i in range(k):
            for j in range(k):
                base = (i,k+j,2*k+(i+j)%k)
                for a in range(3):
                    yield boxes(base[a:]+base[:a])
                swap = (base[1],base[0],base[2])
                for a in range(3):
                    yield boxes(swap[a:]+swap[:a])
    else:
        for triple in cross(r,info["pairs"]):
            yield boxes(triple)


@lru_cache(maxsize=1)
def geometry(n):
    core = [tuple(n-5+i for i in p) for p in data()["points"]]
    outer = [tuple(p) for layer in rings(n,plan(n)) for p in layer]
    require(len(core)==38 and len(outer)==6*((n*n-25)//4),"wrong geometry")
    return tuple(core+outer)


def labels(info):
    seed = data()["seeds"][info["seed"]-1]
    u,v = info["u"],info["v"]
    def val(a,b,c):
        return a+b*u+c*v
    require(val(*seed["start"])==info["reflected_start"],"incorrect seed")
    for w in seed["core"]:
        yield val(*w)
    for row,n in zip(seed["rows"],(u,v),strict=True):
        first = [(val(a,b,c),s) for a,b,c,s in row]
        for i in range(n):
            for x,d in first:
                yield x+i*d


@lru_cache(maxsize=1)
def table(n):
    raw = lzma.decompress(data_file(f"small/{n}.xz"))
    size,end = (3*n*n+1)//2,(3*n*n+25)//4
    require(len(raw)==size*(4+2*end),"bad table dimensions")
    ids = struct.unpack_from(f"<{size}I",raw)
    require(len(set(ids))==size and max(ids)<n**3,"bad table positions")
    return tuple((z//(n*n),z//n%n,z%n) for z in ids),raw


def construct(n,a):
    info = formula(n,a)
    if n in SMALL:
        pts,raw = table(n)
        size = len(pts)
        ws = struct.unpack_from(f"<{size}H",raw,size*(4+2*(info["reflected_start"]-1)))
    else:
        pts,ws = geometry(n),labels(info)
    return [[list(p),-w if info["reflected"] else w] for p,w in zip(pts,ws,strict=True)]


def check(n,a,cells):
    info = formula(n,a)
    require(type(cells) is list and len(cells)==info["minimum"],"wrong support")
    seen = set()
    sums = [0]*(3*n*n)
    for p,w in cells:
        require(len(p)==3 and all(type(x) is int and 0<=x<n for x in p),"coordinate")
        require(type(w) is int and w!=0 and (w>0)==(a>0) and tuple(p) not in seen,"sign or repeated position")
        seen.add(tuple(p))
        x,y,z = p
        sums[n*y+z] += w
        sums[n*n+n*x+z] += w
        sums[2*n*n+n*x+y] += w
    require(sorted(sums)==list(range(a,a+3*n*n)),"incorrect line sums")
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
