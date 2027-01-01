"""Match every three-edge record to the Lean data using two isomorphism tests."""
from classify import *
from ast import literal_eval
import re
if not __debug__:raise SystemExit('assertions required')
def iso(a,b):
    if len(a)!=len(b):return False
    f={}
    def rec():
        if len(f)==len(a):return True
        x=max(set(range(len(a)))-f.keys(),key=lambda v:(len(set(a[v])&f.keys()),len(a[v])))
        for y in set(range(len(b)))-set(f.values()):
            if (x<3)!=(y<3) or len(a[x])!=len(b[y]):continue
            if any((i in a[x])!=(j in b[y]) for i,j in f.items()):continue
            f[x]=y
            if rec():return True
            del f[x]
        return False
    return rec()
s=Path('Catalog.lean').read_text()
data=literal_eval('['+s.split(':= [',1)[1].split('def adj',1)[0].strip())
seen=Counter()
for r in Path('keys').read_text().splitlines():
    if not r.startswith('K '):continue
    a,L=decode(r)
    seq=sorted(L)+sorted(set(range(len(a)))-L)
    normal=[{seq.index(x) for x in a[y]} for y in seq]
    assert len(L)==3 and sum(len(a[i]) for i in L)==3
    i,=[i for i,(b,_,_) in enumerate(data) if iso(normal,b)]
    assert canonical(a,L)==tuple(map(tuple,data[i][0]))
    seen[i]+=1
assert len(data)==len(seen)==7 and sum(seen.values())==36
for i,(a,seq,mins) in enumerate(data):
    assert not possible(a)
    assert sorted(seq)==list(range(3,len(a)))
    assert max(len(set.union(*(set(a[v]) for v in seq[:j]))-set(seq[:j])) for j in range(1,len(seq)+1))<=6
    for (x,y),d in zip(combinations(range(3),2),mins):
        assert [k for k in range(len(a)) if path(a,x,y,k,{x})]==list(range(d,len(a)-1))
    print(i+1,len(seq),seen[i],mins)
