from pathlib import Path
from itertools import combinations
import ast
def bit(i,j):
 i,j=max(i,j),min(i,j)
 return 1<<(i*(i-1)//2+j)
def better(m):
 A=[[int(i!=j and bool(m&bit(i,j))) for j in range(10)] for i in range(10)]
 def visit(p,rest):
  for v in rest:
   for j,w in enumerate(p):
    if A[v][w]>A[len(p)][j]:
     return p+[v]+[u for u in rest if u!=v]
    if A[v][w]<A[len(p)][j]:break
   else:
    if (result:=visit(p+[v],[u for u in rest if u!=v])):return result
 return visit([],list(range(10)))
def swaps(p):
 a=list(range(10)); out=''
 for i,x in enumerate(p):
  if a[i]!=x:
   j=a.index(x)
   a[i],a[j]=a[j],a[i]
   out+=str(i)+str(j)
 assert a==p
 return out
def load(n):
 return ast.literal_eval(Path('dead'+str(n)+'.txt').read_text())
moves=[]
for old in sorted(set(load(13)+load(14))):
 for row in range(512):
  if any(old&bit(i,j) for i,j in combinations(range(9),2) if row>>i&1 and row>>j&1):continue
  m=old|(row<<36)
  p=better(m)
  if p:moves.append(str(m)+':'+swaps(p))
Path('Stops.lean').write_text('def rawStops : String := "'+' '.join(moves)+'"\n'+''.join('def parents'+str(n)+' : List Nat := '+str(load(n))+'\n' for n in (13,14)))
print('moves',len(moves))
