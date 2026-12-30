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

def check(g,states,M,X,scales):
    L = 2*max(scales)
    assert not X&M
    assert all(len(g[v]) >= 3-(v in M) for v in g.keys()-X)
    m = sum(map(len,g.values()))
    beta = Q(sum(len(g[v]) for v in M),m)
    e = a = cost = weighted = Q()
    first = defaultdict(Q)
    second = defaultdict(Q)
    viable = defaultdict(set)
    for p,w in states.items():
        for r in scales:
            for mass,t in [(first,L-2*r),(second,L-r)]:
                if {p[t],p[t+r]}<=M and X.isdisjoint(p[t:t+r+1]):
                    mass[r] += w
        if not X.isdisjoint(p):
            e += w
            continue
        assert len(set(p))==len(p)
        if p[-1] not in M:
            continue
        a += w
        f = 0
        for r in scales:
            viable[p[:-r]].add(p[-r])
            f += p[-r-1] not in M
        cost += f*w
        weighted += (2**f)*w
    assert all(len(c)==1 for c in viable.values())
    assert all(first[r]==second[r]<=beta/2 for r in scales)
    assert e <= Q((L+1)*sum(len(g[v]) for v in X),m)
    assert beta-e <= a
    assert len(scales)*(a-beta/2) <= cost <= weighted <= 1
    assert beta <= Q(2,len(scales))+2*e
    return a

# Three long rays out of a branch with an excluded leaf on each spare edge.
edges = []
for i in range(3):
    prev = 0
    for k in range(1,10):
        v = i*10+k
        edges.append((prev,v))
        prev = v
g0 = graph(edges)
pool = sorted(v for v in g0 if len(g0[v])==2)
count = positive = 0
for size in range(1,4):
    for marks in combinations(pool,size):
        def dist(x,y):
            return abs(x-y) if x//10==y//10 else x%10+y%10
        if any(dist(u,v) in [2,6] for u,v in combinations(marks,2)):
            continue
        M = set(marks)
        g = graph(edges+[(v,-v) for v in pool if v not in M])
        X = {v for v in g if len(g[v])==1}
        a = check(g,paths(g,6),M,X,[1,3])
        positive += a>0
        count += 1
        if count>=80:
            break
    if count>=80:
        break
assert positive>0 and count==80

# If the two marks are distance two apart, two viable next steps can occur.
star = graph([(0,1),(0,2),(0,3),(1,4),(2,5),(3,6)])
assert {p[-1] for p in paths(star,2) if p[:2]==(3,0)} == {1,2}
# Without girth two length-three tails can rejoin, even with only one mark.
ring = graph([(i,(i+1)%6) for i in range(6)]+[(0,6)])
assert {p[2] for p in paths(ring,4) if p[:2]==(6,0) and p[-1]==3} == {1,5}
print(count,'walk examples,',positive,'with positive success probability, two controls passed')
