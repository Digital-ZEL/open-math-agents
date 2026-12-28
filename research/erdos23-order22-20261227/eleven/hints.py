from pathlib import Path
from itertools import combinations
import ast
def bit(i,j):
 i,j=max(i,j),min(i,j)
 return 1<<(i*(i-1)//2+j)
def better(m):
 A=[[int(i!=j and bool(m&bit(i,j))) for j in range(11)] for i in range(11)]
 def visit(p,rest):
  for v in rest:
   for j,w in enumerate(p):
    if A[v][w]>A[len(p)][j]:
     return p+[v]+[u for u in rest if u!=v]
    if A[v][w]<A[len(p)][j]:break
   else:
    if (result:=visit(p+[v],[u for u in rest if u!=v])):return result
 return visit([],list(range(11)))
def swaps(p):
 a=list(range(11)); out=''
 for i,x in enumerate(p):
  if a[i]!=x:
   j=a.index(x)
   a[i],a[j]=a[j],a[i]
   out+=chr(48+i)+chr(48+j)
 assert a==p
 return out
def load(n):
 return list(map(int,Path(f"../ten/dead{n}.txt").read_text().split()))
def make(old):
 moves=[]
 for row in range(1024):
  if any(old&bit(i,j) for i,j in combinations(range(10),2) if row>>i&1 and row>>j&1):continue
  m=old|(row<<45)
  p=better(m)
  if p:moves.append(str(m)+'|'+swaps(p))
 return moves
if __name__=='__main__':
 import sys
 from concurrent.futures import ProcessPoolExecutor
 with ProcessPoolExecutor(max_workers=int(sys.argv[1])) as pool:
  moves=[x for L in pool.map(make,sorted(set(load(13)+load(14))),chunksize=4) for x in L]
 Path('all.moves').write_text(' '.join(moves))
 print('moves',len(moves))
