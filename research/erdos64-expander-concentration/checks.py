"""Exact small examples for the separator and layer arguments."""
from itertools import combinations
from fractions import Fraction as Q
from collections import defaultdict

def connected(n, edges, skip):
    seen = {next(i for i in range(n) if i != skip)}
    for _ in range(n):
        for a,b in edges:
            if skip not in (a,b) and (a in seen or b in seen):
                seen.update((a,b))
    return len(seen) == n-1

def test_cuts(n):
    pairs = list(combinations(range(n),2))
    good = pairs_checked = 0
    V = set(range(n))
    for mask in range(1<<len(pairs)):
        if mask.bit_count()<n:
            continue
        edges = [pair for i,pair in enumerate(pairs) if mask>>i&1]
        if not all(connected(n,edges,v) for v in V):
            continue
        good += 1
        def N(X):
            return {y for e in edges if X.intersection(e) for y in e}-X
        sets = [set(s) for r in [1,2,3] for s in combinations(V,r) if len(N(set(s)))==2]
        for A,B in combinations(sets,2):
            if A&B and len(A|B)<=n-2:
                assert len(N(A&B))==len(N(A|B))==2
                pairs_checked+=1
    print(good,'two-connected inputs and',pairs_checked,'uncrossings')
    assert pairs_checked>0

test_cuts(6)
# Without two-connectivity an overlap can have boundary one.
def bd(X):
    return len({v for e in edges if X.intersection(e) for v in e}-X)
# Build a direct negative control using two branches at a cut vertex.
edges = [(0,1),(1,2),(1,3),(2,4),(3,5)]
A,B={0,2},{0,3}
assert (bd(A),bd(B),bd(A&B),bd(A|B))==(2,2,1,3)

# On a complete graph choose sparse receiver supports by filling columns
# sequentially. Track exact surviving mass under every pair of deletions.
start = {i: Q(1) for i in range(16)}
layers = []
mass = start
factor = Q(5,4)
for j in range(4):
    send = defaultdict(dict)
    new = defaultdict(Q)
    dest = 16*(j+1)*4
    for v,x in mass.items():
        supply = x*factor
        while supply:
            amount = min(1-new[dest],supply)
            send[v][dest] = amount
            supply -= amount
            new[dest] += amount
            if new[dest]==1:
                dest+=1
    assert sum(new.values())==factor*sum(mass.values()) and max(new.values())<=1
    layers.append((mass,send))
    mass = new
vertices={u for _,send in layers for row in send.values() for u in row}
count=0
for banned in combinations(vertices,2):
    live=start
    for t,(old,send) in enumerate(layers,1):
        new=defaultdict(Q)
        for v,m in live.items():
            for u,x in send[v].items():
                if u not in banned:
                    new[u]+=x*m/old[v]
        live=new
        assert sum(live.values()) >= (len(start)-2*t)*factor**t
        assert max(live.values())<=1
    assert len(live)>=sum(mass.values())/2
    count+=1
print(count,'pairs of forbidden vertices checked')
# Without a receiving capacity one deleted vertex can erase an entire layer.
assert sum(start.values())*factor>1
