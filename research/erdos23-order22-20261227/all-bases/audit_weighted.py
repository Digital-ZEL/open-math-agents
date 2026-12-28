from pathlib import Path as P
import sys,hashlib,json
from collections import Counter
from weighted_cut import weighted_cut
def audit(path):
 margins=Counter();sizes=Counter();maxes=terms=0
 seen=set()
 for l in P(path).read_text().splitlines():
    k,t,*p=l.split()
    assert k not in seen and t in ('0','2') and len(p)%2==0
    seen.add(k)
    assert all(v.startswith('S') for v in p[::2])
    cuts=[[int(s[1:]),int(w)] for s,w in zip(p[::2],p[1::2])]
    r=weighted_cut(k,cuts)
    if r['status']!='pass':raise ValueError((k,r))
    margins[r['minimum_margin']]+=1
    sizes[r['edges']]+=1
    maxes+=r['maximal_sets'];terms+=len(cuts)
 assert seen
 return dict(records=len(seen),edge_counts=dict(sorted(sizes.items())),minimum_margin=min(margins),unit_margins=margins[1],inequalities=maxes,terms=terms,sha256=hashlib.sha256(P(path).read_bytes()).hexdigest())
if __name__=='__main__':
 if not __debug__:raise RuntimeError
 for p in sys.argv[1:]:print(json.dumps(audit(p)),flush=True)
