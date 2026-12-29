"""Local incidence checks and earlier labeling formulas from the signed cube series."""
from collections import defaultdict
from itertools import product
from pathlib import Path
from functools import lru_cache
import json
ROOT = Path(__file__).resolve().parent
TILES = json.loads((ROOT/"blocks.json").read_bytes())


def require(test, message):
    if not test:
        raise ValueError(message)


# (edge pattern, parity of m) maps to b, progression base and fixed rows.
# Each pair (a,h) denotes a*q+h.
PATTERNS = {
    (0, 0): (2, [(2, 2), (8, 10), (8, 4), (0, 0), (10, 11), (8, 5)], [
        [(6, 9), (3, 0), (9, 8), (6, 8), (1, -2), (11, 9)],
        [(4, 5), (12, 11), (2, 0), (8, 9), (1, -1), (11, 10)],
        [(3, 1), (4, 4), (10, 10), (8, 7), (8, 8), (9, 9)],
        [(2, 1), (4, 2), (6, 6), (8, 6), (6, 7), (4, 3)],
    ]),
    (0, 1): (5, [(6, 18), (8, 23), (4, 2), (4, 13), (10, 27), (4, 3)], [
        [(0, 3), (8, 18), (0, 2), (10, 23), (6, 13), (12, 27)],
        [(4, 4), (4, 12), (10, 26), (4, 5), (6, 17), (8, 22)],
        [(4, 6), (8, 21), (6, 16), (4, 8), (12, 29), (2, 6)],
        [(4, 7), (10, 25), (4, 11), (7, 16), (11, 25), (2, 7)],
        [(0, 1), (9, 21), (4, 10), (2, 5), (5, 11), (9, 22)],
        [(0, 0), (12, 28), (6, 14), (5, 12), (11, 26), (7, 17)],
        [(4, 9), (8, 20), (10, 24), (6, 15), (8, 19), (2, 4)],
    ]),
    (1, 0): (2, [(10, 11), (4, 6), (4, 0), (8, 9), (6, 7), (4, 1)], [
        [(2, 5), (11, 9), (0, 1), (7, 6), (9, 7), (7, 5)],
        [(2, 4), (4, 2), (2, 2), (4, 3), (6, 6), (12, 11)],
        [(0, 0), (8, 7), (10, 9), (4, 4), (10, 10), (8, 8)],
        [(4, 5), (5, 4), (11, 10), (5, 5), (2, 3), (9, 8)],
    ]),
    (1, 1): (3, [(10, 16), (4, 9), (4, 1), (6, 11), (8, 13), (4, 2)], [
        [(4, 3), (4, 8), (4, 4), (6, 9), (5, 7), (2, 4)],
        [(0, 0), (6, 10), (8, 11), (10, 14), (8, 12), (10, 15)],
        [(0, 1), (10, 13), (4, 7), (7, 10), (0, 2), (9, 12)],
        [(7, 9), (9, 11), (5, 8), (11, 14), (2, 5), (11, 15)],
        [(4, 5), (12, 16), (2, 6), (12, 17), (4, 6), (2, 3)],
    ]),
}


def label_rows(m,kind,join):
    """Use the two runs, then join the first 'join' rows to form a long cycle."""
    b,base,fixed = PATTERNS[int(kind==1),m%2]
    q = (m-b)//2
    require(2*q+b==m and 1<=join<=q-2, "row count")
    def read(row):
        return [a*q+h for a,h in row]
    def progression(i):
        return [x+i*s for x,s in zip(read(base),(1,1,-2,1,1,-2))]
    rows = [progression(i) for i in range(2*q) if i not in (q-2,q-1)]
    if join>1:
        tail = rows[:join]
        left = [row[k] for row in tail[:-1] for k in (0,2,1)]
        mid = [tail[-1][k] for k in (0,1,2,3,5,4)]
        right = [row[k] for row in reversed(tail[:-1]) for k in (3,5,4)]
        right[-2],right[-1] = right[-1],right[-2]
        rows = [left+mid+right]+rows[join:]
    rows.extend(map(read,fixed))
    if kind==2:
        rows = [[6*m-1-v for v in row] for row in rows]
    g = (4+2*kind)*m+kind-3
    expected = list(range(3*m+kind-3,g))+list(range(g+3,9*m+kind))
    require([len(row) for row in rows]==[6*join]+[6]*(m-join),"cycle sizes")
    require(sorted(x for row in rows for x in row)==list(range(6*m)),"label permutation")
    require(sorted(x+y for row in rows for x,y in zip(row,row[1:]+row[:1]))==expected,"edge sums")
    return rows


def verify_tile(n, hole, tile, lengths):
    cycles, (anchors, ones, twos) = tile
    require(list(map(len, cycles)) == lengths, "wrong tile cycles")
    vertices = [tuple(p) for row in cycles for p in row]
    anchors, ones, twos = [list(map(tuple, group)) for group in (anchors,ones,twos)]
    points = vertices + anchors + ones + twos
    require(all(len(p)==3 and all(type(i) is int and 0<=i<n for i in p) for p in points)
            and len(points)==len(set(points)), "bad position")
    lines = defaultdict(list)
    for p in points:
        for k in range(3):
            lines[(k,)+p[:k]+p[k+1:]].append(p)
    expected = {(k,i,j) for k,i,j in product(range(3),range(n),range(n)) if max(i,j)>=hole}
    require(set(lines)==expected and all(len(row)<=2 for row in lines.values()), "line coverage")
    require(sorted(row[0] for row in lines.values() if len(row)==1)==sorted(vertices+anchors),
            "singleton lines")
    edges = {frozenset((tuple(x),tuple(y))) for row in cycles for x,y in zip(row,row[1:]+row[:1])}
    actual = {frozenset(row) for row in lines.values() if len(row)==2}
    require(len(edges)==len(vertices) and edges <= actual, "cycle edges")
    offset = {p:i for i,group in enumerate((ones,twos),1) for p in group}
    hits = {p:[] for p in anchors}
    for pair in actual-edges:
        x,y = pair
        if x in offset:
            x,y = y,x
        require(x in hits and y in offset, "double line")
        hits[x].append(offset[y])
    require(all(sorted(v)==[1,2] for v in hits.values()), "hidden neighbors")


def labels(m, gap):
    if gap:
        yield [4*m+3,4*m+6,4*m+4,m,2*m+2,2*m+1,5*m+7,4*m+5,5*m+8]
        for i in range(m):
            yield [i,5*m+9+i,4*m+1-2*i,4*m+7+i,m+1+i,4*m+2-2*i]
    else:
        yield [2*m+5,2*m+1,5*m+6,2*m+2,5*m+7,2*m+3,6*m+8,2*m+4,m]
        for i in range(m):
            yield [i,5*m+8+i,4*m+4-2*i,4*m+6+i,m+1+i,4*m+5-2*i]


def verify_labels(m, gap, join=0):
    c = 6*m+9
    rows = list(labels(m, gap))
    require(0 <= join <= m, "invalid join count")
    if join:
        head, tail = rows[0], rows[-join:]
        left = [row[i] for row in tail for i in (0,2,1)]
        order = (3,2,1,0,8,7,6,4,5) if gap else (8,7,6,5,4,3,2,0,1)
        middle = [head[i] for i in order]
        right = [row[i] for row in reversed(tail) for i in (3,5,4)]
        right[-2], right[-1] = right[-1], right[-2]
        rows = [left+middle+right]+rows[1:-join]
    require([len(row) for row in rows] == [9+6*join]+[6]*(m-join), "cycle lengths")
    require(sorted(x for row in rows for x in row) == list(range(c)), "label permutation")
    adj = sorted(x+y for row in rows for x,y in zip(row, row[1:]+row[:1]))
    target = (list(range(3*m+2,5*m+5)) + list(range(5*m+8,9*m+14))
              if gap else list(range(3*m+4,9*m+13)))
    require(adj == target, "edge sums")
    return rows


def latin(g,i,j):
    d = g if g%2 else g-1
    if i==j:
        return i
    if i==d:
        i = (j-1)%d
    elif j==d:
        j = (i+1)%d
    elif d<g and j==(i+1)%d:
        return d
    return (i+j)*((d+1)//2)%d


def six_labels(c, r):
    """Return the six-cycle rows and the first values of omitted triples."""
    require(c >= 18 and c % 6 == 0 and r in (0,1,2), "invalid label request")
    if c == 18 and r == 0:
        return [[16,4,3,11,14,10],[12,0,6,9,7,1],[13,5,17,2,15,8]], [9]
    if c == 18 and r == 1:
        return [[14,5,6,16,11,12],[0,7,1,8,2,13],[15,9,3,17,4,10]], [16]
    if c == 24 and r == 0:
        return [[23,11,12,18,14,5],[16,19,3,15,1,10],
                [20,13,7,2,22,9],[0,21,6,4,8,17]], [13]
    m = c//6-5+r
    if r == 0:
        fixed = [[2*m+13, m+2, 2*m+11, m+3, 2*m+9, 2*m+7],
                 [4*m+8, 4*m+23, 4*m+10, 5*m+28, 1, 5*m+29],
                 [4*m+12, 4*m+20, 4*m+14, 4*m+21, 4*m+15, 5*m+27],
                 [0, 5*m+24, 4*m+16, 5*m+25, 4*m+18, 5*m+26],
                 [m+4, 4*m+17, m+5, 4*m+22, m+6, 4*m+19]]
        base = [2, 5*m+30, 4*m+6, 4*m+24, m+7, 4*m+13]
        gaps = [4*m+17]
    elif r == 1:
        fixed = [[4*m+6, 4*m+19, 4*m+7, m+5, 4*m+8, 5*m+23],
                 [4*m+9, 4*m+18, 4*m+10, 0, 4*m+11, 5*m+21],
                 [5*m+22, 4*m+12, m+2, 4*m+16, m+1, 4*m+14],
                 [m+3, 4*m+13, 5*m+20, 4*m+15, m+4, 4*m+17]]
        base = [1, 5*m+24, 4*m+4, 4*m+20, m+6, 4*m+5]
        gaps = [4*m+7, 5*m+22]
    else:
        fixed = [[2*m+12, 5*m+13, 2*m+11, 2*m+4, m+3, 6*m+16],
                 [6*m+17, 2*m+9, m, 2*m+5, m+1, 2*m+10],
                 [m+2, 2*m+6, 5*m+14, 2*m+7, 5*m+15, 2*m+8]]
        base = [0, 5*m+16, 4*m+12, 4*m+13, m+4, 4*m+11]
        gaps = [4*m+12, 7*m+16]
    step = (1,1,-2,1,1,-2)
    return fixed + [[x+i*d for x,d in zip(base,step)] for i in range(m)], gaps


def checked_six_labels(c, r):
    rows, gaps = six_labels(c,r)
    require(all(len(row)==6 for row in rows), "cycle length")
    require(sorted(x for row in rows for x in row)==list(range(c)), "singleton labels")
    edges = sorted(x+y for row in rows for x,y in zip(row,row[1:]+row[:1]))
    triples = [b+i for b in gaps for i in range(3)]
    require(sorted(edges+triples)==list(range(c//2+r-len(triples),3*c//2+r)), "edges and gaps")
    return rows, gaps


def small_frame(N,e,frame):
    """For a single six-cycle, a short list of exceptional triples suffices."""
    H = N-7-e
    r = e%3
    special = [
        [(-17,2),(-14,5),(-12,2),(-8,5),(-6,2),(-2,5)],
        [(-25,2),(-22,2),(-19,10),(-17,2),(-14,4),(-12,4),(-7,10),(-5,4),(-3,10)],
        [(-24,2),(-21,2),(-18,12),(-16,9),(-14,9),(-12,2),(-9,12),(-4,12),(-2,9)]
    ][r]
    pairs = [(H+u,w) for u,w in special]
    pairs += [(u,2) for u in range(6,H+special[0][0],3)]
    pairs += [(u,2) for u in range(N-e+r,N,3)]
    pairs.sort(key=lambda x:x[1])
    anchors,ones,twos = frame
    require(len(pairs)==len(anchors)==3*len(twos), "anchor count")
    owner = {(j,p[:j]+p[j+1:]):p for p in anchors for j in range(3)}
    assigned,weights = {},[]
    for i,p in enumerate(twos):
        w = pairs[3*i][1]
        weights.append(w)
        for j,(b,v) in enumerate(pairs[3*i:3*i+3]):
            require(w==v, "offset multiplicity")
            assigned[owner[j,p[:j]+p[j+1:]]] = b
    return [assigned[p] for p in anchors],weights
