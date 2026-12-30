"""Exact rational implementation of SparseHalf.rounding for simple graphs."""
from fractions import Fraction as Q
import json,sys

def round_half(vertices,edges,weights):
    n=vertices
    if type(n)!=int or n<0 or len(weights)!=n:raise ValueError('size')
    if any(type(x) not in (int,str,Q) for x in weights):raise ValueError('use exact weights')
    x=list(map(Q,weights))
    if any(not 0<=t<=1 for t in x):raise ValueError('box')
    total=sum(x,Q(0))
    if 2*total<n:raise ValueError('mass')
    adj=[set() for _ in x]
    for i,j in edges:
        if type(i)!=int or type(j)!=int or not 0<=i<n or not 0<=j<n or i==j or j in adj[i]:
            raise ValueError('not a simple graph')
        adj[i].add(j)
        adj[j].add(i)
    def cost():return sum((x[i]*x[j] for i,j in edges),Q(0))
    first=cost()
    if 50*first>n*n:raise ValueError('cost')
    steps=[]
    while True:
        frac=[i for i,t in enumerate(x) if 0<t<1]
        if len(frac)<2:break
        i,j=sorted(frac[:2],key=lambda i:sum(x[k] for k in adj[i]))
        t=min(1-x[i],x[j])
        before=cost()
        x[i]+=t
        x[j]-=t
        if sum(x)!=total or cost()>before or (x[i]!=1 and x[j]!=0):raise ArithmeticError('step')
        steps.append([i,j,str(t)])
    S=[i for i,v in enumerate(x) if v==1]
    count=sum(i in S and j in S for i,j in edges)
    if 2*len(S)+1<n or count>first or 50*count>n*n:raise ArithmeticError('conclusion')
    return dict(subset=S,induced_edges=count,initial_cost=str(first),moves=steps)

if __name__=='__main__':print(json.dumps(round_half(**json.load(sys.stdin)),indent=2))
