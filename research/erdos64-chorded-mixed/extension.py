from audit import *
from regions import turn as pair, usable, ps
from nonagons import N,free,paths
U=(3,4,6,7,8)
V=(3,5,6,7,8)
L=(4,5,6,7,8,9)
K={tuple(sorted(paths(N[2],x,y))) for x,y in product(free(N[2]),repeat=2) if x!=y}
J={t for k,row in enumerate(pair) for (x,y),t in row.items() if usable(k,x)}
Y=J|sets(P)|sets(D)|sets(H)|K
B2=sorted(y for y in Y if not any(set(z)<set(y) for z in Y))
def audit_mixed():
    assert N==[(),((0,4),),((0,4),(2,6))]
    for x in free(N[2]):
        options={y:tuple(sorted(paths(N[2],x,y))) for y in free(N[2]) if y!=x}
        if x==3:
            assert options[1]==options[5]==U and options[7]==options[8]==L
            assert tuple(sorted(paths(N[2],1,5)))==L
        else:assert V in options.values()
    for k,row in enumerate(pair):
        for x in ps[k]:
            if usable(k,x):
                assert sum(not power(add(U,y)) for (i,j),y in row.items() if x==i)<=1
    for x,y in product(S+[g,U,V,L],repeat=2):
        if x==y==S[-1] or x==y==V:continue
        z=add(x,y)
        assert set(range(min(z),max(z)+1))==z
    assert set(range(8,17))<=add(V,V)
    for y in Y:
        if max(y)-2*min(y)<-1:
            v=add(add(V,V),y)
            assert set(range(min(v),max(v)+1))==v
    assert {y for y in Y if not power(add(U,y))}=={q,(3,6,11)}
    assert all(covers(y,B2) for y in Y)
    for y in Y:
        assert max(y)-2*min(y)>=-1 or y in {r,(4,5,6),(7,8,10,11)}
        assert max(b-a for a,b in zip(y,y[1:]))<=5
    states={(frozenset([0]),j,0,False) for j in range(3)}
    for n in range(1,15):
        nxt=set()
        for s,j,k,last in states:
            for x in [W[j],a,f]+([] if k==2 else S+[g,V,L]+([U] if n==1 or last else [])):
                v=add(s,x)
                if any(set(range(m,2*m+3))<=v for m in v if m>=3):continue
                h=max(k,0 if x==W[j] else 1 if x in (a,f) else 2)
                targets=Y if h==2 or n>=9 or n>=5 and h==1 else sets(H)|K|(sets(D) if n>=5 else set())
                for y in targets:
                    if not power(add(v,y)):
                        assert n==1 and (x==U and y in (q,(3,6,11)) or x==q and y in K),(n,v,y)
                nxt.add((v,(j+1)%3 if x==W[j] else 0,h,x==q))
        print(n,len(nxt))
        states=nxt
    assert not states
def power(v):return any(i>=4 and i&(i-1)==0 for i in v)
if __name__=='__main__':verify();audit_mixed();print(B2)
