from pathlib import Path
import hashlib
def digest(xs):
 return hashlib.sha256(''.join(str(x)+'\n' for x in xs).encode()).hexdigest()
def read(file):
 return map(int,Path(file).read_text().split())
if not __debug__:raise RuntimeError
for n in [13,14]:
 data=sorted(m for path in Path('chunks').glob(f'in{n}-*.out') for m in read(path))
 second=sorted(read(f'direct{n}.actual'))
 assert data==second and len(data)==len(set(data)) and max(data)<1<<66
 assert sorted(second[1:]+second[1:2])!=data
 parents=set(read(f'../ten/eleven{n}.txt'))
 used={x%(1<<55) for x in data}
 assert used<=parents
 print(n,len(data),len(used),len(parents-used),digest(data),flush=True)
 Path(f'level12-{n}.actual').write_text(''.join(str(m)+'\n' for m in data))
