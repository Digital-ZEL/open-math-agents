from pathlib import Path
from ast import literal_eval
from itertools import combinations
import sys
if not __debug__:raise SystemExit('assertions required')
rows=literal_eval(Path('Closure.lean').read_text().split(':= ',1)[1].split('def special')[0].strip())
H={3,4,9,10,11,12,13,14}
def bits(r):return {i for i in range(r.bit_length()) if r>>i&1}
def interval(a,b):return set(range(a,b+1))
def plus(x,y):return {a+b for a in x for b in y}
raw=set(map(int,Path(sys.argv[1]).read_text().split()))
minimal=[x for x in raw if not any(x!=y and x&y==y for y in raw)]
assert len(raw)==144 and sorted(sorted(bits(x)) for x in minimal)==sorted(x for x,l,m in rows)
assert interval(12,24)<=plus(H,H)
powers={4,8,16,32,64}
for x,l,m in rows:
    assert plus(x,H)&powers
    for A,n in [(x,l),(plus(x,H),m)]:
        assert all(plus(A,interval(i,2*i))&powers for i in [3,4])
        assert n>=4 and interval(n,2*n-2)<=plus(A,interval(5,10))
print('144 spectra, 23 minimal sets, all arithmetic checks passed')
# An 11-vertex negative control, four attached leaves at 2,3,6,7.
G=[[2,4,8],[3,4,9],[0],[1],[0,1,12],[8,9,10,12],[14],[13],[0,5,9],[1,5,8],[5,11,12],[10,13,14],[4,5,10],[7,11,14],[6,11,13]]
def walk(x,target,seen):
    if x==target:return {len(seen)-1}
    return set().union(*(walk(y,target,seen|{x}) for y in G[x] if y not in seen))
choices=[walk(6,y,set()) for y in (2,3,7)]
assert choices==[interval(6,11),interval(6,11),{2,3}]
assert not any(H<=C or any(interval(i,2*i)<=C for i in C if i>=3) for C in choices)
print('negative control has no legal exit for entry 6')
