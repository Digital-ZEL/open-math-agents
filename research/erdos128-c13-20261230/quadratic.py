"""Integer checks for the quadratic regions."""
from verify import *
def audit(h,sign,terms,T):
    h=tuple(h)
    L=forms(h)
    if sign:L.append(tuple(sign*(1-2*(i in T)) for i in V))
    G=[p for p,g in zip(P,acts) if image(g,h)==h and (not sign or image(p,T)==T)]
    assert G
    def index(i):return type(i)==int and 0<=i<len(L)
    def pos(v):return type(v)==int and v>0
    active=False
    for w,opt in terms:
        assert pos(w)
        if len(opt)==2:
            assert all(map(index,opt))
            continue
        B,j,(d,dual)=opt
        assert all(type(i)==int and i in V for i in B+[j])
        assert len(set(B+[j]))==len(B)+1
        R=tuple(sorted(B+[j]))
        C=tuple(i for i in V if i not in R)
        assert (R in [A[k] for k in h] or (sign==-1 and R==T)
                or (C in A and A.index(C) not in h and any(option(p)[:2]==(tuple(B),j) for p in P)))
        assert pos(d) and all(index(k) and pos(c) for k,c in dual)
        assert all(sum(c*L[k][i] for k,c in dual)==d*(1-2*(i in B)) for i in V)
        active=True
    assert active
    def value(y):
        ans=0
        for p in G:
            x=[y[i] for i in p]
            n=sum(x)
            a=[sum(u*v for u,v in zip(x,l)) for l in L]
            for w,opt in terms:
                if len(opt)==2:
                    ans-=w*a[opt[0]]*a[opt[1]]
                else:
                    B,j,_=opt
                    double=2*sum(x[i]*x[k] for i,k in induced(B))
                    double+=(n-2*sum(x[i] for i in B))*sum(x[i] for i in B if tuple(sorted((i,j))) in E)
                    ans+=w*(n*n-25*double)
        return ans
    squares=[value([int(i==k) for k in V]) for i in V]
    cross=[value([int(k in (i,j)) for k in V])-squares[i]-squares[j] for i,j in combinations(V,2)]
    assert min(squares+cross)>=0
    return len(squares+cross)
