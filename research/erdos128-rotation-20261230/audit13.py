from rotate import *
from itertools import product
if not __debug__:raise RuntimeError
assert len(H)==26 and all(sum(i in e for e in H)==4 for i in range(13))
assert all(sum(e in H for e in combinations(S,2))<3 for S in combinations(range(13),3))
assert max(sum(mask) for mask in product(range(2),repeat=13) if all(not mask[i]*mask[j] for i,j in H))==4
assert all(sum(w[i] for w in R)==13 for i in range(13))
assert all(sum(w[i]*w[j] for i,j in H)==12 for w in R)
count=0
for m in product((9,10),repeat=13):
    if any(150*m[i]*m[j]>sum(m)**2 for i,j in H):continue
    w=choose(m)
    assert sum(a*b for a,b in zip(m,w))>=sum(m)
    assert sum(m[i]*m[j]*w[i]*w[j] for i,j in H)*50<=4*sum(m)**2
    count+=1
print('Eligible vectors with sizes 9 or 10',count)
for m in [[1]*13,[2]*13,[9]*6+[10]*7]:
    labels=[i for i,a in enumerate(m) for _ in range(a)]
    edges=[[i,j] for i,j in combinations(range(len(labels)),2) if (labels[i],labels[j]) in H]
    ans=solve(labels,edges)
    S=set(ans['subset'])
    assert len(S)>=len(labels)//2 and sum(i in S and j in S for i,j in edges)==ans['induced_edges']<=len(labels)**2//50
    print(len(labels),len(S),ans['induced_edges'])
try:choose([0]*7+[1]*6)
except ValueError as e:assert str(e)=='template inconclusive'
else:raise AssertionError
assert not any((i,j) in H for i,j in combinations([7,9,11],2))
print('Six consecutive labels are inconclusive despite an independent half')
