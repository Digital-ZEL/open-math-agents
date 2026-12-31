"""Exhaustive local checks only. Run with python3 checks.py."""
from itertools import product, combinations

def subsets(xs):
    xs=list(xs)
    for mask in range(1<<len(xs)):
        yield frozenset(x for j,x in enumerate(xs) if mask>>j&1)

def conflicts(X,Y,D):
    return any(i+j in (4,8) or (i+j==5 and (a,b) in D)
               for i,a in X for j,b in Y)

def label(X,h):
    return frozenset(i for i,a in X),h

# All masks. Swapping a slot must preserve every achievable two-slot sum.
masks=list(subsets(range(2,7)))
safe=0
for X,Y in product(masks,repeat=2):
    sums={i+j for i in X for j in Y}
    if sums & {4,8}: continue
    safe+=1
    for s in sums:
        for r in range(3,9):
            if s+r in (4,8):assert (s,r)==(5,3)
print('safe ordered mask pairs',safe)

# Three hubs. All length-two and length-three patterns for two slots,
# grouped by the receiver's common label. Powers involving longer slots
# were checked separately above.
H=range(3)
allslots=list(subsets(product((2,3),H)))
swaps=0
for undirected in subsets(combinations(H,2)):
    D=undirected|{(b,a) for a,b in undirected}
    pools={}
    pairs=[]
    for X,Y in product(allslots,repeat=2):
        hubs={a for i,a in X|Y if i==2}
        if len(hubs)>1 or conflicts(X,Y,D): continue
        h=next(iter(hubs),None)
        L,R=label(X,h),label(Y,h)
        pools.setdefault(L,set()).add(X)
        pools.setdefault(R,set()).add(Y)
        pairs.append((L,R))
    for L,R in set(pairs):
        for U,V in product(pools[L],pools[R]):
            assert not conflicts(U,V,D)
            swaps+=1
print('allowed ordered replacements',swaps)

# Suppressing the common hub label permits a false 2+3+3 closure.
D={(0,1),(1,0)}
X={(2,0)}
Y={(3,2)}
U={(2,2)}
V={(3,1)}
assert not conflicts(X,Y,D) and not conflicts(U,V,D)
assert label(Y,None)==label(V,None) and conflicts(X,V,D)
assert label(Y,0)!=label(V,2)

# A degree-two block with one extra hub touched by the same neighbour
# creates a two-edge path. Two disjoint realizations close at four.
for length in (2,4,8):
    a=[0]+list(range(2,2+length-1))+[1]
    b=[0]+list(range(2+length,2+length*2-1))+[1]
    cycle=a[:-1]+b[:0:-1]
    assert len(set(cycle))==len(cycle)==2*length
    assert not (len(cycle)&(len(cycle)-1))
for g,lower in ((24,38),(48,77)):
    assert 2180*(lower-1)+1 < 3528*(g-1) <= 2180*lower+1
print('negative control and boundary tests passed')
