from generate import load
import sys
from pathlib import Path
count=int(sys.argv[1])
data=[[] for _ in range(count)]
owner={m:i%count for i,m in enumerate(sorted(set(load(13)+load(14))))}
for m in Path('all.moves').read_text().split():
 data[owner[int(m.split(':')[0])%(1<<36)]].append(m)
for i,L in enumerate(data):
 Path(f'job{i}.moves').write_text(' '.join(L))
 Path(f'job{i}.jobs').write_text(''.join(f'{n} {m}\n' for n in [13,14] for m in load(n) if owner[m]==i))
