"""Fractional anchor construction and exact rounding on label groups."""
from fractions import Fraction as F
from verify import E,V
import json,sys

def solve(blocks,links):
    if not blocks or any(len(m)!=13 or any(type(v)!=int or v<=0 for v in m) for m in blocks):
        raise ValueError('groups')
    I=range(len(blocks))
    sizes=list(map(sum,blocks))
    n=sum(sizes)
    adj=[set() for i in I]
    edges=[(13*i+a,13*i+b) for i in I for a,b in sorted(E)]
    for i,j,r in links:
        if any(type(v)!=int or v not in I for v in (i,j)) or i==j or j in adj[i]:
            raise ValueError('link endpoints')
        if len(r)!=13 or any(type(v)!=int or not 0<=v<8192 for v in r) or not any(r):
            raise ValueError('link mask')
        adj[i].add(j)
        adj[j].add(i)
        edges.extend((13*i+a,13*j+b) for a in V for b in V if r[a]>>b&1)
    cap=[v for m in blocks for v in m]
    nbr=[set() for _ in cap]
    for i,j in edges:
        if nbr[i]&nbr[j]:raise ValueError('label triangle')
        nbr[i].add(j)
        nbr[j].add(i)
    root=max(I,key=sizes.__getitem__)
    if any(adj[i]&adj[root] for i in adj[root]):raise ValueError('neighbors not independent')
    d=sum(sizes[i] for i in adj[root])
    if 2*d>=n:
        mode='neighbors'
        rates=[F(n,2*d) if i in adj[root] else F(0) for i in I]
    else:
        mode='nonneighbors'
        rates=[F(0)]*len(blocks)
        rates[root]=min(F(n,2*sizes[root]),F(1))
        need=F(n,2)-sizes[root]*rates[root]
        if need:
            rate=need/(n-d-sizes[root])
            for i in I:
                if i!=root and i not in adj[root]:rates[i]=rate
    x=[v*rates[i//13] for i,v in enumerate(cap)]
    def cost():return sum(x[i]*x[j] for i,j in edges)
    start=cost()
    if sum(x)!=F(n,2) or any(not 0<=v<=1 for v in rates):raise ArithmeticError('mass')
    # Transfer between two fractional groups until one count becomes integral.
    pending=[i for i,v in enumerate(x) if v.denominator!=1]
    while len(pending)>1:
        i,j=pending.pop(),pending.pop()
        if sum(x[k] for k in nbr[i])>sum(x[k] for k in nbr[j]):i,j=j,i
        move=min(1-x[i]%1,x[j]%1)
        x[i]+=move
        x[j]-=move
        pending.extend(k for k in (i,j) if x[k].denominator!=1)
    if pending:x[pending[0]]=F(int(x[pending[0]]))
    final=cost()
    if final>start or sum(x)!=n//2 or any(v.denominator!=1 or not 0<=v<=cap[i] for i,v in enumerate(x)):
        raise ArithmeticError('rounding')
    if 50*final>n*n:raise ValueError('inconclusive')
    a=F(sizes[root],n)
    eps=max(1-F(13*min(m),sum(m)) for m in blocks)
    bound=(26+F(65,4)*eps**2)*(a*a+(F(1,2)-a)**2)
    return dict(vertices=n,anchor=root,mode=mode,share=str(a),imbalance=str(eps),
        theorem_applies=bound<=F(169,50),initial=str(start),
        selected=[list(map(int,x[13*i:13*i+13])) for i in I],
        induced_edges=int(final),limit=n*n//50)
if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
