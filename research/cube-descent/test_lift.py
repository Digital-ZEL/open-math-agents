import sys,json
from pathlib import Path
from lift import *

def test(rows,fixed,t):
    f=len(fixed)
    M=sufficient_size(rows,f,t)
    sample=instantiate([],fixed,t,M)
    inferred=lift(rows,t,M,sample)
    assert inferred==fixed
    for m in [0,1,2,7,101]:
        assert check(instantiate(rows,inferred,t,m),3*len(rows)*m+t)
    changed=[list(row) for row in rows]
    a,b,s=changed[0][0]
    changed[0][0]=(a,b,s+12)
    assert check(instantiate(changed,fixed,t,1),3*len(rows)+t)
    assert not certify(changed,fixed,t)
    try:lift(changed,t,1,instantiate([],fixed,t,1))
    except ValueError:pass
    else:raise AssertionError("accidental sample accepted")
    return M

if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    stripe=[(0,3,3),(3,7,3),(6,-4,-6),(3,9,3),(0,4,3),(6,-1,-6)]
    anchor=[(0,0),(0,1),(3,6),(6,2),(3,4),(6,5)]
    print("stripe",test([stripe],[anchor],2))
    # Split the 2m moving cycles into two batches of m.
    split=[[(2*a+j*s,b,s) for a,b,s in stripe] for j in range(2)]
    print("two batches",test(split,[[(2*a,b) for a,b in anchor]],2))
    if len(sys.argv)>1:
        sizes={}
        for rec in json.loads(Path(sys.argv[1]).read_text()):
            if rec['slope']!=6:continue
            for j,(fixed,moving) in enumerate(rec['templates']):
                d=-rec['lo']-j
                assert d not in sizes
                rows=[[(a,b,s) for (a,b),s in zip(row,[1,1,-2]*2,strict=True)] for row in moving]
                sizes[d]=test(rows,[[tuple(p) for p in row] for row in fixed],3*len(fixed)-d)
        assert sorted(sizes)==list(range(54))
        print("catalog",len(sizes),"sample lengths",min(sizes.values()),max(sizes.values()))
