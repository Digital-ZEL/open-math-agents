from brute import check,masks,options
from improve import better,swaps
from pathlib import Path
import sys
base=Path(sys.argv[1])
parents=set(map(int,(base/'parents.out').read_text().split()))
roots=set(map(int,(base/'roots.out').read_text().split()))
leaves=masks([base/'extra.out',sys.argv[2]])
assert len(roots)==64 and len(parents)==2318 and len(leaves)==66072
assert {p%2**55 for p in parents}==roots and {m%2**66 for m in leaves}<=parents
def hints(r,k,dom,kept):
 if len(sys.argv)>3:
  return (Path(sys.argv[3])/f'{r}.{k}').read_text().split()
 return [f'{c}|{swaps(better(c,k+1))}' for p in dom for c in options(p,k)
         if c not in kept and (k==11 or 18<=c.bit_count()<=27)]
for r in sorted(roots):
 ps=sorted(p for p in parents if p%2**55==r)
 check(leaves,r,ps,hints(r,11,[r],parents),hints(r,12,ps,leaves))
