from pathlib import Path as P
import sys
if not __debug__:raise RuntimeError
expected=[]
for n,total,rows,hints in [(13,2735,22800,10426),(14,454,3004,2225)]:
 xs=list(map(int,P(f'sample{n}.txt').read_text().split()))
 assert len(set(xs))==len(xs)==total+4
 assert xs[-4:]==[3890152523,8118010955,8185119819,12412978251]
 data=[]
 for line in P(f'hints{n}.txt').read_text().splitlines():
  m,k,*props=line.split()
  keys=[int(p.split('|')[0]) for p in props]
  assert len(keys)==len(set(keys)) and all(c%(1<<55)==int(m) for c in keys)
  data.append((n,int(m),int(k),len(props)))
 assert [r[1] for r in data]==xs[:-4]
 assert sum(r[2] for r in data)==rows and sum(r[3] for r in data)==hints
 expected.extend(data)
actual=sorted(tuple(map(int,l.split())) for f in sys.argv[1:] for l in P(f).read_text().splitlines())
assert actual==expected
for r in actual:print(*r)
