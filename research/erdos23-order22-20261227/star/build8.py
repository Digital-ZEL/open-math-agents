from pathlib import Path
from itertools import combinations
import ast
def bit(i,j):
 i,j=max(i,j),min(i,j)
 return 1<<(i*(i-1)//2+j)
def better(m):
 A=[[int(i!=j and bool(m&bit(i,j))) for j in range(8)] for i in range(8)]
 def visit(p,rest):
  for v in rest:
   for j,w in enumerate(p):
    if A[v][w]>A[len(p)][j]:
     return p+[v]+[u for u in rest if u!=v]
    if A[v][w]<A[len(p)][j]:break
   else:
    if (result:=visit(p+[v],[u for u in rest if u!=v])):return result
 return visit([],list(range(8)))
def swaps(p):
 a=list(range(8)); out=''
 for i,x in enumerate(p):
  if a[i]!=x:
   j=a.index(x)
   a[i],a[j]=a[j],a[i]
   out+=str(i)+str(j)
 assert a==p
 return out
parents=ast.literal_eval(Path('SevenMoves.lean').read_text().split('def expected : List Nat := ')[1])
reject=[]; good=[]
for old in parents:
 for row in range(128):
  if any(old&bit(i,j) for i,j in combinations(range(7),2) if row>>i&1 and row>>j&1):continue
  m=old|(row<<21)
  p=better(m)
  if p:reject.append(str(m)+':'+swaps(p))
  else:good.append(m)
print('depth eight',len(good),len(reject))
Path('Hints8.lean').write_text('def raw8 : String := "'+' '.join(reject)+'"\n')
Path('eight.txt').write_text(str(sorted(good))+'\n')
