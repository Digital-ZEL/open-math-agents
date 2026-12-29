"""Odd zero-interval construction from the companion zero-interval proof."""
from functools import lru_cache
import json
from pathlib import Path
from labels import require
ROOT = Path(__file__).resolve().parent
HEX = ((1,0,0),(1,1,0),(0,1,0),(0,1,1),(0,0,1),(1,0,1))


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


def template(r, m):
    """Fixed rows, then the initial row of a progression of length m."""
    if r == 0:
        return [
            (2*m+13, m+1, 6*m+22, m+2, 2*m+11, 5*m+17),
            (4*m+10, m+6, 4*m+16, m+5, 4*m+12, 5*m+21),
            (4*m+14, m+4, 4*m+15, 5*m+19, 2*m+7, 5*m+18),
            (7*m+27, 0, 5*m+20, 2*m+9, m+3, 2*m+8),
        ], (1, 5*m+22, 4*m+8, m+7, 4*m+17, 4*m+13)
    if r == 1:
        return [
            (2*m+6, 5*m+7, 2*m+4, 7*m+13, 2*m+3, 7*m+12),
            (2*m+5, m+1, m+2, 6*m+10, m, 6*m+9),
        ], (0, 5*m+9, 4*m+5, m+3, 4*m+7, 4*m+6)
    if r == 2:
        return [
            (2*m+5, m+2, 0, 5*m+10, 4*m+7, 5*m+9),
            (m+4, 4*m+8, 1, 7*m+12, m+3, 8*m+15),
        ], (2, 5*m+11, 4*m+4, m+5, 4*m+9, 4*m+5)
    if r == 3:
        return [
            (0, 2*m+7, m+3, 6*m+12, 2*m+6, 7*m+14),
            (1, m+4, 8*m+15, 2, 5*m+11, 2*m+5),
        ], (3, 5*m+12, 4*m+6, m+5, 4*m+9, 4*m+7)
    if r == 4:
        return [
            (0, 2*m+8, 2, 8*m+17, 1, 7*m+16),
            (3, m+4, 2*m+7, m+5, 7*m+15, 2*m+6),
        ], (4, 5*m+13, 4*m+7, 4*m+10, m+6, 4*m+8)
    if r == 5:
        return [
            (m+3, 7*m+22, m+4, m+8, m+5, 8*m+26),
            (0, 4*m+14, 1, m+6, 2, 7*m+21),
            (m+7, 4*m+13, 5*m+15, 2*m+9, 2*m+10, 7*m+20),
        ], (3, 5*m+18, 4*m+9, 4*m+15, m+9, 4*m+10)
    if r == 6:
        return [
            (0, m+9, m+5, 8*m+26, 3, 7*m+22),
            (m+4, m+8, 2, 4*m+14, 1, 7*m+23),
            (m+6, m+7, 7*m+21, 2*m+11, 2*m+10, 7*m+20),
        ], (4, 5*m+18, 4*m+11, m+10, 4*m+15, 4*m+10)
    if r == 7:
        return [
            (0, m+9, 2, 4*m+16, 1, 8*m+27),
            (2*m+12, 4, 8*m+26, 3, 7*m+23, 2*m+10),
            (m+7, m+8, 5, 4*m+14, 6, 8*m+25),
        ], (7, 5*m+19, 4*m+12, m+10, 4*m+17, 4*m+9)
    if r == 8:
        return [
            (m+5, m+11, m+6, 4, m+7, 8*m+32),
            (7*m+28, 1, 4*m+18, 0, 7*m+27, 2*m+13),
            (8*m+34, m+8, 7*m+26, 2*m+12, 7*m+24, m+9),
            (7*m+29, 2, 4*m+19, 4*m+16, m+10, 3),
        ], (5, 5*m+22, 4*m+13, m+12, 4*m+20, 4*m+12)
    if r == 9:
        return [
            (0, m+12, m+7, 8*m+31, m+9, 8*m+35),
            (1, m+13, 2, 7*m+29, 2*m+14, 7*m+28),
            (m+6, m+11, 7*m+26, m+10, m+8, 8*m+33),
            (3, 4*m+19, 5, 4*m+16, 4, 7*m+30),
        ], (6, 5*m+23, 4*m+14, 4*m+20, m+14, 4*m+13)
    if r == 10:
        return [
            (0, m+13, 2, 2*m+16, 7*m+33, 2*m+21),
            (1, 7*m+34, 4, 5*m+28, 2*m+15, 7*m+36),
            (5, m+12, 6*m+32, m+9, m+10, 7*m+35),
            (3, 2*m+17, m+7, 8*m+41, m+6, 2*m+19),
            (6*m+31, m+8, 8*m+38, m+14, 8*m+39, m+11),
        ], (6, 5*m+29, 4*m+16, m+15, 4*m+23, 4*m+21)
    if r == 11:
        return [
            (0, m+13, 1, m+14, 2, 4*m+24),
            (8*m+43, m+9, 8*m+41, m+10, m+11, m+12),
            (7*m+35, 3, 4*m+22, 4*m+21, 5*m+26, 6),
            (7*m+33, 7, 4*m+23, 4, 7*m+32, 2*m+16),
            (8*m+37, 5, 8*m+39, m+15, 8*m+38, m+8),
        ], (8, 5*m+28, 4*m+16, 4*m+25, m+16, 4*m+15)
    if r == 12:
        return [
            (0, m+15, 2, 4*m+26, 1, 8*m+45),
            (3, 4*m+27, 4, m+14, 5, 7*m+36),
            (8*m+43, m+10, 2*m+16, 9, 8*m+39, m+11),
            (7*m+38, 6, 7*m+37, 2*m+19, 7*m+32, 2*m+17),
            (4*m+25, 7, 8*m+40, m+12, 8, m+13),
        ], (10, 5*m+29, 4*m+19, m+16, 4*m+28, 4*m+16)
    if r == 13:
        return [
            (0, m+17, 2, 4*m+30, 3, 8*m+53),
            (1, 7*m+44, 5, m+15, 6, 7*m+46),
            (8*m+51, 4, 4*m+31, 7, 8*m+47, m+11),
            (2*m+23, 6*m+34, m+16, 4*m+27, 9, 7*m+42),
            (8*m+49, m+12, 2*m+18, m+13, 10, m+14),
            (8, 2*m+19, 7*m+45, 2*m+21, 7*m+39, 2*m+20),
        ], (11, 5*m+34, 4*m+23, m+18, 4*m+32, 4*m+20)
    if r == 14:
        return [
            (0, m+20, 2, 2*m+23, 3, 2*m+27),
            (1, 5*m+44, 4, 2*m+25, 6, 8*m+60),
            (2*m+22, 10, 5*m+40, 7, 8*m+50, 12),
            (11, 5*m+43, 9, 7*m+46, 5, 8*m+53),
            (8, m+16, m+17, m+21, m+14, 7*m+45),
            (7*m+47, m+13, m+15, 7*m+48, m+19, m+18),
        ], (13, 5*m+45, 4*m+22, m+22, 4*m+29, 4*m+27)
    if r == 15:
        return [
            (0, 2*m+29, 1, 2*m+30, 2, 7*m+56),
            (3, 7*m+54, 5, 8*m+61, 4, 7*m+57),
            (2*m+28, 6, 1*m+19, 7, 1*m+20, 8),
            (13, 2*m+22, 11, 7*m+51, 12, 8*m+59),
            (8*m+58, 10, 8*m+60, 9, 7*m+55, 1*m+18),
            (2*m+27, 1*m+14, 2*m+25, 7*m+52, 2*m+23, 1*m+15),
            (2*m+21, 1*m+16, 2*m+24, 7*m+50, 1*m+17, 2*m+26),
        ], (14, 5*m+43, 4*m+30, 1*m+21, 4*m+35, 4*m+29)
    if r == 16:
        return [
            (0, 1*m+23, 2, 2*m+26, 3, 2*m+31),
            (1, 2*m+29, 4, 5*m+47, 6, 8*m+65),
            (5*m+49, 5, 7*m+52, 7, 7*m+54, 9),
            (5*m+50, 12, 2*m+24, 6*m+51, 2*m+25, 14),
            (2*m+27, 8, 8*m+57, 10, 8*m+60, 13),
            (11, 1*m+16, 7*m+53, 1*m+15, 1*m+17, 8*m+61),
            (1*m+18, 1*m+19, 7*m+55, 1*m+22, 1*m+21, 1*m+20),
        ], (15, 5*m+51, 4*m+26, 1*m+24, 4*m+33, 4*m+31)
    if r == 17:
        return [
            (0, 1*m+22, 2, 2*m+31, 1, 5*m+49),
            (8*m+67, 3, 1*m+23, 5, 2*m+29, 6),
            (4, 5*m+47, 7, 5*m+46, 9, 8*m+65),
            (5*m+48, 8, 7*m+52, 10, 8*m+61, 11),
            (2*m+27, 13, 2*m+25, 5*m+40, 2*m+24, 7*m+51),
            (6*m+50, 1*m+16, 14, 1*m+15, 8*m+62, 1*m+17),
            (12, 1*m+19, 1*m+18, 1*m+21, 1*m+20, 8*m+56),
        ], (15, 5*m+50, 4*m+24, 1*m+24, 4*m+36, 4*m+31)
    raise ValueError("use an offset from 0 through 17")


def labels(q, r):
    require(type(q) is int and q >= 4 and type(r) is int and 0 <= r <= (9 if q==4 else 12 if q==5 else 14 if q==6 else 17), "invalid label request")
    m = q - len(template(r, 0)[0])
    fixed, base = template(r, m)
    step = (1, 1, -2, 1, 1, -2)
    for row in fixed:
        yield row
    for i in range(m):
        yield tuple(x+i*d for x,d in zip(base,step))


def build(n,t):
    _,_,j,q = parameters(n)
    for ring,values in zip(geometry(n),weights(j,-t,q),strict=True):
        yield from zip(ring,values,strict=True)
