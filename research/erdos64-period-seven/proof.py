"""Finite checks for the periodic route. Run with Python 3.10+ and assertions."""
from itertools import product, combinations
from regions import S, Z, ps, turn, usable, classify_regions
from graph import forbidden, P, H, ports, exits, turn as cell_turn

W=(1,2,1,3)
R=[W[i:]+W[:i] for i in range(4)]
C=[(),(2,7),(3,6),(4,5)]
G=(3,4,5,6,7)
E=(4,5,6,7)
B=[(2,7),(3,6),(4,5),(4,9,14),(5,8,10,13),(6,7,11,12),(6,8,9,10,12),(7,8,10,11)]

def sums(*w):
    s={0}
    for t in w:
        s={a+b for a in s for b in t}
    return s

def hit(*w):
    return any(x>=4 and x&(x-1)==0 for x in sums(*w))

def path(v,n):
    return [C[i] for i in (v*2)[:n]]

def stats(w):
    return sum(min(t) for t in w),sum(max(t)-2*min(t) for t in w)

def arithmetic():
    classify_regions()
    for x in ports[H]:
        assert any(cell_turn(H,x,y)==G for y in exits(H,x))
        for y in ports[H]:
            if x!=y:assert set(E)<=set(cell_turn(H,x,y))
    for y in Z+C[1:]+[E]:
        assert any(set(b)<=set(y) for b in B)
        assert stats([y])[1]>=-3
        assert max(b-a for a,b in zip(y,y[1:]))<=5
    assert sums(*path(W,8))==set(range(22,51))
    for a,b in product(S+[G],repeat=2):
        v=sums(a,b)
        assert set(range(min(v),max(v)+1-2*int(a==b==S[-1])))<=v
    for v in R:
        for i,j in product(range(8),repeat=2):
            for s in S+[G]:
                for y in C[1:]+(Z+[E] if v==W else []):
                    assert hit(*path(v,i),s,*path(W,j),y),(v,i,s,j,y)
    # All neutral pair turns have minimum 6 and slack zero.
    exceptional=set()
    for v,i,j,h,k in product(R,range(8),[0,1,2,4],range(5),range(2)):
        w=path(v,i)+path(W,j)+[G]*h+[S[1]]*k
        for y in C[1:]+(Z+[E] if v==W else []):
            m,s=stats(w+[y])
            if any((m-g)%6 in (2,4) for g in range(1,(-s+1)//2)):
                exceptional.add((v,i,j,h,k,y))
    assert exceptional=={(R[3],1,0,h,0,C[3]) for h in [1,3]}
    print('Interval and special-region checks passed')

def d(i):
    return min(i%7,(-i)%7)

def single(v):
    return [(i,x) for i in range(2,8) for x in range(1,7)
            if not hit(*path(v,i),C[d(x)])]

def doubles(v):
    t=v*2
    for (i,x),(j,y) in combinations(single(v),2):
        if i==j or x==t[i]:continue
        if not hit(C[d(2*t[0])],C[d(x-t[i])],*[C[z] for z in t[i+1:j]],C[d(y)]):
            yield i,x,j,y

def special_closure():
    for n in range(1,8):
        v=next(v for v in R if (v*2)[:n]==(W*2)[:n][::-1] and v[0]==W[(n-1)%4])
        t=v*2
        assert hit(*path(W,n),E)
        for k,r in enumerate(ps):
            for p in r:
                if not usable(k,p):continue
                for q in r:
                    if q==p or hit(*path(W,n),turn[k][p,q]):continue
                    assert n<=3
                    for x in r:
                        if x in (p,q) or hit(*path(W,n),turn[k][p,x]):continue
                        assert hit(C[d(2*t[0])],turn[k][q,x])
                    for i,x in single(v):
                        if i>=n or x==t[i]:continue
                        assert hit(C[d(2*t[0])],C[d(x-t[i])],*[C[z] for z in t[i+1:n]],turn[k][p,q])
    print('Special closures checked')

def blocked(links):
    pairs=[tuple(sorted((a,b))) for (a,x),(b,y) in links]
    return len(set(pairs))!=len(pairs) or forbidden(dict.fromkeys(range(-1,6),P),links)

def retry(v):
    t=v*2
    assert all(i<=4 for i,x in single(v))
    rows=list(doubles(v))
    if not rows:return
    assert v[0]==1 and v[1] in (2,3)
    assert all(j in (3,4) for i,x,j,y in rows)
    print(v,rows)
    # n is the number of preceding consecutive P regions, capped at 5.
    for n in (3,4,5):
        chain=[((i,t[i] if i else 0),(i+1,0)) for i in range(n)]
        def traps(z):
            for i,x,j,y in rows:
                if j<=n:
                    for e in (1,6):
                        yield [((z,e),(i,x)),((z,7-e),(j,y))]
        a=(1,2*t[1])
        for edges in traps(0):
            links=chain+edges
            if blocked(links):continue
            for other in traps(-1):
                assert blocked(links+[(a,(-1,0))]+other)
            for j in range(2,n+1):
                for x in range(7):
                    assert blocked(links+[(a,(j,x))])

if __name__=='__main__':
    arithmetic()
    special_closure()
    for v in R:retry(v)
    print('All switches passed')
