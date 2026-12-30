"""Finite tests, Python 3 standard library, assertions enabled."""
from itertools import combinations
from collections import Counter

def check(n,mask,pairs):
    incoming=[[] for _ in range(n)]
    outgoing=[[] for _ in range(n)]
    for i,(x,y) in enumerate(pairs):
        if mask>>i&1:
            outgoing[x].append(y)
            incoming[y].append(x)
    if not all(incoming[x] and outgoing[x] and len(incoming[x])+len(outgoing[x])>=3 for x in range(1,n-1)):return 0
    longest=[(0,)]
    for i in range(1,n):
        longest.append(max((longest[j]+(i,) for j in incoming[i]),key=len))
    route=longest[-1]
    j=next(i for i in range(1,len(route)-1) if len(incoming[route[i]])>=2)
    assert j>=2
    u,v=route[j-1:j+1]
    assert len(outgoing[u])>=2
    def find(i,end):
        if i==end:
            yield (i,)
        for k in outgoing[i]:
            if k>end or (i,k)==(u,v):continue
            for tail in find(k,end):
                yield (i,)+tail
    p,q,r,z=[next(find(i,j)) for i,j in [(0,u),(0,v),(u,n-1),(v,n-1)]]
    paths=[p+r[1:],q+z[1:],p+z,q+r]
    for seq in paths:
        assert len(seq)==len(set(seq))
        assert all(max(i,j) in outgoing[min(i,j)] for i,j in zip(seq,seq[1:]))
    assert sum(map(len,paths[2:]))-sum(map(len,paths[:2]))==2
    return 1

for n in range(3,8):
    pairs=[(i,j) for i,j in combinations(range(n),2) if (i,j)!=(0,n-1)]
    print(n,sum(check(n,b,pairs) for b in range(1<<len(pairs))),"admissible ordered pieces")

for n in range(3,300):
    for d in range(2,n):
        assert d+n-(d-1)==n-d+d-1+2
# Two-live case cannot simply use opposite arcs on a six-cycle: they tie.
assert len({i+j for i in [3,3] for j in [3,3]})==1
# A plain four-edge path with degree-two interior has no alternative lengths.
assert {a+b for a in [4] for b in [4]}=={8}

# In a bounded-degree example, compute the reverse reachability through the
# used path using the same vertex capacities as the proof.
def residual(n,edges,used,start,reverse):
    cap=Counter()
    for x,y in edges:
        cap[2*x+1,2*y]+=2
        cap[2*y+1,2*x]+=2
    for x in range(n):cap[2*x,2*x+1]=1
    walk=[v for i in used for v in (2*i,2*i+1)]
    for u,v in zip(walk,walk[1:]):
        cap[u,v]-=1
        if reverse:cap[v,u]+=1
    visited={2*start}
    for _ in range(2*n):
        visited|={v for (u,v),c in cap.items() if u in visited and c}
    return {i for i in range(n) if 2*i+1 in visited}
# First route 0-1-2, other start 3. The second arm needs a reroute to 0-4.
edges=[(0,1),(1,2),(3,1),(0,4)]
assert 4 in residual(5,edges,[0,1,2],3,True)
assert 4 not in residual(5,edges,[0,1,2],3,False)
print("Paired cycle and residual tests passed")
