from extension import *
T=free(N[1])
M={(i,j):tuple(sorted(paths(N[1],i,j))) for i,j in product(T,repeat=2) if i!=j}
X=[(2,5,9),(2,6,9),(3,6,7,8)]
Yt=set(M.values())
B3=sorted(t for t in Y|Yt if not any(set(z)<set(t) for z in Y|Yt))
def layers():
    assert N[1]==((0,4),)
    for x in T:
        assert sum(M[x,y] in X for y in T if x!=y)==2
    for y in Yt:
        assert max(b-a for a,b in zip(y,y[1:]))<=5
        if max(y)-2*min(y)<-1:
            assert y in [(5,6,7),(5,6,8)]
            z=add(add(V,V),y)
            assert set(range(min(z),max(z)+1))==z
    states={(frozenset([0]),j,0,False) for j in range(3)}
    for n in range(1,15):
        nex=set()
        for s,j,k,last in states:
            for x in [W[j],a,f]+X+([] if k==3 else [V,L]+S+[g]+([U] if n==1 or last else [])):
                t=add(s,x)
                if any(set(range(i,2*i+3))<=t for i in t if i>=3):continue
                h=max(k,3 if x in S+[g,U,V,L] else 2 if x in X else 1 if x in [a,f] else 0)
                targets=Y|Yt if h==3 or n>=9 or h==2 and n>=4 or h==1 and n>=5 else K|sets(H)|(sets(D) if n>=5 else set())
                for y in targets:
                    if power(add(t,y)):continue
                    if n==1:
                        assert (x==U and y in [q,(3,6,11)] or x==V and y in [(4,7),(4,6,7)] or x==q and y in K)
                    else:
                        assert n==2 and y==(2,6,7,9)
                        assert (s,x) in [(frozenset(q),X[0]),(frozenset(X[1]),X[1])]
                nex.add((t,(j+1)%3 if x==W[j] else 0,h,x==q or x in X))
        states=nex
        print(n,len(states))
    assert not states
if __name__=='__main__':
    verify()
    audit_mixed()
    layers()
