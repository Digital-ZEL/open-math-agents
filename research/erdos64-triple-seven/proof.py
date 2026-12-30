"""Finite checks for the periodic route. Run with Python 3.10+ and assertions."""
from itertools import product, combinations
from regions import S, Z, ps, turn, usable, classify_regions
from graph import H, ports, exits, turn as cell_turn

W=(1,2,1)
R=[W[i:]+W[:i] for i in range(3)]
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
    return [C[i] for i in (v*5)[:n]]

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

    assert set(range(36,73))<=sums(*path(W,12))
    for a,b in product(S+[G],repeat=2):
        v=sums(a,b)
        assert set(range(min(v),max(v)+1-2*int(a==b==S[-1])))<=v
    for y in C[1:]+Z+[E]:
        assert stats([y])[1]>=-1 or min(y)%3==1
    for v in R:
        for i in range(14):
            closures=C[1:]+(Z+[E] if v==W else [])
            if i>=9:
                for y in closures:assert hit(*path(v,i),y)
            for j in range(14):
                for s in S+[G]:
                    totals=sums(*path(v,i),s,*path(W,j))
                    for y in closures:
                        assert any(p-x in totals for p in [4,8,16,32,64,128] for x in y)
    for i in range(1,9):assert hit(*path(W,i),E)
    print('Cost checks passed')

def d(i):
    return min(i%7,(-i)%7)

from ctypes import CDLL,c_int
cycle=CDLL('./cycles.so').cycle
from regions import ts
counts=[0,0,0,0]
def check(v,n,k=None,p=None):
    t=v*5
    counts[0]+=1
    def addr(i,x):
        if i==n and k!=None:return n+x//7,x%7
        return i,x
    chain=[((i,t[i] if i else 0),addr(i+1,p if k!=None and i+1==n else 0)) for i in range(n)]
    if k!=None:chain.extend([((n,x),(n+1,y)) for x,y in ts[k]])
    def bad(links):
        pairs=[tuple(sorted((a,b))) for (a,x),(b,y) in links if k==None or max(a,b)<n]
        if len(set(pairs))!=len(pairs):return True
        if len(set(sum(links,())))!=2*len(links):return True
        data=[7*(i+1)+x for edge in links for i,x in edge]
        assert all(0<=i<84 for i in data)
        return cycle(len(links),(c_int*len(data))(*data))
    def land(a):
        for i in range(a+1,n+1):
            if i-a>8:break
            special=i==n and k!=None
            if not special and i==a+1:continue
            for x in ps[k] if special else range(1,7):
                if special and x==p or i<n and x==t[i]:continue
                y=turn[k][p,x] if special else C[d(x)]
                if not hit(*[C[z] for z in t[a:i]],y):
                    yield addr(i,x)
    traps=[]
    for x,y in combinations(land(0),2):
        links=[((0,t[0]),x),((0,7-t[0]),y)]
        if not bad(chain+links):traps.append(links)
    assert not (n==1 and traps)
    a=(1,2*t[1])
    for z in traps:
        counts[1]+=1
        links=chain+z
        for u in land(1):
            counts[2]+=1
            if not bad(links+[(a,u)]):print('OLD',v,n,k,p,z,u,flush=True);return False
        for other in traps:
            counts[3]+=1
            extra=[(((-1,b)),q) for (_,b),q in other]
            if not bad(links+[(a,(-1,0))]+extra):print('NEW',v,n,k,p,z,extra,flush=True);return False
    return True
if __name__=='__main__':
 arithmetic()
 for v in R:
    for n in range(1,10):assert check(v,n)
 for n in range(1,10):
    v=next(v for v in R if (v*4)[:n]==(W*4)[:n][::-1])
    for k,r in enumerate(ps):
        for p in r:
            if usable(k,p):assert check(v,n,k,p)
 print('All return and switch tests passed')
 print('Suffixes, surviving pairs, old tests, fresh tests',counts)
