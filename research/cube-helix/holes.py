"""Export the exact residual labels of a partial cover."""
from check import search,canon,residue_witness,edges
import json,sys

def residual(index,m,d=54):
    if not (1<=index<=8 and m>0 and d>=0):
        raise ValueError('expected class 1..8, positive moving count, nonnegative offset')
    shapes=sorted({canon(list(v)) for v in search()})
    v,r=[(v,w) for v in shapes if (w:=residue_witness(v)) is not None][index-1]
    C=d+6 if d>=3 else d+11
    q=m+2*C
    T=3*q-d
    labels=set(range(12*q))
    for i in range(m):
        row=[a*q+s*(C+i)+b for (a,s),b in zip(v,r)]
        for z in row+[T+x for x in edges(row)[6:]]:
            labels.remove(z)
    assert len(labels)==24*C
    return dict(q=q,start=T,slopes=v,residues=r,fixed_cycles_needed=2*C,
                uncovered=sorted(labels))

if __name__=='__main__':
    print(json.dumps(residual(*map(int,sys.argv[1:]))))
