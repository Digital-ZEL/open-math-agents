"""Check eligibility for the established odd-factor lift and optionally construct it."""
from itertools import groupby
from operator import itemgetter
from verify import construct, table, check, require, json
import argparse

def coloring(n, cells):
    lines = {}
    for coords, _ in cells:
        p = tuple(coords)
        for i in range(3):
            lines.setdefault((i, p[:i]+p[i+1:]), []).append(p)
    if len(lines) != 3*n*n:
        return None
    visible = {r[0] for r in lines.values() if len(r) == 1}
    adj = {p: set() for p in visible}
    for r in lines.values():
        if len(r) > 2 or visible.isdisjoint(r):
            return None
        if len(r) == 2 and all(p in visible for p in r):
            x,y = r
            adj[x].add(y)
            adj[y].add(x)
    color = {}
    for p in sorted(adj):
        require(len(adj[p]) <= 2, "unexpected degree")
        color[p] = min({0,1,2}-{color.get(q) for q in adj[p]})
    return color

def eligible(n):
    good = [t for t,_ in table(n) if coloring(n, construct(n,t)) is not None]
    intervals = []
    for _,group in groupby(enumerate(good), key=lambda pair: pair[1]-pair[0]):
        values = list(map(itemgetter(1),group))
        intervals.append([values[0],values[-1]])
    return intervals

def build(n, a, m):
    require(m >= 3 and m % 2, "use an odd factor at least three")
    row = construct(n, a)
    check(n, a, row)
    color = coloring(n, row)
    require(color is not None, "seed geometry is ineligible")
    W = m*m
    h = W//2
    out = []
    for i in range(W):
        u,v = divmod(i, m)
        A = i-h
        B = i if i <= h else i-W
        delta = (A, B, -A-B, 0)
        for p,b in row:
            x,y,z = p
            out.append([[m*x+u,m*y+v,m*z+(u+v)%m], W*b+delta[color.get(tuple(p),3)]])
    N = 3*(n*m)**2
    start = W*a-h
    t = max(start,1-N-start)
    lower = N//2 if t <= 0 else max((N+1)//2, (5*N-max(0,(2*N+1-2*t)//3)+8)//9)
    if N%2 and 4*t == N+29:
        lower += 1
    support = check(n*m, start, out)
    require(lower <= support == W*len(row), "inconsistent bounds")
    return dict(side=n*m, start=start, lower_bound=lower, upper_bound=support,
                minimum=support if lower==support else None), sorted(out)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('side', type=int, choices=[36,37], nargs='?')
    parser.add_argument('start', type=int, nargs='?')
    parser.add_argument('factor', type=int, nargs='?')
    parser.add_argument('--cells', action='store_true')
    a = parser.parse_args()
    if a.side is None:
        for n in [36,37]:
            print(n, eligible(n), flush=True)
    else:
        if a.start is None or a.factor is None:
            parser.error("supply side, start and odd factor")
        info,row = build(a.side,a.start,a.factor)
        print(json.dumps(row if a.cells else info,separators=(',',':')))
