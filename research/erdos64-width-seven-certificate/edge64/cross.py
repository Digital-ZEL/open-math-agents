"""Independent set-based replay of the stream. A permutation maps destination labels to raw labels."""
from pathlib import Path
import json
if not __debug__:raise RuntimeError
def unpack(row):
 live=set();edges=set();bans=set();n=0
 for t in row:
  if t in (0,1):
   if t:live.add(n)
   n+=1
  else:
   j=t-(130 if t>=130 else 4)
   assert 0<=j<n-1
   dst=bans if t>=130 else edges
   assert (j,n-1) not in dst
   dst.add((j,n-1))
 return n,live,edges,bans
def pair(x,y):
 assert x!=y
 return tuple(sorted((x,y)))
def fields(line):return list(map(int,line.split()))
src=iter(Path('edge64/stream.txt').read_text().splitlines())
current=[[]];stats=[]
for layer in range(6):
 n,m=fields(next(src))
 assert len(current)==n
 children=[fields(next(src)) for _ in range(m)]
 assert len({tuple(c) for c in children})==m
 seen=set();paths=links=0
 for parent in current:
  head,*parts=next(src).split('|')
  assert fields(head)==parent
  size,active,edges,bans=unpack(parent)
  live=sorted(active)
  while parts[0]:
   p,b,s,f,k,*both=fields(parts.pop(0))
   assert p in active or p==size
   assert 0<=k<m and 0<=s<=len(live) and 0<=b<2**len(live) and 0<=f<=3
   start=size+(p==size);total=start+f
   perm,inv=both[:total],both[total:]
   assert sorted(perm)==list(range(total)) and len(inv)==total
   assert all(inv[x]==i for i,x in enumerate(perm))
   old=active-{p}
   fresh=set(range(start,total))
   targets={x for i,x in enumerate(live) if (b>>i)&1}
   assert targets<=old
   newedges=edges|{pair(p,x) for x in targets|fresh}
   newbans={e for e in bans if set(e)<=old}
   newbans.update(pair(x,y) for x in live[:s] if x in old for y in old if x!=y)
   q,a,e,r=unpack(children[k])
   assert q==total and {perm[x] for x in a}==old|fresh
   assert {pair(perm[x],perm[y]) for x,y in e}==newedges
   assert {pair(perm[x],perm[y]) for x,y in r}==newbans
   seen.add(k);links+=1
  for text in parts[1:]:
   seq=fields(text)
   assert seq[0] in active and seq[-1] in active and len(set(seq))==len(seq)
   assert len(seq)-1 in (2,3,6,7,14,15,30,31)
   assert all(pair(x,y) in edges for x,y in zip(seq,seq[1:]))
   paths+=1
 assert seen==set(range(m))
 stats.append([layer,n,links,m,paths])
 current=children
assert next(src,None) is None
print(json.dumps(stats))
