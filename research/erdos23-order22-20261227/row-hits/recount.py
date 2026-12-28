"""Run from the extracted eleven archive using Python 3.10+ with assertions."""
from pathlib import Path
from collections import Counter
from itertools import combinations
if not __debug__: raise RuntimeError("Enable assertions")
W=set(range(22))
x,y=20,21
records=repeats=checks=missing=0
for m in range(5,12):
    for line in Path(f'double/peak{m}.graphs').read_text().splitlines():
        tag,k,*masks=line.split()
        assert tag=='graph' and int(k)==m and len(masks)==22
        N=[{i for i in W if int(a)>>i&1} for a in masks]
        B=N[y]
        T=W-B-{y}
        assert x in B and len(T)==14 and all(len(n)==7 for n in N)
        assert all(i not in N[i] for i in W)
        assert all((i in N[j])==(j in N[i]) and (i not in N[j] or not N[i]&N[j]) for i,j in combinations(W,2))
        X=N[x]&T
        z=Counter(frozenset(N[q]&T) for q in B-{x})
        assert sum(z.values())==6 and len(X)==6
        records+=1
        repeats+=int(len(z)<6)
        for i in T:
            assert len(N[i]&T)+(i in X)+sum(n for M,n in z.items() if i in M)==7
        for u,v in combinations(T,2):
            if v not in N[u]:continue
            D=W-N[u]-N[v]
            U=D&T
            def edges(A):return sum(j in N[i] for i,j in combinations(A,2))
            def cost(M):return 0 if u in M or v in M else 1+len(M&U)
            r=edges(U)+cost(X)+sum(cost(M)*n for M,n in z.items())
            assert r==edges(D)
            checks+=1
            missing+=int(r-sum(n for M,n in z.items() if not M&{u,v})-int(not X&{u,v})!=edges(D))
assert records==4803 and checks==records*28 and repeats and missing
print(dict(records=records,repeated_row_records=repeats,edge_checks=checks,omitted_center_errors=missing))
