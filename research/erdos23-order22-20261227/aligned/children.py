"""Count order-13 terminals under the immediate parents of the checked rows."""
from pathlib import Path
from subprocess import check_output
from collections import defaultdict
import sys
if not __debug__:raise RuntimeError
groups=defaultdict(set)
for line in Path(sys.argv[1]).read_text().splitlines():
 i,a,b,m,*p=map(int,line.split())
 assert m%(1<<66)==b and b%(1<<55)==a
 groups[b].add(m)
assert len(groups)==79 and sum(map(len,groups.values()))==87
for b,known in sorted(groups.items()):
 data=check_output(['./terminal'],input=f'{b}\n'.encode()).splitlines()
 children=set()
 for g in data:
  assert len(g)==14 and g[0]==76 and all(63<=c<=126 for c in g[1:])
  bits=''.join(f'{x-63:06b}' for x in g[1:])
  m=int(bits[::-1],2)
  assert m%(1<<66)==b and m not in children
  children.add(m)
 assert known<=children
 print(b,len(children),len(known),len(children-known))
