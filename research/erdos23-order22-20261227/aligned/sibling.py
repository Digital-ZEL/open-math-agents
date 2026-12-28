from pathlib import Path
from itertools import combinations
import ast
def bit(i,j):
 i,j=max(i,j),min(i,j)
 return 1<<(i*(i-1)//2+j)
def better(m):
 A=[[int(i!=j and bool(m&bit(i,j))) for j in range(13)] for i in range(13)]
 def visit(p,rest):
  for v in rest:
   for j,w in enumerate(p):
    if A[v][w]>A[len(p)][j]:
     return p+[v]+[u for u in rest if u!=v]
    if A[v][w]<A[len(p)][j]:break
   else:
    if (result:=visit(p+[v],[u for u in rest if u!=v])):return result
 return visit([],list(range(13)))
def swaps(p):
 a=list(range(13)); out=''
 for i,x in enumerate(p):
  if a[i]!=x:
   j=a.index(x)
   a[i],a[j]=a[j],a[i]
   out+=chr(48+i)+chr(48+j)
 assert a==p
 return out
if not __debug__:raise RuntimeError
parent=17880717138638341195
moves=[]
for row in range(4096):
 if any(parent&bit(i,j) for i,j in combinations(range(12),2) if row>>i&1 and row>>j&1):continue
 m=parent|(row<<66)
 p=better(m)
 if p:moves.append(str(m)+'|'+swaps(p))
Path('sibling.moves').write_text(' '.join(moves))
out=[]
for line in Path('four.out').read_text().splitlines():
 g,stage,*a=line.split()
 m=int(''.join(f'{ord(x)-63:06b}' for x in g[1:])[::-1],2)
 assert m%(1<<66)==parent
 if int(stage)==2:
  assert m==76756336063770373063755
  continue
 assert stage=='0'
 cuts=[(int(s[1:]),int(w)) for s,w in zip(a[::2],a[1::2],strict=True)]
 out.append(f'({m},{cuts})')
assert len(out)==3
Path('Sibling.lean').write_text(Path('sibling.txt').read_text().replace('CUTS',','.join(out)))
