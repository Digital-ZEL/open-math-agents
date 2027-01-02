"""All labelled graphs through order seven, testing the minimum-degree condition."""
from itertools import combinations
if not __debug__: raise ValueError
def scan(n):
 pairs=list(combinations(range(n),2))
 adj=[0]*n
 eligible=0
 for t in range(1<<len(pairs)):
  if t:
   i,j=pairs[(t&-t).bit_length()-1]
   adj[i]^=1<<j
   adj[j]^=1<<i
  if not adj or min(map(int.bit_count,adj))<3:continue
  eligible+=1
  for i,j in pairs:
   w=adj[i]&adj[j]
   if w.bit_count()<2:continue
   a=(w&-w).bit_length()-1
   b=w.bit_length()-1
   assert len({i,a,j,b})==4
   assert all(adj[x]>>y&1 for x,y in [(i,a),(a,j),(j,b),(b,i)])
   break
  else:raise ValueError((t,n,adj))
 return eligible
if __name__=='__main__':
 print([scan(n) for n in range(1,8)])
if __name__=='__main__':
 vertices=list(combinations(range(5),2))
 neighbors=[{j for j,b in enumerate(vertices) if not set(a)&set(b)} for a in vertices]
 assert all(len(s)==3 for s in neighbors)
 assert all(len(x&y)<=1 for x,y in combinations(neighbors,2))
 def cycle(p):
  if len(p)==8:return p if p[0] in neighbors[p[-1]] else None
  for v in sorted(neighbors[p[-1]]-set(p)):
   found=cycle(p+[v])
   if found:return found
 c=cycle([0])
 assert c and len(set(c))==8
 print([vertices[i] for i in c])
