"""Prepare a batch from public sources. Only write into an empty directory."""
import json,sys
from pathlib import Path
from brute import masks,options
from improve import better,swaps
if not __debug__:raise RuntimeError
def make(base,prior,target,roots):
 assert roots and len(set(roots))==len(roots)
 assert set(roots)<=set(map(int,(base/'roots.out').read_text().split()))
 sources=[base/'extra.out',prior]
 parents=set(map(int,(base/'parents.out').read_text().split()))
 leaves=masks(sources)
 def hints(k,dom,keep):
  out=[]
  for p in dom:
   for c in options(p,k):
    if c in keep or (k==12 and not 18<=c.bit_count()<=27):continue
    perm=better(c,k+1)
    if not perm:raise ValueError(f'uncovered candidate {c}')
    out.append(f'{c}|{swaps(perm)}')
  return out
 data={}
 for r in roots:
  ps=sorted(p for p in parents if p%2**55==r)
  data[r]=[ps,hints(11,[r],parents),hints(12,ps,leaves)]
 def root(l):
  return int(''.join(f'{ord(x)-63:06b}' for x in l.split()[0][1:])[::-1],2)%2**55
 lines=[l for p in sources for l in p.read_text().splitlines() if root(l) in data]
 target.mkdir(exist_ok=False)
 (target/'selected.out').write_text('\n'.join(lines)+'\n')
 (target/'moves.json').write_text(json.dumps(data,indent=1)+'\n')
if __name__=='__main__':make(*map(Path,sys.argv[1:4]),list(map(int,sys.argv[4:])))
