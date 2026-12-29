from pathlib import Path
import json,sys
if not __debug__:raise RuntimeError
active=set(map(int,Path(sys.argv[1]).read_text().split()))
dead={int(m) for n,m,*_ in map(str.split,Path(sys.argv[2]).read_text().splitlines()) if n=='13'}
roots=set()
ps=set()
fs=set()
for directory in map(Path,sys.argv[3:]):
 data=json.loads((directory/'moves.json').read_text())
 for r,(parents,_,_) in data.items():
  assert int(r) not in roots
  roots.add(int(r))
  for p in parents:
   assert p not in ps and p%2**55==int(r)
   ps.add(p)
 for line in (directory/'selected.out').read_text().splitlines():
  m=int(''.join(f'{ord(x)-63:06b}' for x in line.split()[0][1:])[::-1],2)
  assert m not in fs and str(m%2**55) in data
  fs.add(m)
assert len(active)==87142 and len(dead)==2735 and dead<=active
assert len(roots)==64 and len(ps)==2318 and len(fs)==66072
assert {m%2**66 for m in fs}==ps and {p%2**55 for p in ps}==roots
assert roots<=active-dead and len(active-dead-roots)==84343
