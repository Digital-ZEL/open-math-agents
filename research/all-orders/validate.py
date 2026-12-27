"""Audit each sparse certificate in two ways. Run with Python 3.10+."""
from collections import Counter
from itertools import product
import json
from pathlib import Path
from design import cycles
from all_even import build
from blocks import sums, support

here=Path(__file__).resolve().parent

def read(n):
    return json.loads((here/f'odd{n}.json').read_text())

def verify(n, rows, force_cycle=True):
    cells={}
    for p,v in rows:
        assert len(p)==3 and all(type(j)==int and 0<=j<n for j in p)
        assert type(v)==int and v>0 and tuple(p) not in cells
        cells[tuple(p)]=v
    s=14 if n==3 else (6*n*n+1)//4
    assert len(cells)==s
    # Enumerate by fixed pair rather than the sparse scatter used in the search.
    out=[]
    for a,b in product(range(n),repeat=2):
        for d in range(3):
            pos=[a,b]
            pos.insert(d,0)
            total=0
            for c in range(n):
                pos[d]=c
                total+=cells.get(tuple(pos),0)
            out.append(total)
    assert sorted(out)==list(range(3*n*n))
    assert 3*sum(cells.values())==sum(out)
    if n>=13 and force_cycle:
        labels=[0]
        ring=cycles(n)
        for row in ring:
            for j,p in enumerate(row):
                v=cells[tuple(p)]
                labels.extend([v,v+cells[tuple(row[j-1])]])
        assert sorted(labels)==sorted(out)
    return {'order':n,'support':s,'lines':len(out),'largest_sum':max(out),'total_entries':sum(cells.values())}

def test():
    assert __debug__, 'Keep Python assertions enabled.'
    k=3
    reports=[]
    import odd
    while k<=63:
        rows=odd.build(k)
        report=verify(k,rows,k<47)
        copy=rows[:]
        copy[-1]=[rows[-1][0],rows[-1][1]+1]
        try:verify(k,copy,k<47)
        except AssertionError:pass
        else:raise AssertionError('altered entry accepted')
        print(report,flush=True)
        reports.append(report)
        k+=2
    saved=json.loads((here/'certificates.json').read_text())
    assert saved==reports
    for n in range(2,83,2):
        C=build(n)
        values=list(sums(C).values())
        assert sorted(values)==list(range(3*n*n)) and support(C)==6*(n//2)**2
        if n<k:
            rows=[([a,b,c],C[a][b][c]) for a,b,c in product(range(n),repeat=3) if C[a][b][c]]
            verify(n,rows,False)
    print(f'All consecutive witnesses 2..{k-1} and all even examples through 82 passed.')
if __name__=='__main__':test()
