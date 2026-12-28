"""Test the eleven-edge obstruction. Only NetworkX graph_atlas_g supplies input."""
from itertools import combinations,product
from collections import Counter
from networkx import graph_atlas_g,triangles
if not __debug__:raise RuntimeError('Enable assertions')
I=range(8)
stats=Counter()
def search(N):
    d=[len(v) for v in N]
    assert sum(d)==22 and all(i not in N[i] and all(i in N[j] and not N[j]&N[i] for j in N[i]) for i in I)
    stats['bases']+=1
    rows=[]
    tests=[]
    for k in range(9):
        for S in combinations(I,k):
            cut=sum(len(N[i].difference(S)) for i in S)
            vol=sum(d[i] for i in S)
            if cut+k%2>10 or 7*k>47+vol-cut:return
            if vol==cut and k<=4 and k+vol<=13:rows.append(set(S))
            if k<=4:tests.append((S,10-cut))
    stats['subset']+=1
    # Use all subsets, including complements via the balanced sums.
    tests.sort(key=lambda p:p[1])
    def sides(a,b):
        pool=[P for P in rows if all(b[i]<=len(P) for i in P)]
        def fill(j,start,need):
            if j==0:
                if not any(need):yield ()
                return
            for r in range(start,len(pool)):
                P=pool[r]
                if j*len(P)>sum(need):break
                rem=[need[i]-(i in P) for i in I]
                if min(rem)<0 or max(rem)>=j:continue
                for tail in fill(j-1,r,rem):yield (P,)+tail
        return list(fill(6,0,a))
    def splits(a,b):
        i=len(a)
        if i==8:
            if sum(a)==17 and a<=b:yield a,b
            return
        for p in range(max(0,1-d[i]),min(6,7-d[i])+1):
            q=7-d[i]-p
            if sum(a)+p>17 or sum(b)+q>17:continue
            if any(j<i and (a[j]+p>6 or b[j]+q>6) for j in N[i]):continue
            if any(abs(p-q+sum(a[j]-b[j] for j in S[:-1]))>t for S,t in ends[i]):continue
            yield from splits(a+[p],b+[q])
    ends=[[(S,t) for S,t in tests if S and S[-1]==i] for i in I]
    for a,b in splits([],[]):
        stats['splits']+=1
        L,R=sides(a,b),sides(b,a)
        for A,B in product(L,R):
            stats['pairs']+=1
            hits=sum(bool(P&Q) for P in A for Q in B)
            if hits<=17:stats['aggregate_survivors']+=1
            assert any(sum(bool(P&Q) for Q in Y)>len(P) for X,Y in ((A,B),(B,A)) for P in X)
for H in graph_atlas_g():
    if len(H)!=7 or not 9<=H.size()<=11 or any(triangles(H).values()):continue
    k=11-H.size()
    for S in combinations(range(7),k):
        if H.subgraph(S).size():continue
        N=[set(H[i])|({7} if i in S else set()) for i in range(7)]+[set(S)]
        if min(map(len,N))==k:search(N)
print(dict(stats))
assert stats['aggregate_survivors']>0
