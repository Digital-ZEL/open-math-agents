"""Find the actual axis line with a given sum without building the cube.

On the formula sides this takes a bounded number of integer operations,
including for arbitrarily large n. Eleven finite sides use the checked tables.
"""
import argparse
from functools import lru_cache
import json
from theta import data,tiles,formula,boxes,construct,require,SMALL


def _skip(rank,excluded):
    for x in excluded:
        if x<=rank:
            rank += 1
    return rank


@lru_cache(maxsize=12)
def difference_data(r,k):
    m = 6*r
    # The three projected differences are d+bit, 2*d+bit and d modulo m.
    def image(d):
        bit = int(d>=3*r)
        return (d+bit)%m,(2*d+bit)%m,d
    bad = set()
    for j in range(13):
        for bit in (0,1):
            for d in (j*r,j*r-bit,(j*r-bit)//2):
                if 0<=d<m and any(x%r==0 for x in image(d)):
                    bad.add(d)
    count = m-6-k
    require(0<=count<=m-len(bad) and len(bad)<=12,"incorrect difference count")
    excluded = sorted(bad)
    unused = bad | {_skip(i,excluded) for i in range(count,m-len(bad))}
    # In each projection every eligible difference has a unique preimage.
    gaps = [sorted({image(d)[axis] for d in unused if image(d)[axis]%r}) for axis in range(3)]
    require(all(len(group)==k for group in gaps),"complement mismatch")
    return count,excluded,gaps


def cross_at(r,k,index):
    m = 6*r
    stage,i = divmod(index,m)
    count,excluded,gaps = difference_data(r,k)
    if stage<count:
        d = _skip(stage,excluded)
        return i,(i+d)%m,(i+2*d+int(d>=3*r))%m
    axis,j = divmod(stage-count,k)
    pair = [i,(i+gaps[axis][j])%m]
    pair.insert(axis,m+j)
    return pair


def ring_at(info,index):
    n,c,r = info["side"],info["center"],info["clusters"]
    require(0<=index<info["q"],"ring index")
    center = (c*c-25)//4
    if index<center:
        return [[x+n-c for x in p] for p in tiles()[f"{c-5}-5"][index]]
    index -= center
    m,h = info["group"],info["shared"]
    group = tiles()[f"{m}-{h}"]
    if index<r*len(group):
        j,offset = divmod(index,len(group))
        def place(x):
            if x>=m:
                return n-h+x-m
            return j*m+x if r==2 else 2*(j+r*(x//2))+x%2
        return [[place(x) for x in p] for p in group[offset]]
    index -= r*len(group)
    if r==2:
        k = m//2
        pair,rotation = divmod(index,6)
        i,j = divmod(pair,k)
        triple = [i,k+j,2*k+(i+j)%k]
        if rotation>=3:
            triple[0],triple[1] = triple[1],triple[0]
            rotation -= 3
        return boxes(triple[rotation:]+triple[:rotation])
    return boxes(cross_at(r,info["pairs"],index))


def _project(points):
    lines = {}
    for j,p in enumerate(points):
        for d in range(3):
            key = (d,*p[:d],*p[d+1:])
            lines.setdefault(key,[]).append(j)
    return lines


@lru_cache(maxsize=1)
def _core():
    return _project(data()["points"])


def locate(n,a,target):
    info = formula(n,a)
    require(type(target) is int and a<=target<a+3*n*n,"requested sum is outside the interval")
    sign = -1 if info["reflected"] else 1
    z = sign*target
    def describe(key,pts,ws,ids,source):
        cells = [[list(pts[i]),sign*ws[i]] for i in ids]
        require(sum(w for p,w in cells)==target,"local sum failed")
        return dict(side=n,start=a,line_sum=target,axis="xyz"[key[0]],fixed=list(key[1:]),
                    cells=cells,source=source,minimum=info["minimum"])
    if n in SMALL:
        pts,ws = zip(*construct(n,info["reflected_start"]))
        for key,ids in _project(pts).items():
            if sum(ws[i] for i in ids)==z:
                return describe(key,pts,ws,ids,dict(method="table"))
        raise ValueError("incomplete table")
    seed = data()["seeds"][info["seed"]-1]
    u,v = info["u"],info["v"]
    def at(w):
        return w[0]+w[1]*u+w[2]*v
    core = [at(w) for w in seed["core"]]
    for (d,x,y),ids in _core().items():
        if sum(core[i] for i in ids)==z:
            pts = [[n-5+j for j in p] for p in data()["points"]]
            return describe((d,n-5+x,n-5+y),pts,core,ids,dict(method="core",seed=info["seed"]))
    for j,row in enumerate(seed["rows"]):
        for i in range(6):
            for ids in ([i],[i,(i+1)%6]):
                start = sum(at(row[k]) for k in ids)
                stride = sum(row[k][3] for k in ids)
                seq,rem = divmod(z-start,stride)
                if rem or not 0<=seq<(u,v)[j]:
                    continue
                ring = seq+(u if j else 0)
                pts = ring_at(info,ring)
                ws = [at(w)+seq*w[3] for w in row]
                key, = [line for line,group in _project(pts).items() if group==sorted(ids)]
                return describe(key,pts,ws,sorted(ids),dict(method=info["method"],
                    seed=info["seed"],ring=ring,family=j,index=seq))
    raise ValueError("no source for requested sum")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n",type=int)
    parser.add_argument("a",type=int)
    parser.add_argument("target",type=int)
    args = parser.parse_args()
    try:
        print(json.dumps(locate(args.n,args.a,args.target),separators=(",",":")))
    except ValueError as exc:
        parser.error(str(exc))
