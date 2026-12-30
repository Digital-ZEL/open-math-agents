"""Integer checks for the four possible twelve-heavy orbits."""
from verify import *
T=(0,2,4,6,9)
def audit(h,sign,terms):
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
        assert R in [A[k] for k in h] or (sign==-1 and R==T)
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
    assert min(squares+cross)>0
    return len(squares+cross)
if __name__=='__main__':
    from frontier import audit as inventory
    rows=json.loads(Path('remaining.json').read_text())
    inventory(rows)
    need={tuple(h) for h,k,x in rows if k=='witness' and len(h)==12}
    need.remove(tuple(range(12)))
    count=0
    for sign,(s,terms) in zip((1,-1),json.loads(Path('split.json').read_text()),strict=True):
        assert s==sign
        count+=audit(range(12),sign,terms)
    for h,terms in json.loads(Path('other.json').read_text()):
        need.remove(tuple(h))
        count+=audit(h,0,terms)
    assert not need
    print('Four twelve-heavy orbits verified in five regions,',count,'strictly positive coefficients')
