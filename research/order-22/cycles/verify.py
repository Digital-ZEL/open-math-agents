"""Compare both enumerations with a third way of generating the shape keys."""
from pathlib import Path
from itertools import combinations_with_replacement as choose
from csv import reader
import sys
def shapes():
    for k in (1,2,3):
        for rings in choose(range(4,13),k):
            if sum(rings)!=12: continue
            for paths in choose(range(1,8),4):
                c=10-sum(paths)
                if c in (0,4,5,6):yield rings,c,paths
expected=set(shapes())
assert len(expected)==65
def verify(f,n):
    keys=set()
    nodes=0
    with open(f) as src:
        for row in reader(src):
            assert len(row)==n
            key=tuple(sorted(map(int,row[0].strip('.').split('.')))),int(row[1]),tuple(sorted(map(int,row[2])))
            assert key not in keys and key in expected
            keys.add(key)
            assert int(row[3])>0 and int(row[4])==0 and int(row[-1])==0
            nodes+=int(row[3])
    assert keys==expected
    print(Path(f).name, len(keys),'distinct configurations,',nodes,'search nodes, 0 complete assignments')
if __name__=='__main__':
    assert __debug__, 'Run without -O'
    one,two=sys.argv[1:] or ['first.csv','second.csv']
    verify(one,8)
    verify(two,6)
