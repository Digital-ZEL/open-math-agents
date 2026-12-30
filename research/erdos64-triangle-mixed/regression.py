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
assert not allowed(double+[(2,12)],None)
tri=double+[(12,18),(19,3)]
assert allowed(tri,None)
assert not allowed(tri+[(13,20)],None)
assert not allowed(tri+[(14,27),(28,4)],None)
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
# Compare against explicit triangle enumeration on all 3^10 multigraphs.
from itertools import combinations,product
pairs=list(combinations(range(5),2))
for m in product(range(3),repeat=len(pairs)):
    links=dict(zip(pairs,m))
    marked=[]
    ok=True
    for triple in combinations(range(5),3):
        E=set(combinations(triple,2))
        if all(links[p] for p in E):
            count=sum(links[p]==2 for p in E)
            if count>1 or count and any(E&T for T in marked):ok=False
            if count:marked.append(E)
    assert allowed([(9*x,9*y) for (x,y),v in links.items() for _ in range(v)],None)==ok
print("All 59049 quotient controls passed")
