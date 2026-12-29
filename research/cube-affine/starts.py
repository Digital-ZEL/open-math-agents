"""Enumerate the distinct starts of NumberCube.Half.many, or test the construction."""
import argparse
import json
from formulas import build
from verify import require

# Each triple gives twice the slope and inclusive limits on the constant.
RANGES = [
    (-12,1,12), (-11,-2,2), (-10,-8,9), (-9,-2,2), (-8,-10,10),
    (-7,-2,2), (-6,-11,6), (-5,-2,2), (-4,-11,7), (-3,-2,2),
    (-2,-3,1), (0,-12,-1), (0,1,7), (1,0,2), (2,-3,8),
    (3,-2,2), (4,-2,2), (5,-3,1), (6,-21,0),
]


def raw(q):
    return [(d*q+1)//2+b for d,x,y in RANGES for b in range(x,y+1)]


def starts(n):
    require(type(n) is int and n >= 14 and n%2 == 0, "even side >= 14 required")
    ts = raw((n//2)**2)
    require(len(ts)==189 and ts==sorted(set(ts)), "overlap")
    both = ts + [1-3*n*n-t for t in ts]
    require(len(set(both))==378, "reflection collision")
    return both


def sweep(limit):
    require(len(set(raw(36))) < 189, "expected overlap on side 12")
    for n in (12,15):
        try:
            starts(n)
        except ValueError:
            continue
        raise ValueError("outside domain accepted")
    count = lines = 0
    for n in range(14,limit+1,2):
        for a in starts(n):
            info, cells = build(n,a)
            require(info['minimum']==len(cells)==3*n*n//2, "support error")
            count += 1
            lines += 3*n*n
        print('through side',n,':',count,'distinct signed inputs,',lines,'line sums',flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('side',type=int)
    p.add_argument('--sweep',action='store_true',help='test even sides from 14 through SIDE')
    args = p.parse_args()
    if args.sweep:
        starts(args.side)
        sweep(args.side)
    else:
        print(json.dumps(starts(args.side)))
