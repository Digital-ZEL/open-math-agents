"""Distinct certified starts, using every direct template and both signs."""
import argparse
import json
from formulas import TABLE, base, build
from verify import require


def starts(n):
    require(type(n) is int and n >= 10 and n % 2 == 0, 'even side >= 10 required')
    q = (n//2)**2
    # The last 22 terms include the earlier boundary theorem.
    ts = set(range(3*q-21, 3*q+1))
    for d in TABLE:
        if d['parity'] not in (None,q%2):
            continue
        require(q >= d['q'], 'insufficient seed size')
        u = base(d,q)
        ts.update(range(u+d['lo'],u+d['hi']+1))
    require(min(ts) == 1-6*q and max(ts) == 3*q, 'range mismatch')
    both = sorted(ts | {1-12*q-t for t in ts})
    count = {10:382, 12:434}.get(n,444 if n%4==0 else 416)
    require(len(both) == count, 'wrong number of distinct starts')
    return both


def sweep(limit):
    for n in [8,9,11]:
        try:
            starts(n)
        except ValueError:
            continue
        raise ValueError('accepted invalid input')
    starts(limit)
    inputs = lines = 0
    for n in range(10,limit+1,2):
        for a in starts(n):
            info, cells = build(n,a)
            require(len(cells)==info['minimum']==3*n*n//2,'wrong support')
            inputs += 1
            lines += 3*n*n
        print('through side',n,inputs,'signed inputs,',lines,'line sums',flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('side',type=int)
    p.add_argument('--sweep',action='store_true')
    args = p.parse_args()
    if args.sweep:
        sweep(args.side)
    else:
        print(json.dumps(starts(args.side)))
