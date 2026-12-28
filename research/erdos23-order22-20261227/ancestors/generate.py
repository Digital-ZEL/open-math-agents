from pathlib import Path
import sys
from collections import Counter
if not __debug__:raise RuntimeError
def read(p):return Path(p).read_text().splitlines()
data={}
for line in read('extra.out'):
 g,stage,*a=line.split()
 assert len(g)==14 and g[0]=='L' and all(63<=ord(c)<=126 for c in g[1:])
 m=int(''.join(f'{ord(x)-63:06b}' for x in g[1:])[::-1],2)
 assert m not in data and stage=='0'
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
 assert len(maxima)<256 and len(cuts)<256 and all(w<1<<32 for _,w in cuts)
 z=m+(code<<78)+(len(cuts)<<247)+(len(maxima)<<255)
 z+=sum((v+(w<<13))<<(263+45*i) for i,(v,w) in enumerate(cuts))
 z+=sum(t<<(263+45*len(cuts)+13*i) for i,t in enumerate(sorted(maxima)))
 data[m]=str(z)
assert len(data)==63027
keys=sorted(data)
for i,start in enumerate(range(0,len(keys),192)):
 name=f'Batch{i:03}'
 part=keys[start:start+192]
 Path(name+'.lean').write_text(f'''import Compact64
namespace {name}
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def packed : List Nat := [
'''+',\n'.join(data[m] for m in part)+''']
def rows := packed.map Compact64.unpack
theorem checked : rows.all Aligned.valid = true := by decide +kernel
'''+f'end {name}\n')
