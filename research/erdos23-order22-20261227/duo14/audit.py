"""Independent exhaustive subsets versus the selected-column helper."""
from pathlib import Path
import itertools,re,sys
from erdos23_budget import evaluate
if not __debug__: raise RuntimeError
masks=list(map(int,Path('masks.txt').read_text().split()))
assert len(masks)==len(set(masks))==7
assert re.search(r'def masks : List Nat := \[(.*)\]',Path('DuoSeven.lean').read_text())[1]==','.join(map(str,masks))
selected=[]
for m in masks:
    edges={(i,j) for i in range(12) for j in range(i) if m>>(i*(i-1)//2+j)&1}
    assert len(edges)==12
    degree=[sum(i in e for e in edges) for i in range(12)]
    assert max(degree)==degree[0]==3 and (4,0) not in edges
    allowed=[]
    for x in range(4096):
        J={i for i in range(12) if x>>i&1}
        if any(degree[j]>=3 or any(not any((r,t) in edges for t in range(j+1))
                for r in range(j+1,12)) for j in J):continue
        if any(i in J and j in J for i,j in edges):continue
        allowed.append(J)
    for cols in [[],[9],[10],[9,10]]+[[i] for i in range(9)]:
        w=max(len(J.difference(cols)) for J in allowed)
        spare=sum(3-degree[i] for i in cols)
        u=2*w+spare
        v=min(30+u,25+2*u)
        assert evaluate(14,12,m,cols)==dict(cap=3,width=w,spare=spare,budget=u,volume_upper=v,reject=v<36)
    best=[J for J in allowed if len(J)==3]
    assert max(map(len,allowed))==3 and len(best)==2 and set.intersection(*best)=={9,10}
    col=9 if degree[9]==2 else 10
    assert degree[col]==2 and evaluate(14,12,m,[col])['reject']
    selected.append(col)
assert selected==[9]*5+[10]*2
print('Seven masks, 28672 subsets, columns',selected)
if len(sys.argv)>1:
    from collections import Counter
    parents={m%(1<<55) for m in masks}
    assert len(parents)==7 and parents<=set(map(int,Path(sys.argv[1]).read_text().split()))
    counts=Counter()
    hits=Counter()
    for line in Path(sys.argv[2]).open():
        m=int(line)
        if m in masks:hits[m]+=1
        if m%(1<<55) in parents:counts[m%(1<<55)]+=1
    assert hits==Counter(masks) and all(counts[p]>1 for p in parents)
    print('All seven parents retain other children',sorted(counts.values()))
