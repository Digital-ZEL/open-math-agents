"""Use forward indexing only for states on prefixes still unmatched at the old budget."""
import json,sys
from math import isqrt
from bounded import audit,earlier,f,prefix
from collections import Counter

def extend(src,last,old,d,out):
    data=list(map(json.loads,open(src)))
    assert d>old
    unresolved={x for x,c,w in data if c>old}
    seen={z:None for x in unresolved for z in prefix(x,d)}
    print(len(unresolved),'unresolved,',len(seen),'distinct prefix states',flush=True)
    updates={}
    for q in range(1,isqrt(last)+1,2):
        for x in range((q+2)**2-1,q*q-1,-1):
            if x in unresolved:
                best=d+1; witness=None
                for i,z in enumerate(prefix(x,d)):
                    if i>=best:break
                    if seen[z] is None:continue
                    j,y=seen[z]
                    if j<best:
                        best=max(i,j)
                        witness=[y,i,j,z]
                assert best>old
                updates[x]=[best,witness]
            for j,z in enumerate(prefix(x,d)):
                if z in seen and (seen[z] is None or j<seen[z][0]):seen[z]=(j,x)
    assert set(updates)==unresolved
    count=Counter()
    with open(out,'w') as fobj:
        for x,c,w in data:
            if x in updates:c,w=updates[x]
            audit(x,(c,w),d)
            count[c]+=1
            print(json.dumps([x,c,w],separators=(',',':')),file=fobj)
    print(sorted(count.items()))
if __name__=='__main__':
    extend(sys.argv[1],*map(int,sys.argv[2:5]),sys.argv[5])
