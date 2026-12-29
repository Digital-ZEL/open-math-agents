"""The first positive starts on odd sides. See README.md for the two insertions."""
import json
import lzma
from functools import lru_cache
from itertools import chain
from labels import require
import zero


@lru_cache(None)
def seeds():
    return {(j,t):(p,cycles,alt) for j,t,p,cycles,alt in zero.load("positive.json")}


def delta(alt,t,i):
    if alt:
        return -t if 3<=i<=6 else 0
    return t if i in (29,34) else 0


def grow(params,cycles,t,q,alt):
    offsets = zero.cuts(params)
    for r,cycle in enumerate(cycles):
        yield [x+q*sum(d<=x for d in offsets)-(t if alt and r==0 and k in (4,6) else 0)
               for k,x in enumerate(cycle)]
    a,b,c,e,f = params
    for i in range(q):
        u = 2*(q-i)+a
        yield [u,2*q+b+i,8*q+c+i,u+1,4*q+e+i,6*q+f+i]


def insertion(r,b,alt):
    origin = 12*r+(0 if b<=5 else 2*b)
    return origin+(4 if alt else 1),origin,origin


@lru_cache(None)
def table():
    with lzma.open(zero.ROOT/"small.json.xz","rt") as f:
        return json.load(f)


def build(n,t):
    require(type(n) is int and n>=5 and n%2 and type(t) is int and 1<=t<=12,"first twelve domain")
    if n<11 or 25<=n<=45:
        for i,w in table()[str(n)][t-1]:
            yield (i//(n*n),(i//n)%n,i%n),w
        return
    if n<=23:
        r,b = 0,(n-5)//2
        j = b%6
        q = (3*n*n-75-24*j)//12
        rings = zero.load("tiles.json")[str(b)]
    else:
        r,b,j,q = zero.parameters(n)
        rings = zero.geometry(n)
    p,cycles,alt = seeds()[j,t]
    for ring,row in zip(rings,grow(p,cycles,t,q,alt),strict=True):
        yield from zip(ring,row,strict=True)
    yield insertion(r,b,alt),t


def inspect(j,t,p,cycles,alt):
    """Check a mark identity as an exact pair (constant, coefficient of q)."""
    a,b,c,e,f = p
    cuts = zero.cuts(p)
    top = t+74+24*j
    require(type(alt) is bool and abs(b+c-e-f)==1, "last interleaving")
    require(cuts==sorted(cuts) and t<cuts[0] and cuts[-1]<=top+1,"affine cuts")
    require(list(map(len,cycles))==[22,15]+[4]*(3*j),"cycle lengths")
    def pair(x):
        return x,sum(v<=x for v in cuts)
    marks = []
    for row in cycles:
        for x,y in zip(row,row[1:]+row[:1]):
            i = len(marks)//2
            marks.extend((pair(x),(x+y+delta(alt,t,i),pair(x)[1]+pair(y)[1])))
    require(sorted(marks)==[pair(x) for x in range(t+1,top+1)],"coefficient mismatch")
    return len(marks)


def geometry_check():
    """Check exactly which lines change at the seven possible centers."""
    for b in range(3,10):
        n = 2*b+5
        lines = {}
        def project(p):
            x,y,z = p
            return (0,y,z),(1,x,z),(2,x,y)
        rings = zero.load("tiles.json")[str(b)]
        require([len(row) for row in rings]==[22,15]+[4]*(3*(b%6))+[6]*((3*n*n-75-24*(b%6))//12),"center shape")
        points = list(chain.from_iterable(rings))
        require(len(set(map(tuple,points)))==len(points) and all(0<=x<n for p in points for x in p),"center points")
        for i,p in enumerate(points):
            for line in project(p):
                lines.setdefault(line,[]).append(i)
        require(len(lines)==3*n*n-1,"center hole")
        idx = 0
        for ring in rings:
            for i,p in enumerate(ring):
                u = idx+i
                actual = sorted(sorted(lines[line]) for line in project(p))
                expected = sorted([[u],sorted([u,idx+(i-1)%len(ring)]),sorted([u,idx+(i+1)%len(ring)])])
                require(actual==expected,"center adjacency")
            idx += len(ring)
        for alt in (False,True):
            hole,left,right = project(insertion(0,b,alt))
            require(hole not in lines,"missing hole")
            expected = [[4],[6]] if alt else [[29,30],[34,35]]
            require(sorted([lines[left],lines[right]])==expected,"insertion incidence")
    return 7
