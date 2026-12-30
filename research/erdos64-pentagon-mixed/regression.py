from first import distance,legal
s={0}
for i,t in enumerate([9,7,9,7,9,9]):
    d=distance(i,t) if i<5 else 1
    s={x+y for x in s for y in (d+1,t-d+1)}
assert (min(s),max(s))==(14,48) and not s&{16,32}
# An open path of three cells, then an eight-cycle using the same path.
e=[(0,9),(10,18)]
assert legal(e,(7,9,7))
assert not legal(e+[(20,2)],(7,9,7))
assert legal([(0,9),(2,12)],(7,9))
print("Five-turn miss and graph controls passed")
from first import allowed
double=[(0,9),(1,11)]
assert legal(double,(9,9))
assert not allowed(double+[(2,12)],4)
for size in range(3,10):
    edges=double+[(9*i+3,9*((i+1)%size)+4) for i in range(1,size)]
    assert allowed(edges,4)==(size>=5)
print("Double-link controls passed through quotient length nine")
# Enumerate actual two-rim paths for each joint closing mask.
for a in (7,9):
    G={j+x:{j+(x+d)%m for d in (-1,1)}
       for j,m in [(0,a),(9,9)] for x in range(m)}
    for x,y in [(0,9),(2,12)]:
        G[x].add(y)
        G[y].add(x)
    def paths(x,seen):
        if x==13:
            yield len(seen)
        else:
            for y in G[x]-seen:
                yield from paths(y,seen|{y})
    for u in set(range(a))-{0,2}:
        costs={l+r for p,q in [(0,0),(2,3)]
               for l in [abs(u-p)+1,a-abs(u-p)+1]
               for r in [5-q,6+q]}
        assert costs==set(paths(u,{u}))
print("Joint closing masks match simple paths")
# Cross-check the quotient rule on every simple graph of order five
# with one edge marked double. Subsets of additional doubles are independent.
from itertools import combinations
pairs=list(combinations(range(5),2))
for bits in range(1<<len(pairs)):
    base=[p for j,p in enumerate(pairs) if bits>>j&1]
    for a,b in base:
        def adjacent(x,y):
            return x!=y and tuple(sorted((x,y))) in base
        rest=set(range(5))-{a,b}
        triangle=any(adjacent(a,k) and adjacent(k,b) for k in rest)
        square=any(adjacent(a,k) and adjacent(k,j) and adjacent(j,b)
                   for k in rest for j in rest)
        assert allowed([(9*x,9*y) for x,y in base+[(a,b)]],4)==(not triangle and not square)
print("Quotient controls passed")
