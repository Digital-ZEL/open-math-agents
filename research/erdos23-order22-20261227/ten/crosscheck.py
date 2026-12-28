"""Compare canonical masks with multiplicities, not just their counts."""
from pathlib import Path
import hashlib
if not __debug__: raise RuntimeError
def read(p):return list(map(int,Path(p).read_text().split()))
for n in (13,14):
 canonical=read(f'eleven{n}.actual')
 by_parent=sorted(read(f'direct{n}.actual'))
 assert by_parent==canonical and len(set(by_parent))==len(canonical)
 assert sorted(by_parent[1:]+by_parent[1:2])!=canonical
 dead=sorted(set(read(f'remaining{n}.txt'))-{m%(1<<45) for m in by_parent})
 assert dead==read(f'dead{n}.actual')
 print(n,len(canonical),len(dead),hashlib.sha256(Path(f'eleven{n}.actual').read_bytes()).hexdigest())
