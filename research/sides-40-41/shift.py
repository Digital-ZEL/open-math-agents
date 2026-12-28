"""Five optimal starts at each odd expansion of a zero-slack row.

Use 'python3 shift.py 40 1214 3 12 --cells' for a JSON witness.
Use 'python3 shift.py --audit 3' to rebuild and check all five shifts
of all 272 seeds at factor three.
"""
from collections import defaultdict
from functools import lru_cache
import argparse
import json
from lift import coloring
from verify import construct, check, minimum, require

SEEDS = {40: (1214, 133), 41: (1295, 139)}
SHIFTS = (0, 3, 6, 9, 12)


@lru_cache(maxsize=1)
def split(n, t):
    """Check the hypotheses directly from the signed-cube table."""
    first, count = SEEDS[n]
    require(t in range(first, first + 27*count, 27), "not a zero-slack seed")
    cells = construct(n, t)
    s = check(n, t, cells)
    N = 3*n*n
    c = 5*N-9*s
    require(s == minimum(n, t) and 0 < 2*c < N and 2*t+3*c == 2*N+1, "wrong seed")
    color = coloring(n, cells)
    require(color is not None, "seed not liftable")
    values = {tuple(p): b for p, b in cells}
    cycles = {p for p in color if values[p] < t+c}
    anchors = set(color) - cycles
    hidden = set(values) - set(color)
    lines = defaultdict(list)
    for p in values:
        for axis in range(3):
            lines[axis, p[:axis]+p[axis+1:]].append(p)
    hits = defaultdict(list)
    edges = []
    for row in lines.values():
        if len(row) == 1:
            continue
        p, q = row
        if p in cycles or q in cycles:
            require(p in cycles and q in cycles and color[p] != color[q], "cycle edge")
            edges.append(values[p] + values[q])
        else:
            if p in hidden:
                p, q = q, p
            require(p in anchors and q in hidden, "anchor incidence")
            hits[p].append(values[q])
    require(sorted(values[p] for p in cycles) == list(range(t,t+c)), "low sums")
    require(sorted(edges) == list(range(t+N-c,t+N)), "high sums")
    require(len(anchors)*3 == N-2*c and all(sorted(hits[p]) == [1,2] for p in anchors),
            "each anchor must meet offsets one and two")
    return (s, c, [(p, values[p], color[p]) for p in sorted(cycles)],
            sorted(anchors), [(p, values[p]) for p in sorted(hidden)])


def build(n, t, m, e, reflect=False):
    require(m >= 3 and m % 2 == 1 and e in SHIFTS, "odd factor >= 3 and shift 0,3,6,9,12 required")
    s, c, cycles, anchors, hidden = split(n, t)
    W = m*m
    h = W//2
    k = n*m
    M, C = 3*k*k, W*c
    L = M-2*C
    T = W*t-h-e
    require(T > 0 and 2*T+3*C+2*e == 2*M+1 and L >= e, "shift identity")
    # The two gaps are tiled independently by triples of consecutive integers.
    bases = iter([*range(T+C, T+M-C-e, 3), *range(T+M-e, T+M, 3)])
    cells = []
    for i in range(W):
        u, v = divmod(i, m)
        z = (u+v) % m

        def pos(p):
            return [m*p[0]+u, m*p[1]+v, m*p[2]+z]

        a, b = i-h, i if i <= h else i-W
        offsets = (a, b, -a-b)
        cells.extend([pos(p), W*x+offsets[j]-e] for p, x, j in cycles)
        cells.extend([pos(p), next(bases)] for p in anchors)
        cells.extend([pos(p), x] for p, x in hidden)
    require(next(bases, None) is None, "unused triple")
    if reflect:
        T = 1-M-T
        cells = [[p, -x] for p, x in cells]
    r = max(0, (2*M+1-2*max(T,1-M-T))//3)
    require(check(k,T,cells) == W*s == (5*M-r+8)//9, "shifted optimum")
    return dict(side=k,start=T,minimum=W*s,seed_side=n,seed_start=t,factor=m,shift=e), cells


def audit(m):
    for n,(first,count) in SEEDS.items():
        separated = 0
        for j in range(count):
            t = first + 27*j
            _, c, *_ = split(n, t)
            separated += 3*c >= 3*n*n
            for e in SHIFTS:
                build(n,t,m,e)
        require(separated == (44 if n == 40 else 46), "separated count")
        print(f"Side {n*m} passed. Checked {count*len(SHIFTS)} arrays from {count} seeds, "
              f"including {separated} seeds with separated blocks.",flush=True)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("side", nargs="?", type=int, choices=SEEDS)
    p.add_argument("start", nargs="?", type=int)
    p.add_argument("factor", nargs="?", type=int)
    p.add_argument("shift", nargs="?", type=int, choices=SHIFTS)
    p.add_argument("--reflect", action="store_true")
    p.add_argument("--cells", action="store_true")
    p.add_argument("--audit", type=int)
    args = p.parse_args()
    if args.audit is not None:
        audit(args.audit)
    else:
        if None in (args.side,args.start,args.factor,args.shift):
            p.error("supply seed side, seed start, odd factor and shift")
        report, result = build(args.side,args.start,args.factor,args.shift,args.reflect)
        print(json.dumps(result if args.cells else report,separators=(",",":")))
