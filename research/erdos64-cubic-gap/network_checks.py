"""Regression checks using the Python standard library. Run with assertions on."""
from itertools import combinations, product

def A(k):
    return 10 if k<=4 else 85*(6*(A(k//2+2)+100)+1)

for k in range(20001):
    assert A(k)+101<=56832*max(1,k-4)**9
    if k>4:
        q=k//2+2
        for i in range(3):
            for j in range(3-i):
                assert (q+1-2*i)+(q+1-2*j)>k
# Reach need not be a majority on each side individually.
assert (8//2+2)+1-4 < 8//2

pairs=list(combinations(range(6),2))
def square(edges):
    adj=[set() for _ in range(6)]
    for i,j in edges:
        adj[i].add(j)
        adj[j].add(i)
    return any(len(adj[i]&adj[j])>=2 for i,j in pairs)
assert all(square(edges) for edges in combinations(pairs,8))
assert not square([(0,1),(1,2),(2,0),(0,3),(3,4),(4,0),(0,5)])
print("Recurrence, cuts and six-vertex base passed")

def triangle_ring(bits):
    # Each incoming edge uses the centre. Each outgoing one has its own corner.
    r=len(bits)
    graph=[set() for _ in range(3*r)]
    def add(x,y):
        graph[x].add(y)
        graph[y].add(x)
    for i,b in enumerate(bits):
        v=3*i
        add(v,v+1)
        add(v,v+2)
        add(v+1,v+2)
        w=(v+3)%(3*r)
        if b:add(v+1,w)
        else:add(v,w+2)
    # Start at one fixed exterior edge and count actual simple paths closing it.
    a,b=(1,3) if bits[0] else (0,5)
    def visit(v,seen):
        if v==b:
            if len(seen)>2:yield len(seen)
            return
        for w in graph[v]-seen:
            yield from visit(w,seen|{w})
    return set(visit(a,{a}))

tested=0
for r in range(3,10):
    for bits in product((0,1),repeat=r):
        s=sum(bits[i-1]>bits[i] for i in range(r))
        L,U=2*r-s,3*r-2*s
        assert triangle_ring(bits)==set(range(L,U+1))
        assert L<=2*r<=U and 4*L<=3*U
        tested+=1
assert 8 in triangle_ring((1,1,1))
assert 8 not in triangle_ring((1,1,0))
print(tested,"oriented triangle rings passed")


def reachable(events,v,holes):
    reach=set()
    hit=set()
    leaks=0
    for i,e in enumerate(events):
        if i==v or reach.intersection(e):
            if i in holes:
                leaks+=len(reach.intersection(e))
                reach.difference_update(e)
            else:
                reach.update(e)
                hit.add(i)
    return hit,reach,leaks

tested=0
for events in product(list(combinations(range(4),2)),repeat=4):
    for v in range(4):
        for n in range(3):
            for holes in combinations(set(range(4))-{v},n):
                hit,reach,leaks=reachable(events,v,holes)
                # Count boundary by internal edges, independently of the forward sweep.
                internal=0
                for w in range(4):
                    indices=[j for j,e in enumerate(events) if w in e]
                    internal+=sum(a in hit and b in hit for a,b in zip(indices,indices[1:]))
                assert 2*len(hit)-internal==len(reach)+leaks
                assert leaks<=2*n
                tested+=1
print(tested,"reachable-set tests passed, including deletions")

# Verify that arc-preserving redistribution pays for the original long path
# at every vertex. A visit contributes 1 or 2, according to its two incident
# physical directions. End visits always contribute 2.
def score(x,y):
    return 1 if x==y==1 else 2
for i,j,p,q in product((0,1,2),repeat=4):
    assert score(i,q)+score(p,j)>=score(i,j)
assert score(1,0)+score(0,1)>score(1,1)+score(0,0)
print("Local redistribution bound passed. Exact score conservation fails as expected.")
