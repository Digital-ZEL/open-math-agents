from pathlib import Path
import sys
D=Path('link64/certificate')
def keys(i):
 b=(D/f'L{i}').read_bytes().split(b'\n',1)[1];p=0
 while p<len(b):
  n=int.from_bytes(b[p:p+2],'big');p+=2
  yield list(b[p:p+n]);p+=n
 assert p==len(b)
def records(i):
 nextkeys=list(keys(i+1)) if i < 59 else []
 w=(D/f'W{i}').read_bytes()
 a=Path(f'raw64/commands/M{i}').read_bytes()
 r=p=0
 for key in keys(i):
  status=[x for x in key if x<2];n=len(status)
  live=[j for j,x in enumerate(status) if x]
  end=p+4+int.from_bytes(w[p:p+4],'little');p+=4
  length=a[r];r+=1
  for _ in range(length):
   v,sub,skip,f=a[r:r+4];r+=4
   assert v==n or v in live
   assert sub<1<<len(live) and skip<=len(live)
   targets=sum(1<<x for j,x in enumerate(live) if sub>>j&1)
   defer=sum(1<<x for x in live[:skip])
   extra=int(v==n);count=n+extra+f
   k=int.from_bytes(w[p:p+4],'little');p+=4
   perm=list(w[p:p+count]);p+=count
   assert sorted(perm)==list(range(count))
   inv=[perm.index(j) for j in range(count)]
   yield [v,sub,skip,targets,defer,extra,f,len(key),*key,count,*perm,*inv,*nextkeys[k]]
  assert p==end
 assert p==len(w) and r==len(a)
from itertools import islice
for i in range(60):
 rows=records(i)
 for row in (rows if i<9 else islice(rows,100)):
  print(*row)
