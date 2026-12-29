"""Exact fourteen-start intervals in signed cubes of every odd side from 47.

Run without arguments to verify the local geometry. For a sparse witness use
python3 odd_bands.py 51 1972 --cells. All coordinates are zero based.
"""
import argparse
from collections import defaultdict
from functools import lru_cache
from itertools import product
import json
from pathlib import Path

TILES = json.loads(Path(__file__).with_name("blocks.json").read_text())
HEX = ((1,0,0),(1,1,0),(0,1,0),(0,1,1),(0,0,1),(1,0,1))


def require(test, message):
    if not test:
        raise ValueError(message)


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


@lru_cache(None)
def centers(k):
    return sorted(int(name.split("-")[1]) for name in TILES if name.startswith(str(k)+"-"))


def parameters(n):
    require(type(n) is int and n >= 47 and n%2, "odd side at least 47 required")
    r = max(3, (n-13)//12)
    return r, n-12*r


def choose(n, j):
    """Find p,u,v with j=p+6u+14v and u+v at most r."""
    r,k = parameters(n)
    for p in centers(k):
        if j < p or (j-p)%2:
            continue
        # For fixed j,p the largest feasible v minimizes u+v.
        b = (j-p)//2
        last = b//7
        v = last-(last-b)%3
        u = (b-7*v)//3
        if v >= 0 and u+v <= r:
            return p,u,v
    return None


def formula(n,a):
    r,k = parameters(n)
    require(type(a) is int, "integer first sum required")
    N = 3*n*n
    t = max(a,1-N-a)
    j,rem = divmod(t-(N+85)//4,27)
    plan = choose(n,j)
    require(rem < 14 and plan is not None, "outside the proved family")
    p,u,v = plan
    support = (N+5)//2+2*j
    c = 5*N-9*support
    require(c>=9 and c%6==3 and 2*t+3*c+2*(13-rem)==2*N+1, "band identity")
    return dict(side=n, start=a, minimum=support, reflected=t!=a, j=j, shift=13-rem,
                center=k, p=p, u=u, v=v, full=r-u-v, vertices=c)


@lru_cache(None)
def verify_tiles():
    require(len(TILES)==52, "wrong tile set")
    for k in range(11,24,2):
        require(0 in centers(k), "missing leading interval")
        for p in centers(k):
            rows, frame = TILES[f"{k}-{p}"]
            c = (3*k*k-45)//2-18*p
            length = len(rows[0])
            require(9 <= length <= c and length%6==3, "center cycle")
            require(len(frame[0])==15+12*p, "center anchor count")
            verify_tile(k,0,(rows,frame),[length]+[6]*((c-length)//6))
    for d in (0,6,14):
        tile = TILES[f"cluster-{d}"]
        verify_tile(13,1,tile,[6]*(42-3*d))
        require(len(tile[1][0])==12*d, "cluster anchor count")
    verify_tile(2,0,([HEX],[[],[],[]]),[6])
    return len(TILES)


@lru_cache(maxsize=2)
def layout(n,j):
    verify_tiles()
    r,k = parameters(n)
    p,u,v = choose(n,j)
    rows, frame = [], [[],[],[]]

    def put(tile, symbols):
        rings, groups = tile
        def place(pt):
            return tuple(symbols[i] for i in pt)
        rows.extend([place(pt) for pt in ring] for ring in rings)
        for dst,src in zip(frame,groups,strict=True):
            dst.extend(map(place,src))

    put(TILES[f"{k}-{p}"],list(range(12*r,n)))
    for i in range(r):
        d = 6 if i<u else 14 if i<u+v else 0
        put(TILES[f"cluster-{d}"],[n-1]+[2*(i+r*(x//2))+x%2 for x in range(12)])
    for triple in cross(r,k//2):
        rows.append([tuple(2*i+x for i,x in zip(triple,bits)) for bits in HEX])
    c = (3*n*n-45)//2-18*j
    m,join = (c-9)//6,(len(rows[0])-9)//6
    require(sum(map(len,rows))==c and len(frame[0])==15+12*j, "wrong layout size")
    return rows,frame,verify_labels(m,False,join),verify_labels(m,True,join)


def construct(n,a):
    info = formula(n,a)
    N = 3*n*n
    t = max(a,1-N-a)
    c = info["vertices"]
    rows,(anchors,ones,twos),ordinary,modified = layout(n,info["j"])
    q,r = divmod(info["shift"],3)
    b = t+N-c-3*q
    bases = list(range(t+c, b-(3 if r else 0), 3))
    if r:
        bases.append(b+r*(c//3)-3)
    bases.extend(range(t+N-3*q,t+N,3))
    require(len(bases)==len(anchors), "wrong number of triples")
    cells = []
    for row,values in zip(rows,modified if r else ordinary,strict=True):
        cells.extend((p,t+(c-1-x if r==2 else x)) for p,x in zip(row,values,strict=True))
    cells.extend(zip(anchors,bases,strict=True))
    cells.extend((p,i) for i,group in enumerate((ones,twos),1) for p in group)
    return [[list(pt),w if a==t else -w] for pt,w in cells]


def check(n,a,cells):
    seen = set()
    totals = [0]*(3*n*n)
    for p,w in cells:
        require(len(p)==3 and all(type(i) is int and 0<=i<n for i in p), "bad coordinate")
        require(type(w) is int and w and tuple(p) not in seen, "zero or repeated position")
        seen.add(tuple(p))
        x,y,z = p
        totals[n*y+z] += w
        totals[n*n+n*x+z] += w
        totals[2*n*n+n*x+y] += w
    require(sorted(totals)==list(range(a,a+3*n*n)), "wrong line sums")
    require(len(seen)==formula(n,a)["minimum"], "wrong support")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n",type=int,nargs="?")
    parser.add_argument("a",type=int,nargs="?")
    opt = parser.add_mutually_exclusive_group()
    opt.add_argument("--formula",action="store_true")
    opt.add_argument("--cells",action="store_true")
    opt.add_argument("--check",type=Path)
    args = parser.parse_args()
    if args.n is None and not (args.cells or args.formula or args.check):
        print("Checked",verify_tiles(),"center and cluster tiles and the two-symbol block.")
    elif args.a is None:
        parser.error("supply a side and a first sum")
    else:
        n,a = args.n,args.a
        report = formula(n,a)
        if not args.formula:
            result = json.loads(args.check.read_text()) if args.check else construct(n,a)
            check(n,a,result)
        print(json.dumps(result if args.cells else report,separators=(",",":")))
