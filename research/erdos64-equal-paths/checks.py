"""Finite local regression checks, not a simulation of the whole theorem."""
from itertools import combinations,product
from collections import defaultdict
from random import Random

def residues():
    freq=defaultdict(int)
    for e,a,b,h,delta,p in product(range(10),range(0,10,2),range(0,10,2),
                                    range(10),range(1,5),(2,4,6,8)):
        x=2*e+a+b
        if (2*x-2*p)%10==0:
            freq[0]+=1
            continue
        for m in (1,2,4,8):
            if any((2*(h+d)+2*m*e+m*b+(m-1)*a-m*p)%10==0 for d in (0,delta)):
                freq[m]+=1
                break
        else:
            raise AssertionError('unfilled residue')
    assert freq[8] and freq[0]
    print('cases by first successful multiplier (0=rectangle)',dict(freq))
    # With no change at either end the zero offset need not work.
    assert all(m*2%10 for m in (1,2,4,8))

def components(g,S):
    S=set(S)
    while S:
        q=[S.pop()]
        for x in q:
            new=g[x]&S
            q.extend(new)
            S-=new
        yield set(q)

def boundary(g,U):
    return set().union(*(g[x] for x in U))-U

def chains(g):
    for x in sorted(g):
        if len(g[x])<3:
            continue
        for y in sorted(g[x]):
            path=[x,y]
            while len(g[path[-1]])==2:
                path.append(next(iter(g[path[-1]]-{path[-2]})))
            if path[-1]>x:
                yield path

def ear(g,x,y,w):
    p=[x]+list(range(len(g),len(g)+w-1))+[y]
    for z in p[1:-1]:
        g[z]=set()
    for u,v in zip(p,p[1:]):
        g[u].add(v)
        g[v].add(u)
    return p

def audit(H,g,rng):
    V=set(g)
    assert all(len(list(components(g,V-{x})))==1 for x in V)
    reps={}
    for p in chains(g):
        for i in range(len(p)):
            for w in (3,5):
                if i+w<len(p):
                    reps[frozenset((p[i],p[i+w]))]=p[i:i+w+1]
    missing=list(components(H,set(H)-V))
    for U in missing:
        ends=frozenset(boundary(H,U))
        assert len(ends)==2 and ends in reps
    # Test random cuts. Block endpoints of representatives crossing a separator.
    for _ in range(8):
        X=set(rng.sample(sorted(V),rng.randrange(1,len(V)//2+1)))
        Z=boundary(g,X)
        Y=V-X-Z
        W=set(Z)
        for U in missing:
            ends=boundary(H,U)
            if ends&X and ends&Y:
                W.update(ends)
        assert len(W)<=9*len(Z)
        for C in components(H,set(H)-W):
            assert not (C&X and C&Y)
    # Toy input: every original degree-two vertex has a direct hub edge.
    # Check both choices within one omitted component for newly exposed sites.
    for x in V:
        if len(g[x])!=2 or len(H[x])==2:
            continue
        def lengths(p,U):
            if len(H[p[-1]])==2:
                yield len(p)
            for y in (H[p[-1]]&U)-set(p):
                yield from lengths(p+[y],U)
        assert any(len({l%3 for l in lengths([x],U)})>=2 and
                   len({l%5 for l in lengths([x],U)})>=2
                   for U in missing if H[x]&U)

def reduce_graph(H,rng):
    g={x:set(y) for x,y in H.items()}
    removed=0
    while True:
        groups=defaultdict(list)
        for p in chains(g):
            if len(p) in (4,6):
                groups[p[0],p[-1],len(p)].append(p)
        choices=[p for group in groups.values() if len(group)>=2 for p in group]
        if not choices:
            return removed
        p=rng.choice(choices)
        for x in p[1:-1]:
            for y in g.pop(x):
                g[y].remove(x)
        audit(H,g,rng)
        removed+=1

def test():
    rng=Random(122)
    total=0
    for _ in range(100):
        H={i:set() for i in range(4)}
        for x,y in combinations(range(4),2):
            w=rng.choice((3,5))
            p=ear(H,x,y,w)
            for i in range(rng.randrange(1,4)):
                p=ear(H,x,y,w)
                if w==5 and rng.randrange(2):
                    ear(H,p[1],p[4],3)
        cnt=reduce_graph(H,rng)
        assert cnt>=6
        total+=cnt
    print('reduction steps and lifted cuts',total,8*total)
    # Without a surviving chain, deleting the only route isolates the ends.
    g={0:{1},1:{0,2},2:{1,3},3:{2}}
    assert len(list(components(g,{0,3})))==2
residues()
test()
