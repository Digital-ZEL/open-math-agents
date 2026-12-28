from hints import load
from pathlib import Path
import sys
if not __debug__:raise RuntimeError
rows=[]
for i in range(int(sys.argv[1])):
 for line in Path(f'job{i}.actual').read_text().splitlines():
  n,m,b=line.split()
  assert b=='true'
  rows.append((int(n),int(m)))
assert sorted(rows)==[(n,m) for n in [13,14] for m in load(n)]
print(len(rows),'one-step walks rejected every terminal and returned true')
