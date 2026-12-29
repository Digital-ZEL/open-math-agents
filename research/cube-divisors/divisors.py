"""Generate 34 starts per eligible odd divisor of (n/2)^2. Python 3.9+."""
import argparse
import json
from math import isqrt


def eligible(k):
    square = k*k
    for i in range(1,isqrt(square)+1):
        if square%i:
            continue
        for w in sorted({i,square//i}):
            if w%2 and square//w >= 4:
                yield w


def starts(n):
    if type(n) is not int or n < 4 or n%2:
        raise ValueError("even side from four required")
    k = n//2
    square = k*k
    result = {}
    for w in sorted(eligible(k)):
        h = w//2
        ts = []
        for c in range(-6,4):
            for b in (0,1):
                if (c,b) in {(-6,0),(0,0),(3,1)}:
                    continue
                ts.append(c*square+w*b-h)
        result[w] = ts+[1-12*square-t for t in ts]
    if len({t for group in result.values() for t in group}) != 34*len(result):
        raise RuntimeError("duplicate start")
    return result


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('side',type=int)
    p.add_argument('--summary',action='store_true')
    args = p.parse_args()
    table = starts(args.side)
    if args.summary:
        print(json.dumps(dict(side=args.side,multipliers=list(table),starts=34*len(table),
                              minimum=3*args.side**2//2)))
    else:
        print(json.dumps(table))
