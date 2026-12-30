"""Exact sumsets and graph prerequisites, independent of the Lean transition table."""
from itertools import product
from graph import P,D,H,ports,turn,exits
from regions import classify_regions,S,Z

p=(2,7)
q=(3,6)
r=(4,5)
a=(2,6,7)
f=(3,4,6,7)
g=(3,4,5,6,7)
e=(4,5,6,7)
B=[p,q,r,(4,9,14),(5,8,10,13),(6,7,11,12),(6,8,9,10,12),(7,8,10,11)]
W=(p,q,p)

def add(s,t):return frozenset(i+j for i in s for j in t)
def sets(t):return {turn(t,x,y) for x in ports[t] for y in ports[t] if x!=y}
def covers(w,options):return any(set(t)<=set(w) for t in options)

def verify():
    classify_regions()
    for x in ports[D]:
        assert len(exits(D,x))==2 and all(turn(D,x,y) in (a,f) for y in exits(D,x))
    for x in ports[H]:
        assert any(turn(H,x,y)==g for y in exits(H,x))
    assert sets(P)=={p,q,r}
    assert all(covers(w,[a,f,(3,5,6),r]) for w in sets(D))
    assert all(covers(w,[e]) for w in sets(H))
    allsets=sets(P)|sets(D)|sets(H)|set(Z)
    for w in allsets:
        assert covers(w,B)
        assert max(j-i for i,j in zip(w,w[1:]))<=5
        slack=max(w)-2*min(w)
        assert slack>=-3 and (slack>=-1 or min(w)%3==1)
    for x,y in product(S+[g],repeat=2):
        s=add(x,y)
        assert set(range(min(s),max(s)+1-2*int(x==y==S[-1])))<=s
    states={(frozenset({0}),j,0) for j in range(3)}
    for n in range(1,15):
        new=set()
        for s,j,k in states:
            for w in [W[j],a,f]+(S+[g] if k!=2 else []):
                b=add(s,w)
                if any(set(range(m,2*m+3))<=b for m in b if m>=3):continue
                h=max(k,0 if w==W[j] else 1 if w in (a,f) else 2)
                targets=allsets if h==2 or n>=9 or (n>=5 and h==1) else sets(H)|(sets(D) if n>=5 else set())
                for y in targets:
                    assert any(z>=4 and (z&(z-1))==0 for z in add(b,y))
                new.add((b,(j+1)%3 if w==W[j] else 0,h))
        states=new
        print(n,len(states))
    assert not states
if __name__=='__main__':verify()
