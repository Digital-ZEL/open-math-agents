"""Independent finite regression for the scalar inequality."""
from network import budget
from itertools import combinations,product
if not __debug__:raise RuntimeError('assertions required')
total=0
for n in range(1,7):
    pairs=list(combinations(range(n),2))
    triples=list(combinations(range(n),3))
    count=0
    for mask in range(1<<len(pairs)):
        edges={e for k,e in enumerate(pairs) if mask>>k&1}
        if any((i,j) in edges and (i,k) in edges and (j,k) in edges for i,j,k in triples):continue
        count+=1
        for t in product((1,2),repeat=n):
            center,z=budget(t,edges)
            products=[(i,j,t[i]*t[j]) for i,j in edges]
            gains=[sum(w for i,j,w in products if u in (i,j)) for u in range(n)]
            assert gains[center]==max(gains)
            assert z==156*sum(i*i for i in t)+sum((389 if center in (i,j) else 676)*w for i,j,w in products)
            assert 50*z<=52*169*sum(t)**2
            total+=1
    print(n,count,flush=True)
print('Weighted checks',total)
