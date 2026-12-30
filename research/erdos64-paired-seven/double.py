from regions import usable,ps,turn as matrices
from suffix.verify import (P,D,product,permutations,steps,exits,turn,miss,returns,ports,forbidden)

def permit(types):
    if len(types)==9:return any(types)
    return len(types)<5 or all(any((types+types)[i:i+5]) for i in range(len(types)))

def targets2(t,cost):
    for n in range(1,9):
        for w in product(steps,repeat=n-1):
            types=(t,)+tuple(map(steps.get,w))+(0,)
            if not permit(types):continue
            for k,d in enumerate(matrices):
                for (p,q),z in d.items():
                    if not usable(k,p):continue
                    if miss((cost,)+w+(z,)):yield w,k,p,q

def cases():
    for t,entry in [(P,0),(D,1),(D,3),(D,4)]:
        for u,v in permutations(exits(t,entry)):
            for w,k,p,q in targets2(t,turn(t,entry,v)):
                for x in ps[k]:
                    if x in (p,q):continue
                    if miss((turn(t,entry,u),)+w+(matrices[k][p,x],)) and miss((turn(t,u,v),matrices[k][x,q])):
                        yield 'same',t,entry,u,v,w,k,p,q,x
                for s,a,x,y in returns(t,turn(t,entry,u)):
                    j=len(s)
                    if j>=len(w) or s!=w[:j]:continue
                    if not permit((t,)+tuple(map(steps.get,w[j:]))+(0,)):continue
                    for r in ports[a]:
                        if r in (x,y) or x not in exits(a,r) or turn(a,r,x)!=w[j]:continue
                        if miss((turn(t,u,v),turn(a,r,y))+w[j+1:]+(matrices[k][p,q],)):
                            yield 'diff',t,entry,u,v,w,k,p,q,(j,a,x,y,r)


def retry_pair():
    rows=set(cases())
    expected=set()
    for p,a,b in [(4,6,10),(5,3,13),(11,3,13),(12,6,10)]:
        for u,v in permutations([1,6]):
            for q,x in permutations([a,b]):
                expected.add(('same',P,0,u,v,((2,7),),2,p,q,x))
                def port(i):return divmod(i,7)
                links=[((0,0),(1,0)),((0,2),(1,2)),(port(p),(2,1)),
                       ((2,0),(3,0)),(port(q),(3,v)),(port(x),(3,u))]
                for z in ps[2]:
                    assert forbidden(dict.fromkeys(range(4),P),links+[((2,2),port(z))])
    assert rows==expected
    print(len(rows),'ordered returns, all local switches excluded')
if __name__=='__main__':
    retry_pair()
