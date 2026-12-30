"""Grid regression checks. No external packages required."""
from itertools import product
from random import Random
rng=Random(64)
def edge(a,b):
    return tuple(sorted((a,b)))

def board(h,w):
    for i,j in product(range(h),range(w)):
        yield (i,j,0) # joint
        if j+1<w:yield (i,j,1) # east
        if i+1<h:yield (i,j,2) # south

def snake(h,w):
    c=[(0,0),(0,1),(1,1),(1,0)]
    yield c
    for i in range(0,h,2):
        if i:
            a,b=(i-1,0),(i-1,1)
            k=c.index(a)
            if c[(k+1)%len(c)]!=b:
                c=c[::-1]
                k=c.index(a)
            assert c[(k+1)%len(c)]==b
            c=c[:k+1]+[(i,0),(i+1,0),(i+1,1),(i,1)]+c[k+1:]
            yield c
        for j in range(2,w):
            a,b=(i,j-1),(i+1,j-1)
            k=c.index(a)
            if c[(k+1)%len(c)]!=b:
                c=c[::-1]
                k=c.index(a)
            assert c[(k+1)%len(c)]==b
            c=c[:k+1]+[(i,j),(i+1,j)]+c[k+1:]
            yield c

def moves(h,w,mode):
    for c in snake(*((w,h) if mode>=2 else (h,w))):
        if mode>=2:c=[(j,i) for i,j in c]
        if mode==1:c=[(i,w-1-j) for i,j in c]
        if mode==3:c=[(h-1-i,j) for i,j in c]
        yield c

def links(c):
    return {edge(x,y) for x,y in zip(c,c[1:]+c[:1])}

def physical(c):
    # A north or west incidence meets port 0. East and south meet port 1.
    assert len(c)==len(set(c))
    parts=[]
    for a,x,b in zip(c[-1:]+c[:-1],c,c[1:]+c[:1]):
        i,j=x
        assert abs(i-b[0])+abs(j-b[1])==1
        if (a<x)!=(b<x):parts.append(((i,j,0),x<b))
        parts.append(((*min(x,b),1 if i==b[0] else 2),x<b))
    assert len(set(p for p,_ in parts))==len(parts)
    return parts

def bounds(parts,labels):
    orient=[]
    for p,forward in parts:
        v=labels[p]
        orient.extend(v if forward else [1-x for x in v[::-1]])
    r=len(orient)
    sinks=sum(orient[i-1]>orient[i] for i in range(r))
    return 2*r-sinks,3*r-2*sinks

def restrict(labels,rows,cols):
    out={}
    for i,x in enumerate(rows):
        for j,y in enumerate(cols):
            out[i,j,0]=labels[x,y,0]
            if j+1<len(cols):
                a=labels[x,y,1].copy()
                for z in range(y+1,cols[j+1]):
                    a+=labels[x,z,0]+labels[x,z,1]
                out[i,j,1]=a
            if i+1<len(rows):
                a=labels[x,y,2].copy()
                for z in range(x+1,rows[i+1]):
                    a+=labels[z,y,0]+labels[z,y,2]
                out[i,j,2]=a
    return out

def phi(labels):
    return sum((1+(part[2]==0))*len(v) for part,v in labels.items())

def witness(labels,h,w):
    m=max(map(len,labels.values()))
    f=phi(labels)
    covered=set()
    seen=0
    for mode in range(4):
        old=None
        for c in moves(h,w,mode):
            parts=physical(c)
            l,u=bounds(parts,labels)
            assert 4*l<=3*u
            if old is None:assert l<=16*m
            else:
                assert len(old-links(c))==1 and len(links(c)-old) in (3,5)
                assert l<=prev+24*m
            prev=l
            old=links(c)
            seen+=1
        covered.update(a for a,_ in parts)
    corners={(i,j,0) for i in (0,h-1) for j in (0,w-1)}
    assert set(labels)-covered<=corners
    for i,j,d in labels:
        rows=list(range(h)); cols=list(range(w))
        v,idx=(cols,j) if d==2 else (rows,i)
        if len(v)<4:continue
        v.remove(idx)
        v.remove(rng.choice(v))
        smaller=restrict(labels,rows,cols)
        assert phi(smaller)+len(labels[i,j,d])<=f
    return seen

def realise(h,w):
    # Model the split grid in an ordinary grid with 5-by-5 blocks.
    paths=[]
    for i,j in product(range(h),range(w)):
        x,y=5*i,5*j
        def route(*p):
            paths.append([(x+a,y+b) for a,b in p])
        route((2,2),(2,3),(3,3),(3,4),(4,4))
        if i+1<h:route((4,4),(5,4),(5,3),(6,3),(6,2),(7,2))
        if j+1<w:route((4,4),(4,5),(3,5),(3,6),(2,6),(2,7))
    interior=[x for p in paths for x in p[1:-1]]
    assert len(interior)==len(set(interior))
    assert not set(interior)&{x for p in paths for x in (p[0],p[-1])}
    for p in paths:
        assert all(abs(x-z)+abs(y-t)==1 for (x,y),(z,t) in zip(p,p[1:]))

cases=0
for h,w in product(range(4,15,2),repeat=2):
    realise(h,w)
    for run in range(3):
        labels={p:[rng.randrange(2) for _ in range(1 if run==0 else rng.randint(1,25))] for p in board(h,w)}
        cases+=witness(labels,h,w)
# Negative control. Deleting only the row containing a vertical link can
# preserve that link in a longer vertical segment.
g={p:[0] for p in board(4,4)}
g[1,0,2]=[0]*100
assert phi(g)-phi(restrict(g,[0,3],range(4)))<100
assert phi(g)-phi(restrict(g,range(4),[2,3]))>=100
print(cases,"split-grid cycles checked, including asymmetric grids. Direction control passed.")
