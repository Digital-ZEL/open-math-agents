"""Reconstruct all fourteen starts from two labelings of one geometry per side.

Run 'python3 bands.py' for the audit, or 'python3 bands.py 96 7033 --cells'
to export the signed cube for an individual start.
"""
import argparse
from collections import defaultdict
from functools import lru_cache
import gzip
import json
from pathlib import Path

from verify import check, require
from audit import sums, lower

BANDS = {96: (7034, 13833), 99: (7655, 14724), 102: (7925, 15615), 105: (8573, 16560)}
ROOT = Path(__file__).resolve().parent


def edges(row):
    return [(p, row[(i+1) % len(row)]) for i, p in enumerate(row)]


@lru_cache(maxsize=1)
def certificate(n):
    t0, s = BANDS[n]
    N = 3*n*n
    c = 5*N-9*s
    q, h = c//3, c//2
    require(c % 6 == 3 and N-2*c >= 15 and 2*t0+3*c == 2*N+1, "parameters")
    with gzip.open(ROOT/f"band{n}.json.gz","rt",encoding="utf-8") as handle:
        data = json.load(handle)
    cycles = [list(map(tuple,row)) for row in data["cycles"]]
    vertices = [p for row in cycles for p in row]
    anchors, ones, twos = [list(map(tuple,data[key])) for key in ("anchors","ones","twos")]
    points = vertices+anchors+ones+twos
    require(all(len(p) == 3 and all(type(x) is int and 0 <= x < n for x in p)
                for p in points), "coordinate")
    require(len(points) == len(set(points)) == s and len(vertices) == c and
            3*len(anchors) == N-2*c and all(len(row) >= 3 for row in cycles), "geometry size")
    lines = defaultdict(list)
    for p in points:
        for i in range(3):
            lines[i, p[:i]+p[i+1:]].append(p)
    require(len(lines) == N and all(len(row) in (1,2) for row in lines.values()), "line sizes")
    singles = sorted(row[0] for row in lines.values() if len(row) == 1)
    require(singles == sorted(vertices+anchors), "singleton lines")
    actual = {frozenset(row) for row in lines.values() if len(row)==2}
    cycle_edges = [edge for row in cycles for edge in edges(row)]
    expected = {frozenset(edge) for edge in cycle_edges}
    require(len(expected) == c and expected <= actual, "cycle edges")
    offsets = {p:i for i,group in enumerate((ones,twos),1) for p in group}
    neighbors = {p:[] for p in anchors}
    for pair in actual-expected:
        a, b = pair
        if a in offsets:
            a,b = b,a
        require(a in neighbors and b in offsets, "wrong anchor edge")
        neighbors[a].append(offsets[b])
    require(all(sorted(v)==[1,2] for v in neighbors.values()), "anchor offsets")
    for key in ("ordinary","modified"):
        v = data[key]
        require(all(type(x) is int for x in v) and sorted(v) == list(range(c)), "label permutation")
        label = dict(zip(vertices,v))
        got = sorted(label[p]+label[r]-h for p,r in cycle_edges)
        target = list(range(c)) if key == "ordinary" else [x for x in range(-2,c+1) if x<q-2 or x>q]
        require(got == target, "adjacent sums")
    return vertices, anchors, offsets, data["ordinary"], data["modified"]


def build(n, a):
    require(n in BANDS and type(a) is int, "unsupported side or start")
    t0, s = BANDS[n]
    N = 3*n*n
    t = max(a, 1-N-a)
    e = t0-t
    require(0 <= e <= 13, "start outside the checked band and its reflection")
    k, r = divmod(e,3)
    c = 5*N-9*s
    vertices, anchors, offsets, ordinary, modified = certificate(n)
    labels = ordinary if r==0 else modified if r==1 else [c-1-x for x in modified]
    b = t+N-c-3*k
    bases = list(range(t+c, b-(3 if r else 0), 3))
    if r:
        bases.append(b+r*(c//3)-3)
    bases.extend(range(t+N-3*k, t+N, 3))
    require(len(bases)==len(anchors), "number of triples")
    values = {p:t+x for p,x in zip(vertices,labels)}
    values.update(zip(anchors,bases))
    values.update(offsets)
    sign = 1 if a==t else -1
    cells = [[list(p),sign*v] for p,v in sorted(values.items())]
    require(check(n,a,cells)==s==lower(N,t), "dense check or lower bound")
    return dict(side=n, start=a, last=a+N-1, minimum=s, shift=e, reflected=a!=t), cells


def audit(n):
    t0, s = BANDS[n]
    N = 3*n*n
    for e in range(14):
        t = t0-e
        for a in (t, 1-N-t):
            info, cells = build(n,a)
            row = [((x*n+y)*n+z,v) for (x,y,z),v in cells]
            require(sums(n,row)==list(range(a,a+N)) and len(row)==s, "sparse check")
    require(lower(N,t0+1)==s+1 and lower(N,t0-14)==s-1,"lower-bound endpoints")
    print(f"Side {n} passed. {t0-13} through {t0} and reflections, minimum {s}, "
          f"{28*N} line sums in each check.",flush=True)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("side", type=int, choices=BANDS, nargs="?")
    p.add_argument("start", type=int, nargs="?")
    p.add_argument("--cells", action="store_true")
    args = p.parse_args()
    if args.start is None:
        if args.cells:
            p.error("supply a side and start with --cells")
        for side in ([args.side] if args.side else BANDS):
            audit(side)
    else:
        info,cells = build(args.side,args.start)
        print(json.dumps(cells if args.cells else info,separators=(",",":")))
