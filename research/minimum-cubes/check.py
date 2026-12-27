"""Independent checks for the odd-order construction."""
from design import distinct,cycles
from collections import Counter
from itertools import combinations,product
def audit(n,data):
    assert len(data)==(3*n*n-1)//2
    lines=Counter()
    cells=set()
    for p,v in data:
        assert len(p)==3 and all(type(i)==int and 0<=i<n for i in p)
        assert tuple(p) not in cells and type(v)==int and v>0
        cells.add(tuple(p))
        x,y,z=p
        lines[(0,y,z)]+=v
        lines[(1,x,z)]+=v
        lines[(2,x,y)]+=v
    assert len(lines)==3*n*n-1 and len(set(lines.values()))==len(lines)
    return max(lines.values())
def check_graph(n):
    ring=cycles(n)
    hits={}
    for r in ring:
        for i,p in enumerate(r):
            for a,b in combinations(range(3),2):
                hits.setdefault((a,b,p[a],p[b]),[]).append(tuple(p))
    edges={tuple(sorted(v)) for v in hits.values() if len(v)==2}
    assert edges=={tuple(sorted((tuple(p),tuple(r[i-1])))) for r in ring for i,p in enumerate(r)}
    assert max(map(len,hits.values()))==2
    assert len(hits)==3*n*n-1
def test():
    assert __debug__
    for n in range(5,106,2):
        rows=distinct(n)
        mx=audit(n,rows)
        if n>=11:
            assert mx<4*len(rows)
            check_graph(n)
        if n<=15:print(n,len(rows),mx,flush=True)
        rows[0]=(rows[0][0],rows[1][1])
        try:audit(n,rows)
        except AssertionError:pass
        else:raise AssertionError('duplicate accepted')
    print('Odd orders from 5 through 105 passed. 51 changed labels rejected.')
if __name__=='__main__':test()
