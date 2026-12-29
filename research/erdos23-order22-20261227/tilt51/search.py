"""Exact search over complementary cuts on eleven vertices for this budget only."""
from fractions import Fraction
from pathlib import Path
import json,sys
cuts=[(s,sum(1<<(j*(j-1)//2+i) for j in range(11) for i in range(j) if (s>>i^s>>j)&1)) for s in range(1024)]
def scan(n,m):
 a=21-n
 b=14+n
 ind=None
 for s,mask in cuts:
  c=(mask&m).bit_count()
  # An independent pair across the sides forces both fees >= 1.
  # If no such pair exists, the sides form a complete bipartite graph.
  # Use the singleton on either side instead, which forces max fee >= 1/2.
  if c<=b-18+a//2:continue
  if ind is None:
   ind=[0]
   for j in range(11):
    prior=(m>>(j*(j-1)//2))&((1<<j)-1)
    ind += [x|(1<<j) for x in ind if not x&prior]
  L,R=0,1
  for x in ind:
   i=(x&s).bit_count()
   j=x.bit_count()-i
   u=a*min(i,j+n-10)+b-c-18
   v=a*min(j,i+n-10)+b-c-18
   if min(u,v)>=0:break
   if u>=0:R=min(R,Fraction(v,v-u))
   if v>=0:L=max(L,Fraction(v,v-u))
   if L>=R:break
  else:return s,c,str(L),str(R)
if __name__=='__main__':
 for n in (13,14):
  hits={}
  for m in map(int,(Path(sys.argv[1])/f'remaining{n}.txt').read_text().split()):
   if m.bit_count()<=n-4+(21-n)//2:continue
   r=scan(n,m)
   if r:hits[m]=r
  expected={m for k,m,*_ in json.load(open('rows.json')) if k==n}
  if set(hits)!=expected:raise ValueError((n,len(hits),list(set(hits)^expected)[:4]))
  print(n,len(hits),flush=True)
