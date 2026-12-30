"""Exact construction on the verified regions. Inputs are labeled simple graphs."""
from verify import A,D,E,P,V,option
from fractions import Fraction as Q
from round_half import round_half
import sys,json

def weights(m):
    if len(m)!=13 or any(type(v) not in (int,Q) or v<0 for v in m):
        raise ValueError('nonnegative integer or rational masses required')
    n=sum(m)
    def mass(t):return sum(m[i] for i in t)
    def fill(B,F):
        if not mass(B)<=Q(n,2)<=mass(B)+mass(F):return
        t=(Q(n,2)-mass(B))/mass(F) if mass(F) else Q(0)
        w=[Q(1) if i in B else t if i in F else Q(0) for i in V]
        z=[a*b for a,b in zip(m,w)]
        if 2*sum(z)!=n:raise ArithmeticError('mass mismatch')
        if 50*sum(z[i]*z[j] for i,j in E)<=n*n:return w
    if n==0:return [Q(0)]*13
    I=max(D,key=mass)
    if 5*mass(I)>=2*n:
        if 2*mass(I)>=n:return fill((),I)
        low={i for i in V if i not in I and 2*mass([j for j in I if tuple(sorted((i,j))) in E])<=mass(I)}
        for F in D:
            w=fill(I,set(F)&low)
            if w is not None:return w
        raise ArithmeticError('independent fill failed')
    options=[]
    for p in P:
        B,j,C=option(p)
        w=fill(B,[j])
        if w is not None:options.append(w)
    if options:return min(options,key=lambda x:sum(m[i]*m[j]*x[i]*x[j] for i,j in E))
    heavy=[s for s in A if 2*mass(s)>n]
    # Try a heavy six-set with one or two vertices removed, then fill.
    for R in heavy:
        for B0 in (R,*(tuple(i for i in R if i!=a) for a in R)):
            for j in B0:
                w=fill(set(B0)-{j},[j])
                if w is not None:return w
    if len(heavy)<=6 or len(heavy)==12:raise ArithmeticError('expected a certificate')
    raise ValueError('inconclusive outside verified regions')

def solve(labels,edges):
    if any(type(i)!=int or i not in V for i in labels):raise ValueError('label')
    for i,j in edges:
        if any(type(k)!=int or not 0<=k<len(labels) for k in (i,j)) or tuple(sorted((labels[i],labels[j]))) not in E:
            raise ValueError('edge')
    w=weights([labels.count(i) for i in V])
    return dict(group_weights=list(map(str,w)),**round_half(len(labels),edges,[w[i] for i in labels]))

if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
