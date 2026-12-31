"""Checks for the new local selection argument and mixed gains only."""
from itertools import combinations
from math import gcd
from collections import deque

def components(g,S):
    S=set(S)
    while S:
        q=[S.pop()]
        for x in q:
            add=g[x]&S
            S-=add
            q.extend(add)
        yield set(q)

def connected(g,T):
    return len(list(components(g,set(g)-T)))==1

def graph_test():
    # Enumerate simple six-vertex kernels. Subdivide a chosen edge,
    # and replace an independent outside vertex (root) by a large clique.
    # For cycles avoiding the root, representing the giant by the component
    # of the root gives the same closure as the clique expansion.
    edges=list(combinations(range(6),2))
    V=set(range(6))
    graphs=cases=dirty=0
    for mask in range(1<<len(edges)):
        g={x:set() for x in V}
        for i,(x,y) in enumerate(edges):
            if mask>>i&1:g[x].add(y);g[y].add(x)
        if min(map(len,g.values()))<3: continue
        if not all(connected(g,set(T)) for T in edges):continue
        graphs+=1
        # Fixed edge by symmetry, and root 5. All alternatives 0,...,1
        # form cycles after appending the selected thread from 1 to 0.
        if 1 not in g[0]:continue
        def paths(p):
            if p[-1]==1:
                if len(p)>=3:yield p
                return
            for x in g[p[-1]]-{5}-set(p):
                yield from paths(p+[x])
        data=[]
        for p in paths([0]):
            giant=next(U for U in components(g,V-set(p)) if 5 in U)
            live={x for x in p if g[x]&giant}
            data.append((len(V-giant),live,p))
        assert data
        low=min(d[0] for d in data)
        for s,live,p in data:
            if not {0,1}<=live:dirty+=1
            if s!=low:continue
            assert {0,1}<=live and len(live)>=3
            cases+=1
    print('kernels, minimum cases, nonminimum failures',graphs,cases,dirty)
    assert dirty
    # Attachment at both ends of the selected edge can destroy a third exit.
    g={0:{1,2,3},1:{0,2,3},2:{0,1},3:{0,1}}
    assert not connected(g,{0,1})
    assert {x for x in (0,1,2) if 3 in g[x]}=={0,1}

def cover(W):
    a=min(W)
    q=deque([0])
    sums={0:0}
    while q:
        r=q.popleft()
        for w in W:
            t=(r+w)%a
            if t not in sums:
                sums[t]=sums[r]+w
                q.append(t)
    assert len(sums)==a and max(sums.values())<max(W)**2
    return sums

def coin_test():
    cases=0
    for mask in range(1,1<<12):
        W=[j+1 for j in range(12) if mask>>j&1]
        if gcd(*W)!=1:continue
        s=cover(W)
        # Independent integer reachability DP over the checked interval.
        limit=max(W)**2
        reach=[True]
        for i in range(1,2*limit+1):
            reach.append(any(w<=i and reach[i-w] for w in W))
        assert all(reach[limit:])
        cases+=1
    assert gcd(6,10,15)==1 and max(cover([6,10,15]).values())<225
    assert gcd(24,36)>1 and 577%gcd(24,36)!=0
    for i in range(576,100001):
        y=i%24
        x=i//24-y
        assert x>=0 and 48*x+50*y==2*i
    print('coprime sets, 24/25 example trials',cases,100001-576)
graph_test()
coin_test()
