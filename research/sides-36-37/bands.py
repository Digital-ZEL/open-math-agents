"""Fourteen consecutive optimal starts from one nine-cycle and m six-cycles.

Run without arguments to check the tile library, formulas, and example bands.
Use 'python3 bands.py 96 7277 --cells' for an individual witness.
"""
import argparse
from collections import defaultdict
from functools import lru_cache
from itertools import product
import json
from pathlib import Path
from audit import lower, sums
from verify import check, require

TILES = json.loads(Path(__file__).with_name("tiles.json").read_text())


def labels(m, gap):
    if gap:
        yield [4*m+3,4*m+6,4*m+4,m,2*m+2,2*m+1,5*m+7,4*m+5,5*m+8]
        for i in range(m):
            yield [i,5*m+9+i,4*m+1-2*i,4*m+7+i,m+1+i,4*m+2-2*i]
    else:
        yield [2*m+5,2*m+1,5*m+6,2*m+2,5*m+7,2*m+3,6*m+8,2*m+4,m]
        for i in range(m):
            yield [i,5*m+8+i,4*m+4-2*i,4*m+6+i,m+1+i,4*m+5-2*i]


def verify_labels(m, gap):
    c = 6*m+9
    rows = list(labels(m, gap))
    require([len(row) for row in rows] == [9]+[6]*m, "cycle lengths")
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


@lru_cache(None)
def audit_tiles():
    for key, lengths in [("empty",[]),("nine",[9]),("three",[6]*3),("full",[6]*9)]:
        verify_tile(6,0,TILES[key],lengths)
    for h in range(1,6):
        verify_tile(6+h,0,TILES[f"core{h}"],[9] if h==3 else [9,6])
        verify_tile(6+h,h,TILES[f"hole{h}"],[])
    verify_tile(2,0,TILES["pair"],[6])
    for h in (1,3,5):
        verify_tile(6+h,h,TILES[f"part{h}"],[6]*3)
    for h in (2,4):
        verify_tile(6+h,h,TILES[f"part{h}"],[6]*(6+3*h))
        verify_tile(6+h,h,TILES[f"dense{h}"],[6]*(9+3*h))


    for k in (9,12,15,21):
        check_square(k,TILES[f"latin{k}"])


def check_square(k,L):
    require(len(L)==k and all(len(row)==k and all(type(v) is int for v in row)
                              for row in L), "Latin dimensions")
    for S in (list(range(k)),[0,1,2,3],[0,4,5]):
        for i in S:
            require(sorted(L[i][j] for j in S)==S and sorted(L[j][i] for j in S)==S,
                    "Latin square or subsquare")


def square(k):
    """Pair indices. The two subsquares intersect only at (0,0)."""
    if k in (9,12,15,21):
        return TILES[f"latin{k}"]
    m = 9 if k%2==0 else 12
    d = k-m
    require(d>=m and d%2==1, "Latin extension size")
    seed = TILES[f"latin{m}"]

    def entry(i,j):
        u,v = i-m,j-m
        if i<m and j<m:
            return seed[i][j]
        if i<m:
            return m+(2*v-i)%d
        if j<m:
            return m+(2*u+j)%d
        r = (v-u)%d
        return r if r<m else m+(u+v)%d

    return [[entry(i,j) for j in range(k)] for i in range(k)]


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


def parameters(n):
    require(type(n) is int and n>=18, "use a side of at least 18")
    g,h = divmod(n,6)
    boxes = g*g-(g if h else 1)
    extra = (g-1)*(3+h if h%2==0 else 1) if h else 0
    return 3*boxes+extra, 9+6*int(n%3!=0)


def band(n,j):
    J,c0 = parameters(n)
    require(type(j) is int and 0<=j<=J, "outside this family")
    c = c0+18*j
    N = 3*n*n
    t0 = N-3*c//2
    s = (5*N-c)//9
    require(c==5*N-9*s and 2*t0+3*c==2*N+1 and N-2*c>=15, "band identity")
    return t0, s, c


def blocks(g,h,j):
    """Yield a tile name and its three coordinate lists."""
    if h==0 and j==3*(g*g-1)-1:
        k = 3*g
        L = square(k)
        A,B = [0,1,2,3],[0,4,5]
        def pairs(S):
            return [2*i+v for i in S for v in (0,1)]
        yield "nine", [pairs(B)]*3
        yield "part2", [pairs(A)]*3
        for i,l in product(range(k),repeat=2):
            if (i in A and l in A) or (i in B and l in B):
                continue
            yield "pair", [pairs([v]) for v in (i,l,L[i][l])]
        return

    Q = g*g-(g if h else 1)
    w = 1 if h%2 else 3+h
    u = min(g-1,j//w) if h else 0
    rem = j-u*w
    full = f"part{h}" if h%2 else f"dense{h}"
    holes = [full]*u + [f"hole{h}"]*(g-1-u)
    if rem==3*Q-1:
        require(h and u==g-1, "unavailable replacement")
        holes[0] = f"hole{h}" if h%2 else f"part{h}"
        rem += 1
    q,r = divmod(rem,3)
    require(0<=rem<=3*Q and q+r<=Q, "ordinary tile count")
    stack = ["full"]*q+["three"]*r+["empty"]*(Q-q-r)
    if not h:
        stack.append("nine")
    for i,k in product(range(g),repeat=2):
        z = latin(g,i,k) if h else (i+k)%g
        diagonal = h>0 and i==k
        if diagonal:
            name = f"core{h}" if i==0 else holes[i-1]
        else:
            name = stack.pop()
        groups = [(list(range(h)) if diagonal else []) +
                  list(range(h+6*v,h+6*v+6)) for v in (i,k,z)]
        yield name,groups
    require(not stack, "unused tiles")


@lru_cache(maxsize=1)
def layout(n,j):
    audit_tiles()
    g,h = divmod(n,6)
    t0,s,c = band(n,j)
    points = [[],[],[]]
    cycles = []
    for name,groups in blocks(g,h,j):
        def place(p):
            return tuple(group[x] for group,x in zip(groups,p))

        rows,frame = TILES[name]
        cycles.extend([place(p) for p in row] for row in rows)
        for group,src in zip(points,frame):
            group.extend(map(place,src))
    cycles.sort(key=len,reverse=True)
    m = (c-9)//6
    require(list(map(len,cycles))==[9]+[6]*m, "tile allocation")
    require(c+sum(map(len,points))==s, "support size")
    return cycles,points,verify_labels(m,False),verify_labels(m,True)


def build(n,a):
    _,c0 = parameters(n)
    require(type(a) is int, "integer start required")
    N = 3*n*n
    t = max(a,1-N-a)
    j,e = divmod(N-3*c0//2-t,27)
    t0,s,c = band(n,j)
    require(0<=e<=13 and t0-t==e, "start outside the bands")
    cycles,(anchors,ones,twos),ordinary,modified = layout(n,j)
    k,r = divmod(e,3)
    b = t+N-c-3*k
    bases = list(range(t+c,b-(3 if r else 0),3))
    if r:
        bases.append(b+r*(c//3)-3)
    bases.extend(range(t+N-3*k,t+N,3))
    require(len(bases)==len(anchors), "gap triples")
    cells = []
    for row,values in zip(cycles,modified if r else ordinary):
        cells.extend((p,t+(c-1-x if r==2 else x)) for p,x in zip(row,values))
    cells.extend(zip(anchors,bases))
    cells.extend((p,i) for i,group in enumerate((ones,twos),1) for p in group)
    out = [[list(p),v if a==t else -v] for p,v in sorted(cells)]
    require(check(n,a,out)==s==lower(N,t), "dense sums or lower bound")
    return dict(side=n,start=a,minimum=s,index=j,shift=e,cycles=len(cycles),reflected=t!=a),out


def audit():
    audit_tiles()
    for m in [*range(301),501,1000,10001]:
        for gap in (False,True):
            verify_labels(m,gap)
    for k in range(9,304,3):
        check_square(k,square(k))
    print("Checked 22 tiles, 99 Latin squares and both labelings at 304 cycle counts.",flush=True)
    cases = [(n,j) for n in range(18,30) for j in (0,1,2,parameters(n)[0]-1,parameters(n)[0])]
    cases += [(38,parameters(38)[0]),(40,parameters(40)[0]),(96,754),(96,763),(102,862),(108,969),(111,918)]
    cases += [(n,parameters(n)[0]-1) for n in (30,36,42,48,54,108)]
    count = total = 0
    for n,j in cases:
        N = 3*n*n
        t0,s,c = band(n,j)
        for e in range(14):
            t = t0-e
            for a in (t,1-N-t):
                info,cells = build(n,a)
                row = [((x*n+y)*n+z,v) for (x,y,z),v in cells]
                require(sums(n,row)==list(range(a,a+N)) and len(row)==s, "sparse sums")
                count += 1
                total += N
        if n>=96:
            print(n,j,t0-13,t0,s,flush=True)
    print(f"Checked {len(cases)} bands, {count} signed arrays and {total} sums per method.")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("side",type=int,nargs="?")
    parser.add_argument("start",type=int,nargs="?")
    parser.add_argument("--cells",action="store_true")
    args = parser.parse_args()
    if args.start is not None:
        report, cells = build(args.side,args.start)
        print(json.dumps(cells if args.cells else report,separators=(",",":")))
    elif args.side is not None or args.cells:
        parser.error("provide a side and a start")
    else:
        audit()
