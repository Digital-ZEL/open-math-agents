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

from fractions import Fraction as Q

# Propagate exact fractions on a binary tree, doubling before splitting.
# Each of three sources uses its own tree. Alternatives are disjoint
# subtrees at the last two levels, plus one dangerous root.
def mass_test():
    layers=13
    choices=[{(0,1)}]+[{(i%3,2048+i),(i%3,4096+2*i),(i%3,4097+2*i)}
                        for i in range(1299)]
    assert sum(map(len,choices))==len(set.union(*choices))
    def cost(U):
        return sum(Q(1,2**(v.bit_length()-1)) for j,v in U)
    assert sum(map(cost,choices))<=3*layers
    assert cost(choices[0])>Q(1,20)
    cheap=[U for U in choices if cost(U)<=Q(1,20)]
    assert len(cheap)>=4
    def run(U,j):
        alive={1} if (j,1) not in U else set()
        for _ in range(layers-1):
            alive={w for v in alive for w in (2*v,2*v+1) if (j,w) not in U}
        return Q(len(alive),2**(layers-1))
    assert run(choices[0],0)==0
    for i in range(32):
        U=set.union(*cheap[i:i+4])
        for j in range(3):
            assert run(U,j)>=1-cost(U)>=Q(4,5)
    print('96 exact survival checks and cut-off control passed')

def trial(seed):
    rng=random.Random(seed)
    V=set(range(700))
    g={v:set() for v in V}
    def link(u,v):
        if u!=v:
            g[u].add(v)
            g[v].add(u)
    for u in V:
        link(u,(u+1)%len(V))
        for _ in range(4):
            link(u,rng.randrange(len(V)))
    def core(A,n):
        return bfs(g,[rng.choice(sorted(A))],A,size=n)
    def join(X,Y,A):
        p=bfs(g,X,A,targets=Y)
        assert not (set(p[1:-1])&(X|Y))
        return p
    S=core(V,12)
    roots=set(rng.sample(sorted(V-S),3))
    T=core(V-S-roots,32)
    ban=S|T|roots
    saved=[]
    for r in sorted(roots):
        H=V-ban
        X=core(H,16)
        p=join({r},X,H|{r})
        saved.append((H,X,p))
        ban=ban|X|set(p)
    F=set.union(*(set(p) for H,X,p in saved))
    arms=[]
    for i in (2,1,0):
        H,X,p=saved[i]
        p=p[:]
        waiting=set().union(*(x for h,x,q in saved[:i]))
        assert not (H&waiting)
        assert X&F=={p[-1]}
        F.discard(p[-1])
        while len(p)-1<50:
            Y=core(H-F-X,16)
            q=join(X,Y,H-F)
            p+=join({p[-1]},{q[0]},X)[1:]+q[1:]
            X=Y
            F.update(p[:-1])
            assert X&set(p)=={p[-1]}
        q=join(X,T,V-S-waiting-F)
        p+=join({p[-1]},{q[0]},X)[1:]+q[1:]
        assert not (waiting&set(p)) and not (set(p[:-1])&T)
        assert len(p)==len(set(p)) and all(y in g[x] for x,y in zip(p,p[1:]))
        assert all(set(p[:-1]).isdisjoint(a[:-1]) for a in arms)
        F.update(p[:-1])
        arms.append(p)
    # Reduced example starts at free ports and ends at T.
    # Forward order has no such containment guarantee.
    assert saved[1][1].issubset(saved[0][0])
mass_test()
for seed in range(100):
    trial(seed)
print('100 reverse-order trials passed with 300 paths')
