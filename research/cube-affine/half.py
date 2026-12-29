"""Half support at eighteen starts on even sides >= 6, ten on side 4 and odd expansions. Python 3.9+."""
import argparse
import json
from itertools import product
from verify import check, require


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


def parameters(n, a):
    """Find an odd multiplier by trying the eighteen possible seed offsets."""
    require(type(n) is int and n >= 4 and n%2 == 0 and type(a) is int, "even side >= 4 required")
    q = (n//2)**2
    t = max(a, 1-12*q-a)
    delta = 3*q-t
    for r in range(17,-1,-1):
        w,rem = divmod(2*delta+1,2*r+1)
        if rem==0 and w>0 and q%w==0 and q//w>=(4 if r<10 else 5 if r<13 else 6 if r<15 else 7):
            return q//w, r, w
    raise ValueError("start outside the boundary formulas and their odd multiples")


def multiply(q, r, w):
    require(type(w) is int and w > 0 and w%2 == 1, "positive odd factor required")
    h = w//2
    for row in labels(q, r):
        for i in range(w):
            j = (i+h)%w
            yield tuple(w*x+offset for x,offset in zip(row,(i,j)*3))


def construct(n, a):
    seed, r, w = parameters(n,a)
    k = n//2
    q = k*k
    t = max(a, 1-12*q-a)
    sign = 1 if t == a else -1
    cycle = [(1,0,0), (1,1,0), (0,1,0), (0,1,1), (0,0,1), (1,0,1)]
    out = []
    for (i,j), row in zip(product(range(k), repeat=2), multiply(seed,r,w)):
        h = (i+j)%k
        for (x,y,z), v in zip(cycle, row):
            out.append([[2*i+x,2*j+y,2*h+z],sign*(t+v)])
    return sorted(out)


def build(n, a):
    cells = construct(n, a)
    s = 3*n*n//2
    require(check(n,a,cells) == s, "wrong support")
    q,r,w = parameters(n,a)
    return dict(side=n, start=a, minimum=s, cycles=s//6, seed_cycles=q,
                seed_offset=r, multiplier=w, offset=s//2-max(a,1-2*s-a)), cells


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("side", type=int)
    p.add_argument("start", type=int)
    p.add_argument("--cells", action="store_true")
    args = p.parse_args()
    info, cells = build(args.side, args.start)
    print(json.dumps(cells if args.cells else info, separators=(",",":")))
