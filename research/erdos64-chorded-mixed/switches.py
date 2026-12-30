"""Direct enumeration with every landing port tried, including both terminal orientations."""
from graph import P,D,exits as ex,ports as base, turn as original
from verify import T,M,X
B=-1
ports={**base,B:T}
def exits(t,x):
    return [y for y in T if y!=x and M[x,y] in X] if t==B else ex(t,x)
def turn(t,x,y):return M[x,y] if t==B else original(t,x,y)

from regions import turn as pair_turn
from functools import cache
from regions import ps,ts,usable
from itertools import product
from collections import Counter
from ctypes import CDLL,c_int
cycle=CDLL('./mixed.so').cycle
record=Counter()
@cache
def extend(bits,w):
    result=0
    for i in w:result |= bits<<i
    return result

powers=sum(1<<n for n in [4,8,16,32,64,128])

def audit(chain,phase):
    # oldest first. Each row is type, entry, exit. Terminal will have index n.
    n=len(chain)
    def label(j,x):
        # Reserve rim 0 for the second half of a possible initial J.
        return (j+1)*9+x if j or chain[0][0]<2 or x<7 else x-7
    mask=sum(1<<(i+1) for i,(t,x,y) in enumerate(chain) if t==B)
    edges=[]
    bare=set()
    for i,(t,x,y) in enumerate(chain):
        if i:edges.append((label(i,x),label(i-1,chain[i-1][2])))
        if t==B:edges.append((label(i,0),label(i,4)))
        if t==D:edges.append((label(i,0),label(i,2)))
        if t==P:bare.add(i+1)
        if t>=2:edges.extend((label(0,a),label(0,b+7)) for a,b in ts[t-2])
    def blocked(links,bs):
        data=sum(links,())
        assert all(0<=v<108 for v in data)
        if len(set(data))<len(data):return True
        singles={i for i in range(12) if (9*i,9*i+4) in links}
        multi=[tuple(sorted([i//9,j//9])) for i,j in links if i//9!=j//9 and (i//9 in singles or j//9 in singles)]
        if any(multi.count(e)>2 for e in multi):return True
        pairs=[tuple(sorted([x//9,y//9])) for x,y in links if x//9 in bs and y//9 in bs]
        if len(set(pairs))!=len(pairs):return True
        extra=sum(1<<i for i in (n+1,n+2) if (9*i,9*i+4) in links)
        return cycle(mask|extra,len(links),(c_int*len(data))(*data))
    def places(last):
        for i,(t,x,y) in enumerate(chain[:last]):
            for z in (ports[t] if t<2 else ps[t-2]):
                if z!=x and z!=y:yield label(i,z)
    def returns(t,x,y,out):
        # During the retry the last region has changed its exit.
        bits=extend(1,turn(t,x,y))
        for i in reversed(range(n)):
            a,b,c=chain[i]
            if i==n-1:c=out
            for z in ports[a] if a<2 else ps[a-2]:
                if z in (b,c):continue
                costs=turn(a,c,z) if a<2 else pair_turn[a-2][c,z]
                if not extend(bits,costs)&powers:yield label(i,z)
            if i:bits=extend(bits,turn(a,b,c))
    def traps(j,out):
        for t,x in [(P,0),(D,1),(D,3),(D,4)]+[(B,x) for x in [1,2,5,6]]:
            a,b=(phase,7-phase) if t==P else exits(t,x)
            bs={j+1} if t==P else set()
            conn=[(label(n-1,out),label(j,x))]
            if t==B:conn.append((label(j,0),label(j,4)))
            if t==D:conn.append((label(j,0),label(j,2)))
            for u in returns(t,x,a,out):
                left=conn+[(label(j,a),u)]
                if blocked(edges+left,bare|bs):continue
                for v in returns(t,x,b,out):
                    full=left+[(label(j,b),v)]
                    if not blocked(edges+full,bare|bs):yield full,bs,t
    record['chains']+=1
    for l,bs,t in traps(n,chain[-1][2]):
        record['pairs']+=1
        assert n>=2
        a,x,y=chain[-1]
        z=2*x if a==P else next(i for i in exits(a,x) if i!=y)
        u=label(n-1,z)
        if u in sum(l,()):
            assert (a,x,t)==(B,6,P)
            j=next(v for v,w in l if w==u)
            assert j%9 in (1,6)
            other=label(n,2*(j%9)%7)
            for v in places(n):
                assert blocked(edges+l+[(other,v)],bare|bs)
            continue
        for v in list(places(n-1))+[label(n,i) for i in ports[t]]:
            assert blocked(edges+l+[(u,v)],bare|bs)
        for r,rs,_ in traps(n+1,z):
            assert blocked(edges+l+r,bare|bs|rs)
def run():
    for n in range(1,10):
        starts=[(P,0,i) for i in range(3)]
        if n<=5:starts.extend((D,y,0) for y in (1,3,4))
        if n<=9:starts.extend((B,y,0) for y in [1,2,5,6])
        starts.extend((k+2,y,0) for k,r in enumerate(ps) for y in r if usable(k,y))
        for t,out,start in starts:
            opts=[None]+([(D,x,y) for x in (1,3,4) for y in exits(D,x)] if n<=5 else [])
            if n<=4:opts.extend((B,x,y) for x in [1,2,5,6] for y in exits(B,x))
            for w in product(opts,repeat=n-1):
                chain=[(t,None,out)]
                j=start
                for pair in w:
                    if pair is None:
                        chain.append((P,[1,2,1][j],0));j=(j+1)%3
                    else:
                        chain.append(pair);j=0
                audit(chain,[1,2,1][j])
        print(n,record,flush=True)
if __name__=="__main__":
    run()
    assert record==Counter(chains=258891,pairs=19328)


