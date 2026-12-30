"""Small exact checks. Uses only the Python standard library."""
from fractions import Fraction as Q
from collections import defaultdict
from itertools import combinations

def graph(edges):
    g = defaultdict(set)
    for u,v in edges:
        g[u].add(v)
        g[v].add(u)
    return g

def paths(g, L):
    m = sum(map(len,g.values()))
    states = {(u,v): Q(1,m) for u in g for v in g[u]}
    for i in range(1,L):
        nxt = {}
        for p,w in states.items():
            choices = g[p[-1]] - {p[-2]} or {p[-2]}
            for v in choices:
                nxt[p+(v,)] = w/len(choices)
        states = nxt
    for j in range(L):
        masses = defaultdict(Q)
        for p,w in states.items():
            masses[p[j:j+2]] += w
        assert len(masses)==m and set(masses.values())=={Q(1,m)}
    return states

def check(g,T,M,X):
    scales = (1,3)
    L = 6
    assert T<=M and not M&X
    assert all(len(g[v])>=3-(v in M) for v in g.keys()-X)
    states = paths(g,L)
    m=sum(map(len,g.values()))
    b=Q(sum(len(g[v]) for v in M),m)
    t=Q(sum(len(g[v]) for v in T),m)
    a=e=K=weighted=Q()
    viable=defaultdict(set)
    left=defaultdict(Q)
    right=defaultdict(Q)
    for p,w in states.items():
        assert states[p[::-1]]==w
        for r in scales:
            one=p[-2*r-1] in T and p[-r-1] in M and X.isdisjoint(p[-2*r-1:-r])
            two=p[-r-1] in M and p[-1] in T and X.isdisjoint(p[-r-1:])
            assert not(one and two)
            if one: left[r]+=w
            if two: right[r]+=w
        if not X.isdisjoint(p):
            e+=w
        elif p[-1] in T:
            assert len(set(p))==L+1
            f=0
            for r in scales:
                viable[p[:-r]].add(p[-r])
                f+=p[-r-1] not in M
            K+=f*w
            a+=w
            weighted+=w*2**f
    assert a>0 and t<=a+e
    assert all(len(c)==1 for c in viable.values())
    assert all(left[r]==right[r]<=b/2 for r in scales)
    assert 2*a<=K+b and K+a<=a+weighted/2 and weighted<=1
    assert t<=2*e+(b-t)+Q(1,2)
    return bool(sum(left.values()))

# Length-six successful trajectories live in the tree part. A disjoint
# triangle has repeated walks but does not violate the local condition.
positive=cases=0
for i,j in combinations(range(2,15),2):
    if j-i in (2,6):
        continue
    M={i,j}
    edges=[(v,v+1) for v in range(16)]+[(v,-v) for v in range(1,16) if v not in M]
    g=graph(edges+[(20,21),(21,22),(22,20)]+[(v,-v) for v in (20,21,22)])
    X={v for v in g if len(g[v])==1}
    positive+=check(g,{i},M,X)
    cases+=1
assert positive>0
print(cases,'exact walk cases,',positive,'with positive asymmetric-endpoint segment mass')

# Local failure control: both length-three tails can reach the target.
ring=graph([(i,(i+1)%6) for i in range(6)]+[(0,6)])
assert {p[2] for p in paths(ring,4) if p[:2]==(6,0) and p[-1]==3}=={1,5}
# A path of length 2 between distinct targets also breaks prediction.
star=graph([(0,1),(0,2),(0,3),(1,4),(2,5),(3,6)])
assert {p[-1] for p in paths(star,2) if p[:2]==(3,0)}=={1,2}
for l in range(1,65):
    for f in range(2*l+1):
        assert (f+1)*2**l<=l*2**l+2**f
    assert (l+1)*2**l>l*2**l+2**l-1
print('Tangent and failure controls passed')

# First binary cover of K4. Projected edges toggle one bit each.
from collections import deque
base=list(combinations(range(4),2))
edges=[((a,x),(b,x^(1<<i))) for i,(a,b) in enumerate(base) for x in range(64)]
g=graph(edges)
def distances(start,ban=None):
    d={start:0}
    queue=deque([start])
    while queue:
        a=queue.popleft()
        for b in g[a]:
            if {a,b}==ban or b in d:
                continue
            d[b]=d[a]+1
            queue.append(b)
    return d
component=set(distances((0,0)))
assert all(len(g[v])==3 for v in component)
girth=min(1+distances(a,{a,b})[b] for a,b in edges if a in component)
assert girth>3
print('First cover component order',len(component),'girth',girth)
