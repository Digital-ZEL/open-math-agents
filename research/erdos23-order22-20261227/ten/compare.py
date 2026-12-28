import ast,sys
from pathlib import Path
from generate import load
if not __debug__:raise RuntimeError
seen={13:{},14:{}}
for i in range(int(sys.argv[1])):
 for line in Path(f'job{i}.actual').read_text().splitlines():
  n,p,x=line.split(' ',2);n=int(n);p=int(p)
  assert p not in seen[n]
  ch=ast.literal_eval(x)
  assert all(m%(1<<36)==p for m in ch)
  seen[n][p]=ch
for n,parents in seen.items():
 assert sorted(parents)==load(n)
 children=sorted(c for ch in parents.values() for c in ch)
 assert children==ast.literal_eval(Path(f'expected{n}.txt').read_text())
 assert sorted(children[1:]+children[1:2])!=children
 assert sorted(p for p,ch in parents.items() if not ch)==ast.literal_eval(Path(f'dead{n}.txt').read_text())
 print(n,len(parents),len(children),'matched, duplicate substitution rejected')
 Path(f'level{n}.txt').write_text(' '.join(map(str,children)))
