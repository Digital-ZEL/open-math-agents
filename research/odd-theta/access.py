"""Read any line or individual cell of the common minimum cube by its coordinates.

On formula sides both this map and locate.locate use a bounded number of
integer operations. A fixed finite lookup handles the eleven table sides.
"""
import argparse
from bisect import bisect_left
from functools import lru_cache
import json
from locate import difference_data, ring_at, _project
from theta import SMALL, data, formula, require, table, tiles


@lru_cache(None)
def _frame(name):
    # Local line -> index within this frame. Multiple incidences stay in one ring.
    pos = {}
    for j,row in enumerate(tiles()[name]):
        for key in _project(row):
            require(key not in pos,"line in two rings")
            pos[key] = j
    return pos


def _triple(k,axis,a,b):
    """Index in the six permutations of (i,k+j,2k+(i+j)%k)."""
    group,x = divmod(a,k)
    other,y = divmod(b,k)
    require(group!=other,"same paired cluster")
    known = {group:x,other:y}
    i = known[0] if 0 in known else (known[2]-known[1])%k
    j = known[1] if 1 in known else (known[2]-known[0])%k
    groups = [group,other]
    groups.insert(axis,3-group-other)
    rotation = groups.index(2)
    shift = (2-rotation)%3
    swap = groups[(rotation+1)%3]==1
    return 6*(k*i+j)+3*swap+shift


def _cross(r,k,axis,a,b):
    """Invert the three projections of a transversal between the clusters."""
    m = 6*r
    count,excluded,gaps = difference_data(r,k)
    if a<m and b<m:
        diff = (b-a)%m
        if diff in gaps[axis]:
            return m*(count+axis*k+gaps[axis].index(diff))+a
        if axis==0:
            d = diff-int(diff>=3*r)
            i = (a-d)%m
        elif axis==1:
            d = diff//2+3*r*(diff%2)
            i = a
        else:
            d,i = diff,a
        return m*(d-bisect_left(excluded,d))+i
    # A center pair on axis h identifies the missing difference of
    # the other two axes. Use the known outer coordinate to undo its shift.
    fixed = [a,b]
    fixed.insert(axis,-1)
    h, = [j for j,p in enumerate(fixed) if p>=m]
    j = fixed[h]-m
    x,y = [p for p in fixed if p<m]
    i = x if x>=0 else (y-gaps[h][j])%m
    return m*(count+h*k+j)+i


def container(info,axis,x,y):
    """None for the five-symbol core, otherwise the unique ring index."""
    n,c,r = info["side"],info["center"],info["clusters"]
    if min(x,y)>=n-5:
        return None
    if min(x,y)>=n-c:
        return _frame(f"{c-5}-5")[axis,x-n+c,y-n+c]
    m,h = info["group"],info["shared"]
    offset = (c*c-25)//4
    def group(a):
        return a//m if r==2 else a//2%r
    def local(a):
        if a>=n-h:
            return m+a-n+h
        return a%m if r==2 else (a//(2*r))*2+a%2
    a,b = sorted((x,y))
    name = f"{m}-{h}"
    length = len(tiles()[name])
    if b>=n-h or b<n-c and group(a)==group(b):
        return offset+group(a)*length+_frame(name)[axis,local(x),local(y)]
    other = (_triple(m//2,axis,x//2,y//2) if r==2 else
             _cross(r,info["pairs"],axis,x//2,y//2))
    return offset+r*length+other


@lru_cache(maxsize=1)
def _table_lines(n):
    return _project(table(n)[0])


def line_at(n,a,axis,fixed):
    info = formula(n,a)
    require(type(axis) is str and axis in ("x","y","z"),"use axis x, y or z")
    require(type(fixed) is list and len(fixed)==2 and
            all(type(x) is int and 0<=x<n for x in fixed),"use two fixed coordinates")
    d = "xyz".index(axis)
    key = (d,*fixed)
    if n in SMALL:
        import struct
        pts,raw = table(n)
        size = len(pts)
        start = size*(4+2*(info["reflected_start"]-1))
        sign = -1 if info["reflected"] else 1
        cells = [[list(pts[i]),sign*struct.unpack_from("<H",raw,start+2*i)[0]]
                 for i in _table_lines(n)[key]]
    else:
        seed = data()["seeds"][info["seed"]-1]
        ring = container(info,d,*fixed)
        sign = -1 if info["reflected"] else 1
        u,v = info["u"],info["v"]
        if ring is None:
            pts = [[n-5+x for x in p] for p in data()["points"]]
            weights = [k+b*u+c*v for k,b,c in seed["core"]]
        else:
            pts = ring_at(info,ring)
            j,i = (0,ring) if ring<u else (1,ring-u)
            weights = [k+b*u+c*v+s*i for k,b,c,s in seed["rows"][j]]
        cells = [[pts[i],sign*weights[i]] for i in _project(pts)[key]]
    z = sum(w for p,w in cells)
    require(a<=z<a+3*n*n,"line total outside interval")
    return dict(side=n,start=a,axis=axis,fixed=fixed,cells=cells,line_sum=z,minimum=info["minimum"])


def cell_at(n,a,point):
    formula(n,a)
    require(type(point) is list and len(point)==3 and
            all(type(x) is int and 0<=x<n for x in point),"use three cell coordinates")
    line = line_at(n,a,"x",point[1:])
    return next((w for p,w in line["cells"] if p==point),0)


if __name__=="__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("n",type=int)
    p.add_argument("a",type=int)
    query = p.add_mutually_exclusive_group(required=True)
    query.add_argument("--line",nargs=3,metavar=("AXIS","U","V"))
    query.add_argument("--cell",nargs=3,type=int,metavar=("X","Y","Z"))
    args = p.parse_args()
    try:
        if args.line:
            d,x,y = args.line
            result = line_at(args.n,args.a,d,[int(x),int(y)])
        else:
            result = cell_at(args.n,args.a,args.cell)
        print(json.dumps(result,separators=(",",":")))
    except ValueError as exc:
        p.error(str(exc))
