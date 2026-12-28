"""Locate each historical row in the order-13 tree and certify the permutation."""
import re,sys,subprocess
from pathlib import Path
if not __debug__:raise RuntimeError
V=set(range(13))
def locate(code):
 def edge(x,y):return (code>>(13*x+y))&1
 def visit(order,rest):
  if not rest:return (),order
  rows={x:tuple(edge(x,y) for y in order) for x in rest}
  best=max(rows.values())
  choices={code>>(13*x)&8191:x for x,r in rows.items() if r==best}
  tail,p=max(visit(order+[x],rest-{x}) for x in choices.values())
  return best+tail,p
 bits,p=visit([],V)
 m=sum(b<<i for i,b in enumerate(bits))
 def ok(mask):
  return set(p)==V and all(edge(p[i],p[j])==(0 if i==j else mask>>(max(i,j)*(max(i,j)-1)//2+min(i,j))&1) for i in V for j in V)
 assert ok(m) and not ok(m^1)
 return m,p
def decode(g):
 assert len(g)==14 and g[0]==76
 return sum((((g[1+i//6]-63)>>(5-i%6))&1)<<i for i in range(78))
codes=list(map(int,re.findall(r'^⟨(\d+),',Path(sys.argv[1]).read_text(),re.M)))
assert len(codes)==87
rows=[locate(c) for c in codes]
parents=sorted({m%(1<<66) for m,p in rows})
assert set(parents)<=set(map(int,Path('kept12-13.actual').read_text().split()))
output=subprocess.check_output(['./terminal'],input=''.join(f'{m}\n' for m in parents).encode())
found=set(map(decode,output.splitlines()))
assert len({m for m,p in rows})==87 and all(m in found for m,p in rows)
for i,(m,p) in enumerate(rows):print(i,m%(1<<55),m%(1<<66),m,*p)
