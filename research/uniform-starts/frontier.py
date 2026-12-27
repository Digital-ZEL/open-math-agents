"""Construct the interval band immediately before the eventual maximum at every n >= 5."""
from itertools import product
from functools import lru_cache
from pathlib import Path
from sharp.low import low
import json
ROOT=Path(__file__).resolve().parent

def read(name):
    return json.loads((ROOT/name).read_text())

def lines(p):
    return tuple((d,)+p[:d]+p[d+1:] for d in range(3))

def shift(sets,*maps):
    return [[tuple(m[x] for m,x in zip(maps,p)) for p in group] for group in sets]

def merge(dest,src):
    for target,arr in zip(dest,src):target.extend(arr)

@lru_cache(maxsize=None)
def tile(n,h):
    """Three sets of cells, respectively anchors, ones, and twos. Holes first."""
    if h==0:
        assert n%3==0
        groups=[[],[],[]]
        for x,y in product(range(n),repeat=2):
            groups[0].append((x,y,(x+y)%n))
            r=(y-x)%3
            if r:groups[r].append((x,y,(x+y-1)%n))
        return groups
    if n>=10:
        return read(f'sharp/hole{n}_{h}.json')
    num='7b' if (n,h)==(7,2) else str(n)
    L,A,B=read('frame/'+num+'.json')
    anchors=[[x,y,L[x][y]] for x,y in product(range(n),repeat=2) if min(x,y)<n-h]
    order=list(range(h,n))+list(range(h))
    return shift([anchors,A,B],order,order,order)

def subsquare(m,i,j):
    """First two rows and columns form a subsquare. At odd orders all other diagonal cells are fixed."""
    if m%2==0:return 2*((i//2+j//2)%(m//2))+(i+j)%2
    k=m-2
    if max(i,j)<2:return (i+j)%2
    if i<2:return 2+(j-2-(i+1)*((k+1)//2))%k
    if j<2:return 2+(i-2+(j+1)*((k+1)//2))%k
    d=(j-i)%k
    if d in (1,2):return d-1
    return 2+((i+j-4)*((k+1)//2))%k

def high(n,latin):
    """Construct a frame whose uncovered lines are exactly the order-two corner."""
    if n in (5,7,8,10,13):return shift(tile(n,2),*[range(n)]*3)
    dest=[[],[],[]]
    if n%3==2:
        d,h=3,2
    elif n==16:
        d,h=3,1
    else:
        d,h=6,n%6
    m=(n-h)//d
    assert h in (1,2,4) and m>=3
    # Put shared coordinates last. Every global permutation preserves the line incidences.
    groups=[list(range(d*i,d*i+d)) for i in range(m)]
    shared=list(range(d*m,n))
    if n==16:
        g=groups[0]+groups[1]+shared
        merge(dest,shift(tile(7,2),g,g,g))
    for i,j in product(range(m),repeat=2):
        if n==16 and i<2 and j<2:continue
        k=subsquare(m,i,j) if n==16 else latin(m,i,j)
        if i!=j:
            merge(dest,shift(tile(d,0),groups[i],groups[j],groups[k]))
        elif i==0 and h!=2:
            g=groups[0]+shared
            merge(dest,shift(tile(d+h,2),g,g,g))
        else:
            assert i==k
            g=shared+groups[i]
            merge(dest,shift(tile(d+h,h),g,g,g))
    if h==2:
        perm=list(range(2,n))+[0,1]
        return shift(dest,perm,perm,perm)
    return dest

def visible(sets,n,omitted):
    """Verify the three incidence conditions of a partial Latin square with two colors."""
    P,A,B=sets
    who={line:tuple(p) for p in P for line in lines(tuple(p))}
    if len(who)!=3*len(P) or set(who)!=set(product(range(3),range(n),range(n)))-omitted:
        raise ValueError('Invalid anchor partition')
    labels=set()
    for batch in [A,B]:
        uses=[e for p in batch for e in lines(tuple(p))]
        if labels.intersection(uses) or any(e not in who for e in uses):raise ValueError('Offset collision')
        hits=[who[e] for e in uses]
        if len(hits)!=len(P) or set(hits)!=set(map(tuple,P)):raise ValueError('A color misses an anchor')
        labels.update(uses)
    return who

def multiple(n,small):
    """The complement of a 9-cycle in a core of order 6 or 9."""
    m=n//3
    b=9 if m==3 else 6
    pieces=read(f'sharp/sharp{b}.json')
    if m>=4:
        groups=[list(range(3*i,3*i+3)) for i in range(m)]
        for i,j in product(range(m),repeat=2):
            if i<2 and j<2:continue
            merge(pieces,shift(tile(3,0),groups[i],groups[j],groups[subsquare(m,i,j)]))
    return pieces

def verify_offsets(c,d):
    """Each row is a partition after removing the single and double cycle sums."""
    size,edges=(75,[2,3,4,6,7,8]) if c==6 else (108,range(4,13))
    rows=read('sharp/offsets.json')[str(c)][str(d)]
    required=set(range(c,size))-{size-d+x for x in edges}
    sums=[b+e for b,w in rows for e in (0,1,w)]
    if len(sums)!=len(required) or set(sums)!=required:
        raise ValueError('Incomplete partition')
    if any(w<2 for b,w in rows) or any(sum(v==w for b,v in rows)%3 for _,w in rows):
        raise ValueError('Invalid color multiplicities')
    return size,rows

def before(n,latin,d=None):
    """Use a cycle of six or nine cells and group the remaining sums into triples."""
    if n<5:raise ValueError('Requires n >= 5')
    c=6 if n%3 else 9
    if d is None:d=9 if c==6 else 13
    if c==6:
        cycle=[(0,0,1),(0,1,1),(0,1,0),(1,1,0),(1,0,0),(1,0,1)]
        small=dict(zip(cycle,[0,2,1,5,3,4]))
        pieces=high(n,latin)
    else:
        small=low()
        pieces=multiple(n,small)
    P,A,B=pieces
    who=visible(pieces,n,set(e for p in small for e in lines(p)))
    N=3*n*n
    a=N-d
    cells={p:a+v for p,v in small.items()}
    base,rows=verify_offsets(c,d)
    shift=N-base
    assert shift>=0 and shift%9==0
    rows=[(v,2) for v in range(c,c+shift,3)]+[(v+shift,x) for v,x in rows]
    rows.sort(key=lambda r:r[1])
    if len(rows)!=len(P) or len(rows)!=3*len(B):raise ValueError('Wrong row count')
    for p in A:cells[tuple(p)]=1
    for i,p in enumerate(B):
        group=rows[3*i:3*i+3]
        w=group[0][1]
        cells[tuple(p)]=w
        for line,(v,x) in zip(lines(tuple(p)),group):
            if w!=x:raise ValueError('Unequal labels on one offset')
            cells[who[line]]=a+v
    return cells
