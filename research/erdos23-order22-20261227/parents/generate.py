from pathlib import Path
import sys
from collections import Counter
if not __debug__:raise RuntimeError
def read(p):return Path(p).read_text().splitlines()
expected={int(v[0]):list(map(int,v[1:])) for line in read(sys.argv[1]) if (v:=line.split())}
known={int(l.split()[3]) for l in read(sys.argv[2])}
data={}
for line in read('proposals.out'):
 g,stage,*a=line.split()
 assert len(g)==14 and g[0]=='L' and all(63<=ord(c)<=126 for c in g[1:])
 m=int(''.join(f'{ord(x)-63:06b}' for x in g[1:])[::-1],2)
 assert m not in data and stage==('2' if m in known else '0')
 cuts=[(int(s[1:]),int(w)) for s,w in zip(a[::2],a[1::2],strict=True) if s[0]=='S']
 assert len(cuts)*2==len(a) and cuts and all(0<s<8192 and w>0 for s,w in cuts)
 assert len(dict(cuts))==len(cuts)
 adj=[0]*13
 for i in range(13):
  for j in range(i):
   if (m>>(i*(i-1)//2+j))&1:adj[i]|=1<<j;adj[j]|=1<<i
 maxima=[]
 def extend(t,avail,blocked):
  if not avail|blocked:maxima.append(t);return
  while avail:
   bit=avail&-avail;avail-=bit
   excluded=adj[bit.bit_length()-1]
   extend(t|bit,avail&~excluded,blocked&~excluded)
   blocked|=bit
 extend(0,8191,0)
 code=sum(x<<(13*i) for i,x in enumerate(adj))
 data[m]=f'({m}, ⟨{code}, {cuts}, {sorted(maxima)}⟩)'
assert len(data)==3045 and len(known)==87 and known<=data.keys()
counts=Counter(m%(1<<66) for m in data)
hits=Counter(m%(1<<66) for m in known)
assert len(counts)==79 and {b:[n,hits[b],n-hits[b]] for b,n in counts.items()}==expected
keys=sorted(data)
Path('masks.actual').write_text(''.join(f'{m}\n' for m in keys))
for i,start in enumerate(range(0,len(keys),96)):
 name=f'Group{i:02}'
 part=keys[start:start+96]
 Path(name+'.lean').write_text(f'''import Aligned
namespace {name}
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def rows : List (Nat × Core13.Row) := [
'''+',\n'.join(data[m] for m in part)+''']
theorem checked : rows.all Aligned.valid = true := by decide +kernel
'''+f'end {name}\n')
