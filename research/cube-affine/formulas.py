"""Construct and independently check an even signed cube. Python 3.9+."""
import argparse
import json
from itertools import product
from pathlib import Path
from verify import require, check

TABLE = json.loads(Path(__file__).with_name('templates.json').read_text())
STEP = (1, 1, -2) * 2


def base(band, q):
    c = band['c']
    return (c*q+band['parity'])//2 if band['half'] else c*q


def candidates(n, a):
    require(type(n) is int and n >= 4 and n % 2 == 0 and type(a) is int,
            "use an even integer side >= 4 and integer start")
    count = (n//2)**2
    t = max(a, 1-12*count-a)
    for band in TABLE:
        c = band['c']
        for b in range(band['lo'], band['hi']+1):
            # For the zero denominator every valid multiplier gives the same
            # start. Multiplier one has maximal seed and the required parity.
            mid = band['half']
            den = 2*b-1+(band['parity'] if mid else 0)
            num = 2*t-1-(c if mid else 2*c)*count
            w, rem = divmod(num,den) if den else (1,num)
            if rem or w <= 0 or count % w:
                continue
            q = count//w
            if q < band['q'] or band['parity'] not in (None, q % 2):
                continue
            yield band, b, q, w


def rows(band, b, q):
    require(band['lo'] <= b <= band['hi'] and q >= band['q']
            and band['parity'] in (None, q % 2), "outside proved range")
    fixed, moving = band['templates'][b-band['lo']]
    m, rem = divmod(q-len(fixed), len(moving))
    require(not rem and m >= 0, "wrong progression length")
    for row in fixed:
        yield tuple(x*m+y for x,y in row)
    for row in moving:
        for i in range(m):
            yield tuple(x*m+y+i*d for (x,y),d in zip(row, STEP))


def expanded(band, b, q, w):
    require(w > 0 and w % 2 == 1, "odd positive multiplier required")
    for row in rows(band, b, q):
        for i in range(w):
            j = (i+w//2)%w
            yield tuple(w*x+y for x,y in zip(row,(i,j)*3))


def construct(n, a, choice):
    band, b, q, w = choice
    k = n//2
    t = max(a, 1-12*k*k-a)
    require(k*k == q*w and t == w*(base(band,q)+b)-w//2, "start mismatch")
    sign = 1 if t == a else -1
    cycle = [(1,0,0), (1,1,0), (0,1,0), (0,1,1), (0,0,1), (1,0,1)]
    cells = []
    for (i,j), row in zip(product(range(k),repeat=2),expanded(*choice)):
        for (x,y,z), v in zip(cycle,row):
            cells.append([[2*i+x,2*j+y,2*((i+j)%k)+z],sign*(t+v)])
    return sorted(cells)


def build(n, a):
    choice = min(candidates(n,a), key=lambda x:x[3], default=None)
    if choice is None:
        # The first eighteen boundary formulas are also used in Many.lean.
        from half import build as older
        return older(n,a)
    band,b,q,w = choice
    cells = construct(n,a,choice)
    s = check(n,a,cells)
    require(s == 3*n*n//2, "wrong support")
    return dict(side=n,start=a,minimum=s,formula=band['name'],c=band['c'],
                b=b,half=band['half'],seed_cycles=q,multiplier=w), cells


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('side',type=int)
    p.add_argument('start',type=int)
    p.add_argument('--cells',action='store_true')
    args = p.parse_args()
    info, cells = build(args.side,args.start)
    print(json.dumps(cells if args.cells else info,separators=(',',':')))
