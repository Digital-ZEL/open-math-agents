"""Finite controls for the two-label balancing and three-copy steps."""
from itertools import combinations,product
from fractions import Fraction as F

def det(a,b,c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1])-b[0]*(a[1]*c[2]-a[2]*c[1])
            +c[0]*(a[1]*b[2]-a[2]*b[1]))

def bases(cols,B,penalty):
    rhs=(0,0,1)
    for inds in combinations(range(len(cols)),3):
        mat=[cols[i][:3] for i in inds]
        q=det(*mat)
        if not q:continue
        nums=[]
        for i in range(3):
            tmp=mat.copy()
            tmp[i]=rhs
            nums.append(det(*tmp)*(1 if q>0 else -1))
        if min(nums)<0:continue
        q=abs(q)
        assert q<=6**3
        assert [sum(w*v[j] for w,v in zip(nums,mat)) for j in range(3)]==[0,0,q]
        slack=sum(w for w,v in zip(nums,mat) if not v[2])
        cost=sum(w*cols[i][3] for w,i in zip(nums,inds))+penalty*slack
        if penalty==B*6**3 and cost<B*q:
            assert not slack and 6*cost+1<=6*B*6**3+1
        yield F(cost,q),slack,q
B=252
slacks=[(x,y,0,0) for x,y in [(1,0),(-1,0),(0,1),(0,-1)]]
stars=[(i,d-i,1,1) for d in range(3,6) for i in range(d+1)]
edges=[(-i,i-2,1,w) for i,w in enumerate([2,17,10000])]
allbases=list(bases(stars+edges+slacks,B,B*216))
assert any(c<B for c,s,q in allbases) and any(s for c,s,q in allbases)
bad=[(3,0,1,1),(0,-2,1,2)]+slacks
assert min(bases(bad,B,1))[0]<B<=min(bases(bad,B,B*216))[0]
assert all(s for c,s,q in bases(bad,B,1))
print('feasible bases',len(allbases),'cheap',sum(c<B for c,s,q in allbases),'cheap slack control passed')

# All graphs with up to five interior vertices, two nonadjacent poles.
# Check the simple-cycle lengths directly in the tripled graph via DFS.
def lengths(adj,cycle):
    out=set()
    def walk(v,seen):
        if not cycle and v==1:
            out.add(len(seen)-1)
            return
        for u in adj[v]:
            if cycle and u==start and len(seen)>=3:out.add(len(seen))
            if u not in seen and u>=start:walk(u,seen|{u})
    for start in range(len(adj) if cycle else 1):walk(start,{start})
    return out
def power(x):return x>=4 and not x&(x-1)
def graph(n,es,copies):
    a=[set() for _ in range(2+copies*n)]
    for j in range(copies):
        for x,y in es:
            u=x if x<2 else x+n*j
            v=y+n*j
            a[u].add(v)
            a[v].add(u)
    return a
tests=0
for n in range(1,6):
    options=list(combinations(range(n+2),2))[1:]
    for size in range(n+1,min(len(options),n+3)+1):
        for es in combinations(options,size):
            one=graph(n,es,1)
            path=lengths(one,False)
            if not path or any(x%3 for x in path):continue
            internal=lengths(one,True)
            if any(map(power,internal)):continue
            actual=lengths(graph(n,es,3),True)
            assert actual==internal|{x+y for x,y in product(path,repeat=2)}
            assert not any(map(power,actual))
            tests+=1
assert tests and 4 in lengths(graph(1,[(0,2),(1,2)],3),True)
print('tripled piece checks',tests,'dyadic control passed')
