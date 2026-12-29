"""Minimum support on odd sides n >= 51, for t <= 0 or t >= (3n²+29)/4.
On side 55 all starts are included. For every odd side from 5 the first
twelve positive starts and their reflections are also included. Coordinates are zero based.
"""
import argparse
from functools import lru_cache
from itertools import product
import json
import lzma
from pathlib import Path
from labels import (TILES, checked_six_labels, label_rows, latin, require,
                    small_frame, verify_labels, verify_tile)

ROOT = Path(__file__).resolve().parent


def plan(n,b,j):
    """b=0 uses a multiple of six vertices, b=1 an odd multiple of three."""
    r = (n-13)//12
    k = n-12*r
    if (k,b,j)==(13,1,1):
        r,k = r-1,25
    M = 2*r
    g,h = divmod(k-1,6)
    p = int(j==1 and not h)
    partial = int(j==1 and h!=0)
    boxes = M*(M-2+2*g-int(h>0))
    d = j-p-partial
    threes = (-d)%3
    empty = (d-2*threes)//3
    require(r>=3 and 2<=g<=M-2 and (not h or g<M-2), "group count")
    require(0<=empty and empty+threes<=boxes and d==3*empty+2*threes, "box budget")
    require(f"center-{k}-{b}-{p}" in TILES, "missing center")
    return dict(r=r,k=k,g=g,h=h,p=p,partial=partial,boxes=boxes,empty=empty,three=threes)


def formula(n,a):
    require(type(n) is int and n>=5 and n%2 and type(a) is int, "odd n >= 5 and integer start required")
    N = 3*n*n
    t = max(a,1-N-a)
    L = (N+29)//4
    data = dict(side=n,start=a,reflected_start=t,reflected=a!=t)
    if 1<=t<=12 and n!=55:
        return dict(data,minimum=(N+1)//2,method="early")
    require(n>=51,"only the first twelve positive starts and reflections for n below 51")
    if t<=0:
        return dict(data,minimum=N//2,method="zero")
    if t<L:
        require(n==55,"positive reflected start below the proved range for this side")
        return dict(data,minimum=(N+1)//2,method="path")
    cap = (5*n*n+2)//3
    if t>=N-(8 if n%3 else 12):
        return dict(data,minimum=cap,method="tail")
    j = max(0,(t-L-1)//27)
    b = int(t-L-27*j>=14)
    s = (N+3)//2+2*j+b
    c = 5*N-9*s
    e = N-3*c//2-t
    f,h = divmod(n,6)
    J = (h+2)*f+h//2
    require(c>=6 and c%6==3*b and 0<=e<=12+b+int(j==b==0) and s<cap,"band identity")
    data.update(minimum=s,vertices=c,shift=e,b=b,j=j)
    if j<J:
        return dict(data,method="cross",plan=plan(n,b,j))
    return dict(data,method="latin")


@lru_cache(None)
def verify_tiles():
    def test(name,n,h,ls):
        verify_tile(n,h,TILES[name],ls)
    test("cluster",13,1,[6]*42)
    for name,m in (("full",9),("empty",0),("three",3)):
        test(name,6,0,[6]*m)
    for h in (2,4):
        test(f"part{h}",6+h,h,[6]*(6+3*h))
        test(f"dense{h}",6+h,h,[6]*(9+3*h))
    for h in (1,3,5):
        test(f"part{h}",6+h,h,[6]*3)
        test(f"hole{h}",6+h,h,[])
        test(f"core{h}",6+h,0,[9]+[6]*int(h!=3))
        test(f"low{6+h}",6+h,0,[6]*int(h!=3))
    for key,(rows,frame) in TILES.items():
        if key.startswith("center-"):
            k,b,p = map(int,key.split("-")[1:])
            c = (3*k*k-27)//2-9*b-18*p
            length = len(rows[0])
            require(6+3*b<=length<=c and length%6==3*b,"center cycle")
            require(len(frame[0])==9+6*b+12*p,"center anchors")
            test(key,k,0,[length]+[6]*((c-length)//6))
    require(len(TILES)==36,"unexpected tile count")
    return len(TILES)


def crossing(r,g):
    """Project the three ordered differences onto the three coordinate pairs."""
    M = 2*r
    usable = set(range(M))-{0,r}
    gaps = [usable.copy() for _ in range(3)]
    choices = []
    for d in sorted(usable):
        w = (2*d+int(d>=r))%M
        if w in usable and (w-d)%M in usable:
            choices.append((d,w))
    require(len(choices)>=M-2-g,"insufficient differences")
    for z,(d,w) in enumerate(choices[:M-2-g]):
        for G,v in zip(gaps,((w-d)%M,w,d)):
            G.remove(v)
        for i in range(M):
            yield z==0,(i,(i+d)%M,(i+w)%M)
    for axis,G in enumerate(gaps):
        require(len(G)==g,"incorrect residual degree")
        for j,v in enumerate(sorted(G)):
            for i in range(M):
                row = [i,(i+v)%M]
                row.insert(axis,M+j)
                yield False,tuple(row)


def cross_blocks(n,b,j):
    P = plan(n,b,j)
    r,k,g,h = (P[x] for x in ("r","k","g","h"))
    center = list(range(n-k,n))
    yield f"center-{k}-{b}-{P['p']}",[center]*3
    groups = [list(range(6*i,6*i+6)) for i in range(2*r+g)]
    for i in range(r):
        yield "cluster",[[n-1]+groups[i]+groups[i+r]]*3
    shared = center[6*g:-1]
    q = P["boxes"]
    partial = P["partial"]
    for first,triple in crossing(r,g):
        axes = [groups[i] for i in triple]
        if first and h:
            name = ("part" if partial else "dense")+str(h)
            partial = 0
            yield name,[shared+axis for axis in axes]
        else:
            q -= 1
            name = "empty" if q<P["empty"] else "three" if q<P["empty"]+P["three"] else "full"
            yield name,axes
    require(q==partial==0,"incorrect number of ordinary or partial blocks")


def latin_blocks(n,c,b):
    f,h = divmod(n,6)
    base = 9*b+6*int(h!=3)
    units,rem = divmod(c-base,18)
    require(rem==0 and 0<=units<=3*f*(f-1)+f-1,"Latin capacity")
    diag = min(f-1,units)
    rest = units-diag
    if rest==3*f*(f-1)-1:
        diag -= 1
        rest += 1
    full,three = divmod(rest,3)
    require(diag>=0 and full+three<=f*(f-1),"Latin allocation")
    groups = [list(range(h+6*i,h+6*i+6)) for i in range(f)]
    for i,j in product(range(f),repeat=2):
        if i==j:
            if not i:
                name = f"core{h}" if b else f"low{6+h}"
            else:
                name = ("part" if i<=diag else "hole")+str(h)
            yield name,[list(range(h))+groups[i]]*3
        else:
            name = "full" if full else "three" if three else "empty"
            full -= int(name=="full")
            three -= int(name=="three")
            yield name,[groups[i],groups[j],groups[latin(f,i,j)]]
    require(full==three==0,"unused Latin blocks")


@lru_cache(maxsize=2)
def layout(n,b,j,c,method):
    verify_tiles()
    blocks = cross_blocks(n,b,j) if method=="cross" else latin_blocks(n,c,b)
    rings,frame = [],[[],[],[]]
    for name,axes in blocks:
        def place(p):
            return tuple(axis[i] for axis,i in zip(axes,p,strict=True))
        rows,sub = TILES[name]
        rings.extend([place(p) for p in row] for row in rows)
        for dst,src in zip(frame,sub,strict=True):
            dst.extend(map(place,src))
    require(sum(map(len,rings))==c and 3*len(frame[0])==3*n*n-2*c,"line budget")
    join = (len(rings[0])-9*b)//6
    require([len(row) for row in rings]==[6*join+9*b]+[6]*(len(rings)-1),"ring sizes")
    if b:
        m = (c-9)//6
        normal = verify_labels(m,False,join)
        changed = verify_labels(m,True,join)
        patterns = [(normal,[]),(changed,[5*m+5]),([[c-1-x for x in row] for row in changed],[7*m+9])]
    elif method=="cross":
        m = c//6
        patterns = [(label_rows(m,z,join),[(4+2*z)*m+z-3]) for z in range(3)]
    elif c==6:
        patterns = [([[0,2,1,5,3,4]],[])]*3
    else:
        patterns = [checked_six_labels(c,z) for z in range(3)]
    return rings,frame,patterns


def cycles(info):
    n,t,c,e = (info[k] for k in ("side","reflected_start","vertices","shift"))
    N = 3*n*n
    rings,frame,patterns = layout(n,info["b"],info["j"],c,info["method"])
    anchors,ones,twos = frame
    k,r = divmod(e,3)
    rows,gaps = patterns[r]
    if c==6:
        bases,weights = small_frame(N,e,frame)
    else:
        bases = list(range(c,N-c-3*k-3*len(gaps),3))
        bases.extend(t+x for x in gaps)
        bases.extend(range(N-3*k,N,3))
        weights = [2]*len(twos)
    for ring,values in zip(rings,rows,strict=True):
        for p,x in zip(ring,values,strict=True):
            yield p,t+x
    yield from zip(anchors,(t+x for x in bases),strict=True)
    yield from ((p,1) for p in ones)
    yield from zip(twos,weights,strict=True)


def tail(n,t):
    """Earlier uniform affine construction, with the common symbols last."""
    f,h = divmod(n,3)
    if not h:
        for i,j in product(range(n),repeat=2):
            yield (i,j,(i+j)%n),t+3*(i*n+j)
            if (j-i)%3:
                yield (i,j,(i+j-1)%n),(j-i)%3
        return
    slopes = json.loads((ROOT/"slopes.json").read_bytes())[str(3+h)]
    square,ones,twos = json.loads((ROOT/"frames.json").read_bytes())[str(3+h)]
    for i,j in product(range(f),repeat=2):
        k = latin(f,i,j)
        groups = [list(range(3*x,3*x+3))+list(range(3*f,n)) for x in (i,j,k)]
        if i!=j:
            entries = tail(3,t)
            width = 9
        elif i==0:
            entries = ((p,d*t+v) for p,(d,v) in slopes)
            width = (3+h)**2
        else:
            pts = [(x,y,square[x][y]) for x,y in product(range(3+h),repeat=2) if min(x,y)<3]
            entries = [(p,t+3*u) for u,p in enumerate(pts)]
            entries += [(p,w) for w,group in enumerate((ones,twos),1) for p in group]
            width = 9+6*h
        for p,v in entries:
            yield tuple(axis[x] for axis,x in zip(groups,p,strict=True)),v
        t += 3*width


@lru_cache(maxsize=1)
def paths(n):
    with lzma.open(ROOT/f"paths{n}.json.xz","rt") as f:
        positions = json.loads(next(f))
        rows = [json.loads(line) for line in f]
    require(len(rows)==(3*n*n+25)//4 and len(positions)==(3*n*n+1)//2,"path dimensions")
    return positions,rows


def construct(n,a):
    info = formula(n,a)
    method,t = info["method"],info["reflected_start"]
    if method=="early":
        import early
        entries = early.build(n,t)
    elif method=="zero":
        import zero
        entries = zero.build(n,t)
    elif method=="path":
        points,rows = paths(n)
        entries = zip(points,rows[t-1],strict=True)
    elif method=="tail":
        entries = tail(n,t)
    else:
        entries = cycles(info)
    return [[list(p),v if t==a else -v] for p,v in entries]


def check(n,a,cells):
    info = formula(n,a)
    require(type(cells) is list and len(cells)==info["minimum"],"wrong support")
    seen = set()
    totals = [0]*(3*n*n)
    for p,w in cells:
        require(len(p)==3 and all(type(i) is int and 0<=i<n for i in p),"bad coordinate")
        require(type(w) is int and w and tuple(p) not in seen,"zero or duplicate cell")
        seen.add(tuple(p))
        x,y,z = p
        totals[n*y+z] += w
        totals[n*n+n*x+z] += w
        totals[2*n*n+n*x+y] += w
    require(sorted(totals)==list(range(a,a+3*n*n)),"line sums")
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
            out = formula(args.n,args.a)
        elif args.check:
            out = check(args.n,args.a,json.loads(args.check.read_bytes()))
        else:
            out = construct(args.n,args.a)
            check(args.n,args.a,out)
        print(json.dumps(out,separators=(",",":")))
    except ValueError as exc:
        parser.error(str(exc))
