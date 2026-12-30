from itertools import combinations
from pairs import *
stack=[(frozenset([0]),0)]
seen=set()
while stack:
 s,h=stack.pop()
 if (s,h) in seen or any(set(range(i,2*i+1))<=s for i in s if i>=4):continue
 seen.add((s,h))
 for x in normal+[W[h]]:stack.append((add(s,x),(h+1)%3 if x==W[h] else 0))
print(len(seen))
@cache
def ok(v):
 if max(v)-2*min(v)<0 or max(j-i for i,j in zip(v,v[1:]))>5:return False
 return all(power(add(s,v)) for s,h in seen if s!=frozenset([0]))
def word2(s):return tuple(int(i,18) for i in s)
weak=list(map(word2,['689abcde','45789abcdfg','45789abcdef','5789abcdef','5678abcdef','56789acdefgh']))
def pick(row,A,i):
 for j in A:
  if i==j:continue
  z=row[i,j]
  if (strong(set(z)) or z in weak) and all(ok(v) for (x,y),v in row.items() if x==j):return j
land=set()
for t in 'PDTN':
 C=Counter()
 for E,A,row in cases(t):
  if len(E)<(2 if t=='N' else 3):continue
  C[len(E)]+=1
  for i in A:
   j=pick(row,A,i)
   assert j is not None,(t,E,i)
   land.update(v for (x,y),v in row.items() if x==j)
 print(t,C)
print(len(land))
@cache
def certify(s,b,n):
 if strong(s):return
 assert n<8,(s,b)
 for y in Y|Yt|land:assert power(add(s,y)),(s,y)
 for x in normal+[p]+([q] if b else [])+extra+weak:
  certify(add(s,x),b+int(x==p)-int(x==q),n+1)
for z in weak:
 print(z)
 certify(frozenset(z),1,0)
for t in neutral:
 for z in extra:certify(add(t,z),1,0)
print(certify.cache_info())
assert len(seen)==246 and len(land)==175
for z in weak:
 assert max(z)>=2*min(z) and max(j-i for i,j in zip(z,z[1:]))<=5
for k,row in enumerate(pair):
 for x in ps[k]:
  opts=[j for (i,j),z in row.items() if x==i and usable(k,j) and z in S]
  if any(row[x,j] not in neutral for j in opts):continue
  for i,j in combinations(opts,2):
   if i//7!=j//7:continue
   for u in T:
    badports=[v for v in T if v!=u and M[u,v] in [(5,6,7),(5,6,8)]]
    for r1,r2 in combinations(badports,2):
     assert power(add(row[i,j],M[r1,r2]))
