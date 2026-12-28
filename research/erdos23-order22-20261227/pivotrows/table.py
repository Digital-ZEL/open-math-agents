"""Check the exact external input list and the compiled Lean lists in order."""
from pathlib import Path as P
from sys import argv
if not __debug__:raise RuntimeError
def read(path):return [tuple(map(int,l.split())) for l in P(path).read_text().splitlines()]
inputs=read('../descent/dead.out')
old=read('../descent/plain.out')
expected=[]
for n in (13,14):
 roots=list(map(int,P(f'../eleven/kept11-{n}.txt').read_text().split()))
 assert len(set(roots))==len(roots)
 current=sorted(m for i,m,*_ in inputs if i==n)
 assert len(current)==len(set(current)) and set(current)<=set(roots)
 assert not set(current).intersection(map(int,P('../ancestors/roots.out').read_text().split()))
 assert set(current)=={m for i,m,k,t in old if i==n and not t}|{int(l.split(',',1)[0][1:]) for tag in ('data','mix') for l in P(f'{tag}{n}.txt').read_text().splitlines()}
 expected.extend((n,m) for m in current)
 print(n,len(roots),len(current),len(roots)-len(current))
if len(argv)>1:
 assert sorted(read(argv[1]))==expected
