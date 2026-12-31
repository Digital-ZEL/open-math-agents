"""Small path-construction tests, with deliberately reduced parameters."""
from collections import deque
from itertools import combinations
import random

def bfs(g,starts,allowed,targets=None,size=None):
    q=deque(sorted(starts))
    parent={x:None for x in q}
    while q:
        x=q.popleft()
        if targets is not None and x in targets:
            path=[]
            while x is not None:
                path.append(x)
                x=parent[x]
            return path[::-1]
        if size and len(parent)>=size:
            return set(list(parent)[:size])
        for y in sorted(g[x]):
            if y in allowed and y not in parent:
                parent[y]=x
                q.append(y)
    raise AssertionError('test graph did not support the chosen search')

def build(seed,rooted):
    rng=random.Random(seed)
    V=set(range(500))
    g={v:set() for v in V}
    def link(u,v):
        if u!=v:
            g[u].add(v)
            g[v].add(u)
    for i in V:
        link(i,(i+1)%len(V))
        for _ in range(5):
            link(i,rng.randrange(len(V)))
    if rooted:
        for v in range(1,150):
            link(v,0)
    def core(allowed,n=14):
        return bfs(g,[rng.choice(sorted(allowed))],allowed,size=n)
    def join(X,Y,allowed):
        path=bfs(g,X,allowed,targets=Y)
        assert set(path[1:-1]).isdisjoint(X|Y)
        return path
    T={0} if rooted else core(V,22)
    S=core(V-T)
    F=set()
    arms=[]
    for i in range(3):
        X=core(V-F-S-T)
        p=join(S,X,V-F-T)
        while len(p)-1<38:
            assert X.intersection(p)=={p[-1]}
            banned=F|set(p[:-1])
            Y=core(V-banned-S-T-X)
            segment=join(X,Y,V-S-T-banned)
            p+=join({p[-1]},{segment[0]},X)[1:]+segment[1:]
            assert len(p)==len(set(p))
            X=Y
        tail=join(X,T,V-S-F-set(p[:-1]))
        p+=join({p[-1]},{tail[0]},X)[1:]+tail[1:]
        assert len(p)==len(set(p))
        assert not (set(p[1:-1])&(S|T|F))
        F.update(p[1:-1])
        arms.append(p)
    # Consistent tree paths for all three pairs on each side.
    def tree(A):
        parent={min(A):None}
        q=deque(parent)
        while q:
            u=q.popleft()
            for w in sorted(g[u]&A):
                if w not in parent:
                    parent[w]=u
                    q.append(w)
        def path(x,y):
            def ancestors(z):
                chain=[]
                while z is not None:
                    chain.append(z)
                    z=parent[z]
                return chain
            a,b=ancestors(x),ancestors(y)
            lca=next(z for z in a if z in b)
            return a[:a.index(lca)+1]+b[:b.index(lca)][::-1]
        return path
    left,right=tree(S),tree(T)
    lengths=[]
    for a,b in combinations(arms,2):
        cycle=a+right(a[-1],b[-1])[1:]+b[::-1][1:]+left(b[0],a[0])[1:]
        assert cycle[0]==cycle[-1] and len(set(cycle))==len(cycle)-1
        assert all(y in g[x] for x,y in zip(cycle,cycle[1:]))
        assert not rooted or 0 in cycle
        lengths.append(len(cycle)-1)
    assert sum(lengths)%2==0 and any(k%2==0 for k in lengths)

for rooted in (False,True):
    for seed in range(50):
        build(seed,rooted)
print('50 rooted and 50 unrooted constructions passed')

# Subdivide K4 with a universal vertex, hence K5, into paths of length 3.
g={x:set() for x in range(5)}
for x,y in combinations(range(5),2):
    i=len(g)
    g[i]={x,i+1}
    g[i+1]={i,y}
    g[x].add(i)
    g[y].add(i+1)
def lengths(path):
    for y in g[path[-1]]:
        if y==path[0] and len(path)>2:
            yield len(path)
        if y>path[0] and y not in path:
            yield from lengths(path+[y])
assert {k for x in g for k in lengths([x])}=={9,12,15}
print('Subdivision control passed')
