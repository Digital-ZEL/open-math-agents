from pathlib import Path
if not __debug__:raise RuntimeError
def load(name):
 return list(map(int,Path(name).read_text().split()))
for n in (13,14):
 xs=sorted(load(f'run{n}.actual'))
 expected=load(f'../ten/eleven{n}.txt')
 assert xs==expected and len(xs)==len(set(xs))
 assert sorted(xs[1:]+xs[1:2])!=expected
 parents=set(load(f'../ten/remaining{n}.txt'))
 live={m%(1<<45) for m in xs}
 assert live<=parents
 assert sorted(parents-live)==load(f'../ten/dead{n}.txt')
 print(n,len(xs),len(parents-live),'all masks matched')
