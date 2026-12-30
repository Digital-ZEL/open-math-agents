"""Separated block construction and exact rounding on label groups."""
from fractions import Fraction as F
from verify import E,V
import json,sys

def solve(blocks,links,side=None):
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
    eps=max(1-F(13*min(m),sum(m)) for m in blocks)
    candidates=[]
    if side is not None:
        if not side or any(type(i)!=int or i not in I for i in side) or len(set(side))!=len(side):
            raise ValueError('side')
        choices=[set(side)]
    else:
        choices=[{i} for i in I]
    for left in choices:
        right=set(I)-left-set().union(*(adj[i] for i in left))
        u=sum(sizes[i] for i in left)
        v=sum(sizes[i] for i in right)
        if not v or u+v<F(n,2):continue
        a=max(F(1,2)-F(v,n),min(F(u,n),F(1,4)))
        b=F(1,2)-a
        bound=(26+F(65,4)*eps**2)*(a*a+b*b)
        if bound>F(169,50):continue
        candidates.append((bound,sorted(left),sorted(right),a,b,u,v))
    if not candidates:raise ValueError('inconclusive')
    bound,left,right,a,b,u,v=min(candidates)
    rates=[a*n/u if i in left else b*n/v if i in right else F(0) for i in I]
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
    if 50*start>n*n:raise ArithmeticError('budget')
    return dict(vertices=n,left=left,right=right,shares=[str(a),str(b)],imbalance=str(eps),
        initial=str(start),selected=[list(map(int,x[13*i:13*i+13])) for i in I],
        induced_edges=int(final),limit=n*n//50)
if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
