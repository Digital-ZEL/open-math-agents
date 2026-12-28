from pathlib import Path as P
import sys
if not __debug__:raise RuntimeError
data=[tuple(map(int,l.split())) for f in sys.argv[1:] for l in P(f).read_text().splitlines()]
target=[tuple(map(int,l.split())) for l in P('dead.out').read_text().splitlines()]
for n in [13,14]:
 xs=list(map(int,P(f'sample{n}.txt').read_text().split()))
 subset=sorted(r for r in data if r[0]==n and r[1] not in xs[-4:])
 controls=sorted(r for r in data if r[0]==n and r[1] in xs[-4:])
 assert [r[1] for r in controls]==xs[-4:] and all(r[3]>0 for r in controls)
 assert [r[:3] for r in subset]==[r[:3] for r in target if r[0]==n]
 assert all(0<=r[3]<=r[2] for r in subset)
 print(n,len(subset),sum(r[3]==0 for r in subset),sum(r[3] for r in subset))
assert len(data)==len(target)+8
