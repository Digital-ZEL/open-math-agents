"""Thirteen consecutive optimal starts for even cycle counts.
Use 'python3 even.py 108 8763 --cells' to export a witness.
"""
import argparse
from functools import lru_cache
from itertools import product
import json
from pathlib import Path

from audit import lower, sums
from bands import TILES, audit_tiles, grouped, latin, verify_tile
from verify import check, require

CORES = json.loads(Path(__file__).with_name("cores.json").read_text())


def labels(c, r):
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


def checked_labels(c, r):
    rows, gaps = labels(c,r)
    require(all(len(row)==6 for row in rows), "cycle length")
    require(sorted(x for row in rows for x in row)==list(range(c)), "singleton labels")
    edges = sorted(x+y for row in rows for x,y in zip(row,row[1:]+row[:1]))
    triples = [b+i for b in gaps for i in range(3)]
    require(sorted(edges+triples)==list(range(c//2+r-len(triples),3*c//2+r)), "edges and gaps")
    return rows, gaps


def parameters(n):
    require(type(n) is int and n >= 18, "use side at least 18")
    N = 3*n*n
    g, h = divmod(n,6)
    first = 6 if n%3 else 0
    last = N//2-18 if n%2==0 else first+18*(3*g*(g-1)+g-1)
    return first or 18, last


def band(n,c):
    low,high = parameters(n)
    require(type(c) is int and low<=c<=high and (c-low)%18==0, "cycle count outside the construction")
    N = 3*n*n
    return N-3*c//2, (5*N-c)//9


def allocation(q, g, w, units):
    """Distribute units among q ordinary blocks and g holed diagonals."""
    u = min(g,units//w)
    rem = units-u*w
    diag = [w]*u+[0]*(g-u)
    if rem == 3*q-1:
        require(u>0, "short of a full block")
        diag[0] -= 1
        rem += 1
    a,b = divmod(rem,3)
    require(0<=a and a+b<=q, "ordinary capacity")
    return diag, ["full"]*a+["three"]*b+["empty"]*(q-a-b)


@lru_cache(maxsize=1)
def layout(n,c):
    _,s = band(n,c)
    audit_tiles()
    g,h = divmod(n,6)
    cycles,frame = [],[[],[],[]]

    def insert(tile, groups):
        def place(p):
            return tuple(group[i] for group,i in zip(groups,p))
        rows, points = tile
        cycles.extend([place(p) for p in row] for row in rows)
        for dest,src in zip(frame,points):
            dest.extend(map(place,src))

    shared = list(range(h))
    core = n%2==1 or (h==4 and c==6)
    if h==0 and c==3*n*n//2-18:
        # An order-four subsquare with one position left in place.
        k = n//2
        square = grouped(k,[4,k-4],4)
        insert(TILES["part2"], [list(range(8))]*3)
        for i,j in product(range(k),repeat=2):
            if max(i,j)>=4 or i==j==0:
                insert(TILES["pair"], [[2*v,2*v+1] for v in (i,j,square[i][j])])
        verify_tile(n,0,[cycles,frame],[6]*(c//6))
        require(c+sum(map(len,frame))==s, "support")
        return cycles,frame
    if h==0:
        diag,stack = allocation(g*g,0,1,c//18)
    elif core:
        base = 6 if n%3 else 0
        diag,stack = allocation(g*(g-1),g-1,1,(c-base)//18)
    else:
        k = h//2
        for i,j in product(range(k),repeat=2):
            insert(TILES["pair"], [[2*v,2*v+1] for v in (i,j,(i+j)%k)])
        diag,stack = allocation(g*(g-1),g,3+h,(c-6*k*k)//18)

    for i,j in product(range(g),repeat=2):
        z = latin(g,i,j) if h else (i+j)%g
        groups = [list(range(h+6*v,h+6*v+6)) for v in (i,j,z)]
        if h and i==j:
            groups = [shared+group for group in groups]
            if core and i==0:
                tile = CORES[str(6+h)]
            else:
                k = diag.pop()
                name = "hole" if k==0 else "dense" if k==3+h else "part"
                tile = TILES[name+str(h)]
        else:
            tile = TILES[stack.pop()]
        insert(tile,groups)
    require(not stack and not diag and len(cycles)*6==c, "allocation")
    require(c+sum(map(len,frame))==s, "support")
    verify_tile(n,0,[cycles,frame],[6]*(c//6))
    return cycles,frame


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


def build(n,a):
    low,high = parameters(n)
    require(type(a) is int, "integer start required")
    N = 3*n*n
    t = max(a,1-N-a)
    j,e = divmod(N-3*low//2-t,27)
    c = low+18*j
    end,s = band(n,c)
    require(0<=e<=12 and t==end-e, "outside the thirteen-start bands")
    cycles,frame = layout(n,c)
    anchors,ones,twos = frame
    k,r = divmod(e,3)
    if c==6:
        rows = [[0,2,1,5,3,4]]
        bases,weights = small_frame(N,e,frame)
    else:
        rows,gaps = checked_labels(c,r)
        bases = list(range(c,N-c-3*k-3*len(gaps),3))
        bases.extend(t+b for b in gaps)
        bases.extend(range(N-3*k,N,3))
        weights = [2]*len(twos)
    require(len(bases)==len(anchors), "triple count")
    cells = [(p,t+x) for row,values in zip(cycles,rows) for p,x in zip(row,values)]
    cells.extend((p,t+b) for p,b in zip(anchors,bases))
    cells.extend((p,1) for p in ones)
    cells.extend(zip(twos,weights))
    out = [[list(p),x if t==a else -x] for p,x in sorted(cells)]
    require(check(n,a,out)==s==lower(N,t), "sums or lower bound")
    return dict(side=n,start=a,minimum=s,shift=e,cycles=c//6,reflected=t!=a),out


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("side",type=int)
    p.add_argument("start",type=int)
    p.add_argument("--cells",action="store_true")
    args = p.parse_args()
    info,cells = build(args.side,args.start)
    print(json.dumps(cells if args.cells else info,separators=(",",":")))
