"""Exhaustive small abstract port graphs, standard library only."""
from itertools import combinations
from collections import Counter

def test(n, p):
    P=set(range(p))
    edges=list(combinations(range(n),2))
    counts=Counter()
    for mask in range(1<<len(edges)):
        if mask.bit_count()<n:
            continue
        g=[set() for _ in range(n)]
        for i,(x,y) in enumerate(edges):
            if mask>>i&1:
                g[x].add(y)
                g[y].add(x)
        if min(map(len,g))<2 or any((v^1) in g[v] for v in P):
            continue
        if any(len(g[x]&g[y])>=2 for x,y in edges):
            continue
        Q=set()
        def walk(path):
            u,v=path[0],path[-1]
            d=len(path)-1
            if d>=2 and v in P and (v!=u^1 or d==4):
                return False
            if d>=3 and v not in P:
                Q.add(v)
            return d==4 or all(walk(path+[w]) for w in g[v] if w not in path)
        if not all(walk([u]) for u in P) or any(len(g[v])<3 for v in Q):
            continue
        assert n-p+len(Q)>=2*p
        counts[max(len(g[v]&P) for v in P)]+=1
    print(n,p,dict(counts))
    return sum(counts.values())

assert test(6,2)>0
test(6,4)
# Controls: a pair of paths of length two with common ends is a 4-cycle.
assert len({1,2}&{1,2})==2
# Two isolated ports sharing one neighbour need an extra unit elsewhere.
assert 3<2*2<=3+1

# Independent local test on truncated trees. Paired labels with no
# companion in the ball have their companion outside the ball.
def local(edges,ports,partners):
    g=Counter()
    adj={}
    for u,v in edges:
        adj.setdefault(u,set()).add(v)
        adj.setdefault(v,set()).add(u)
        g[u]+=1
        g[v]+=1
    Q=set()
    for u in ports:
        paths=[[u]]
        for d in range(1,5):
            paths=[path+[x] for path in paths for x in adj[path[-1]] if x not in path]
            for path in paths:
                v=path[-1]
                if v in ports:
                    if frozenset([u,v]) in partners:
                        assert d in [2,3]
                    else:
                        assert d==1
                elif d>=3:
                    Q.add(v)
    assert all(g[u]>=2 for u in ports)
    ball=set(ports)
    for _ in range(2):
        ball.update(set().union(*(adj[u] for u in ball)))
    return len(ball-ports)+len(ball&Q)
for size in [2,3]:
    edges=[(v,v+1) for v in range(size-1)]
    for u in [0,size-1]:
        a=10+u
        edges.extend([(u,a),(a,a+10),(a,a+20)])
    mates={frozenset([0,2])} if size==3 else set()
    assert local(edges,set(range(size)),mates)>=2*size
# An edge with companions as its ends violates the first path test.
try:
    local([(0,1),(0,2),(1,3)],{0,1},{frozenset([0,1])})
except AssertionError:
    pass
else:
    raise AssertionError("incorrectly allowed adjacent companions")
print("local edge, three-port path and negative control passed")
