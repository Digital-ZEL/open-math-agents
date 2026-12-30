"""Construct and check a sparse half on the region covered by the cubic identity."""
from identity import A,H,P,S,V
from fractions import Fraction as Q
from round_half import round_half
import json,sys

def weights(m):
    if len(m)!=13 or any(type(a) not in (int,Q) or a<0 for a in m):
        raise ValueError('nonnegative integer or rational sizes required')
    n=sum(m)
    if any(2*sum(m[i] for i in B)>n for B in A):
        raise ValueError('outside the 26 inequalities')
    if n==0:return [Q(0)]*13
    def option(p):
        y=[Q(0)]*13
        for i in S:y[p[i]]=Q(1)
        need=Q(n,2)-sum(m[p[i]] for i in S)
        b=p[6]
        if not 0<=need<=m[b]:raise ArithmeticError('capacity')
        y[b]=need/m[b] if m[b] else Q(0)
        z=[a*t for a,t in zip(m,y)]
        if 2*sum(z)!=n:raise ArithmeticError('mass')
        return sum(z[i]*z[j] for i,j in H),y
    cost,w=min(map(option,P))
    if 50*cost*155766>(155766-13*632)*n*n:raise ArithmeticError('weighted cost')
    return w

def solve(labels,edges):
    if any(type(k)!=int or k not in V for k in labels):raise ValueError('label')
    for i,j in edges:
        if any(type(k)!=int or not 0<=k<len(labels) for k in (i,j)) or tuple(sorted((labels[i],labels[j]))) not in H:
            raise ValueError('edge')
    w=weights([labels.count(i) for i in V])
    return dict(group_weights=list(map(str,w)),**round_half(len(labels),edges,[w[i] for i in labels]))

if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
