from pathlib import Path as P
from ast import literal_eval
import sys
if not __debug__:raise RuntimeError('Enable assertions')
root=P(sys.argv[1])
db={}
for n in (13,14):
 for line,row in zip(P('weights'+str(n)).read_text().splitlines(),P('rows'+str(n)).read_text().splitlines(),strict=True):
    g=line.split()[0]
    a,cuts,_=literal_eval(row[1:-1])
    db[g]=(a,cuts)
count=repeats=0
for f in ['families.txt','extra.txt']:
 for line in (root/f).read_text().splitlines():
    g,*nums=line.split()
    n=ord(g[0])-63
    a,cuts=db[g]
    J=list(map(int,nums))
    assert len(J)==21-n
    assert all(0<=j<2**n and all(not ((a>>(i*n))&j) for i in range(n) if j>>i&1) for j in J)
    def cost(s):
        loss=sum(((a>>(i*n))&(s if (s>>i)&1 else 2**n-1-s)).bit_count() for i in range(n))
        return loss+2*sum(min((j&s).bit_count(),1+(j&~s).bit_count()) for j in J)
    assert min(cost(s) for s,w in cuts)<=34
    repeats+=int(len(set(J))<len(J))
    count+=1
assert count==744
print('Families checked',count,'with repeats',repeats)
