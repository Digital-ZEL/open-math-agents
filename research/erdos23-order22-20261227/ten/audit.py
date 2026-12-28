import ast
from pathlib import Path
from collections import Counter
if not __debug__:raise RuntimeError
def verdict(n,m):
 d=[0]*10
 f=0
 for i in range(10):
  row=(m>>(i*(i-1)//2))&((1<<i)-1)
  f=max(f,(row&-row).bit_length()-1 if row else i)
  for j in range(i):
   if row>>j&1:d[j]+=1;d[i]+=1
 cap=max(d)
 assert cap==d[0] and cap<=20-n
 t=n-10
 spare=sum(min(t,cap-x) for x in d[f:])
 v=sum(d)
 return v+spare+t*cap>=36,v+2*spare+2*(t*t//4)>=36
def verify(n,actual):
 expected=ast.literal_eval(Path(f'expected{n}.txt').read_text())
 assert [m for m,ok in actual]==expected
 stats=Counter()
 for m,ok in actual:
  pair=verdict(n,m)
  assert ok==all(pair),(n,m,pair,ok)
  stats[pair]+=1
 return stats
for n in (13,14):
 data=[]
 for row in Path(f'filtered{n}.actual').read_text().splitlines():
  m,b=row.split()
  assert b in ('true','false')
  data.append((int(m),b=='true'))
 stats=verify(n,data)
 print(n,stats)
 for case in (True,False):
  bad=data.copy()
  i=next(i for i,(m,b) in enumerate(bad) if b==case)
  bad[i]=(bad[i][0],not case)
  try:verify(n,bad)
  except AssertionError:pass
  else:raise AssertionError('accepted bad classification')
 out=[m for m,ok in data if ok]
 Path(f'kept{n}.actual').write_text(''.join(str(m)+'\n' for m in out))
 print(n,len(out),'both flips rejected')
