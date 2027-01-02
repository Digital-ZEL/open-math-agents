"""Complete the neighborhoods in order. A repeated pair of neighbors forces C4."""
from itertools import combinations
def search(n):
 adj=[set() for _ in range(n)]
 def extend(i):
  if i==n:return 1
  choices=[j for j in range(i+1,n) if all(not(adj[k]&adj[j]) for k in adj[i])]
  count=0
  for size in range(max(0,3-len(adj[i])),min((n-1)//2-len(adj[i]),len(choices))+1):
   for new in combinations(choices,size):
    if any(adj[x]&adj[y] for x,y in combinations(new,2)):continue
    if any(len(adj[x])>=(n-1)//2 for x in new):continue
    for j in new:
     adj[i].add(j)
     adj[j].add(i)
    count+=extend(i+1)
    for j in new:
     adj[i].remove(j)
     adj[j].remove(i)
  return count
 return extend(0)
if __name__=='__main__':
 for n in range(1,10):print(n,search(n),flush=True)
