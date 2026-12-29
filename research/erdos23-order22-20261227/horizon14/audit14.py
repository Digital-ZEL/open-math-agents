"""Independent verification by scanning every subset and comparing adjacency sequences."""
import json,sys
from pathlib import Path as P
from brute import beats,options
from collections import Counter
if not __debug__:raise RuntimeError
def verify(data,kept,dead,children):
 seen=set()
 previous={int(m) for n,m,*_ in map(str.split,dead.read_text().splitlines()) if n=='14'}
 roots=set(map(int,kept.read_text().split()))
 retained=Counter(int(s)%2**55 for s in children.open())
 assert len(roots)==94641 and len(previous)==454 and set(retained)==roots-previous
 total=Counter()
 for m,count,rows in data:
  assert m not in seen and count>0 and retained[m]==count
  seen.add(m)
  hints={(k,v):s for k,v,s in rows}
  assert len(hints)==len(rows)
  def visit(v,k):
   total['subsets']+=2**k
   for w in options(v,k):
    total['eligible']+=1
    if w==v and v.bit_count()+(14-k)**2//4<18:
     total['empty']+=1
    elif w.bit_count()>28 or (k==13 and w.bit_count()<18):
     total['range']+=1
    else:
     hint=hints.pop((k,w))
     if hint is None:
      assert k<13
      total['descent']+=1
      visit(w,k+1)
     else:
      assert beats(w,hint,k+1)
      total['permutation']+=1
  visit(m,11)
  assert not hints
 assert total['eligible']==sum(total[k] for k in ('empty','range','descent','permutation'))
 return dict(selected=len(seen),excluded=len(previous|seen),remaining=len(roots-previous-seen),audit=dict(total))
if __name__=='__main__':
 print(json.dumps(verify(json.loads(P(sys.argv.pop(1)).read_text())+json.loads(P(sys.argv.pop(1)).read_text())+json.loads(P('cases.json').read_text()),*map(P,sys.argv[1:])),indent=2))
