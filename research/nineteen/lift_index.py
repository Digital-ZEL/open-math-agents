"""Determine which finite seeds permit the three-color lift. Negation preserves the layout."""
from itertools import groupby
import json
import cubes19 as cubes

def ranges(n):
    N=3*n*n
    valid=[]
    for t in range(-((N-1)//2),N+1):
        cells=cubes.build(n,t)
        # A seed at or above the uniform bound cannot improve that bound by scaling.
        if 9*len(cells)>=5*N:continue
        try:cubes.colors(n,cells)
        except ValueError:continue
        valid.append(t)
    out=[]
    for _,g in groupby(enumerate(valid),lambda x:x[1]-x[0]):
        group=[t for _,t in g]
        out.append([group[0],group[-1]])
    return out

def verify():
    saved=json.loads((cubes.HERE/'liftable.json').read_bytes())
    total=0
    for n in range(2,23):
        current=ranges(n)
        assert current==saved[str(n)],n
        total+=sum(b-a+1 for a,b in current)
    print('Verified',total,'eligible reflected starts for upper-bound lifts.')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    verify()
