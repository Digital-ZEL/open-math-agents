from pathlib import Path
from ast import literal_eval
import sys,hashlib
if not __debug__:raise RuntimeError
source=Path(sys.argv[1])
assert hashlib.sha256(source.read_bytes()).hexdigest()=='46a35443bfbd3a722dd0549e9f74e6c56ae407a859cd55b43b52a1c55ff25cdf'
rows=[literal_eval(s[1:s.index('⟩')]) for s in source.read_text().splitlines() if s.startswith('⟨')]
keys=set()
result=[]
for i,line in enumerate(Path(sys.argv[2]).read_text().splitlines()):
 j,a,b,m,*p=map(int,line.split())
 assert i==j and sorted(p)==list(range(13))
 assert m<1<<78 and m%(1<<55)==a and m%(1<<66)==b and m not in keys
 keys.add(m)
 g,cuts,maxes=rows[i]
 def move(x):return sum(((x>>y)&1)<<k for k,y in enumerate(p))
 h=sum(move(g>>(13*y))<<(13*k) for k,y in enumerate(p))
 def agrees(mask):
  return all((h>>(13*x+y)&1)==(0 if x==y else mask>>(max(x,y)*(max(x,y)-1)//2+min(x,y))&1) for x in range(13) for y in range(13))
 assert agrees(m) and not agrees(m^1)
 result.append(f'({m}, ⟨{h}, {[(move(s),w) for s,w in cuts]}, {[move(x) for x in maxes]}⟩)')
assert len(keys)==len(rows)==87
Path('Aligned.lean').write_text(Path('template.txt').read_text().replace('TABLE',',\n'.join(result)))
