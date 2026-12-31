"""Check cut bookkeeping on all labelled six-vertex graphs."""
from itertools import combinations
from math import ceil,log2

def splits(adj,P):
    todo=[(1<<len(adj))-1]
    leaves=[]
    marks=small=cross=0
    while todo:
        V=todo.pop()
        X=V
        while X:
            X=(X-1)&V
            if 2*X.bit_count()>V.bit_count():continue
            Y=V^X
            outside=0
            edges=0
            for i,ns in enumerate(adj):
                if X>>i&1:
                    outside|=ns&Y
                    edges+=(ns&Y).bit_count()
            if P*outside.bit_count()<X.bit_count():
                small+=X.bit_count()
                marks|=outside
                cross+=edges
                todo.extend([X,Y])
                break
        else:leaves.append(V)
    return leaves,marks,small,cross

n=6
opts=list(combinations(range(n),2))
trials=missed=0
for mask in range(1<<len(opts)):
    adj=[0]*n
    for i,(a,b) in enumerate(opts):
        if mask>>i&1:
            adj[a]|=1<<b
            adj[b]|=1<<a
    delta=max(map(int.bit_count,adj))
    for P in (1,2,3):
        leaves,marks,small,cross=splits(adj,P)
        assert small<=n*ceil(log2(n))
        assert marks.bit_count()*P<=small and cross*P<=delta*small
        lost=0
        for V in leaves:
            for i,ns in enumerate(adj):
                if V>>i&1 and ns&~V:
                    lost|=1<<i
                    assert (marks>>i&1) or (ns&~V&~marks)==0
        assert lost.bit_count()<=2*cross
        missed+=bool(lost&~marks)
        trials+=1
assert missed>0
print('recursive splits',trials,'one-sided defect undercounts',missed)

# A single frequency cutoff: only large values matter for the gcd.
from math import gcd
from functools import reduce
tests=0
for offered in range(1,1<<12):
    family=[i+1 for i in range(12) if offered>>i&1]
    g=reduce(gcd,family)
    odd=g//(g&-g)
    if odd==1:continue
    assert all((x+y)%odd==0 for x in family for y in family)
    tests+=1
assert gcd(6,12)==6 and gcd(6,12,5)==1
print('odd gcd families',tests)
