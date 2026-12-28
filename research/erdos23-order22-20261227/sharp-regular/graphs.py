from pathlib import Path
from itertools import combinations
from collections import Counter
import json
def read(data):
    W=range(22)
    for s in data.splitlines():
        m,*N=map(int,s.split())
        assert len(N)==22 and all(0<=t<1<<22 and t.bit_count()==7 and not t>>i&1 for i,t in enumerate(N))
        assert all((N[i]>>j&1)==(N[j]>>i&1) for i,j in combinations(W,2))
        edges=[[i,j] for i,j in combinations(W,2) if N[i]>>j&1]
        assert all(not N[i]&N[j] for i,j in edges)
        counts=[]
        for i,j in edges:
            d=(1<<22)-1-N[i]-N[j]
            counts.append(sum(bool(d>>a&1 and d>>b&1) for a,b in edges))
        assert len(edges)==77 and min(counts)>=4 and max(counts)==m==counts[-1]
        missing=[[i,j] for i,j in combinations(W,2) if not (N[i]>>j&1 or N[i]&N[j])]
        yield dict(vertices=22,edges=edges),missing
if __name__=='__main__':
    vals=list(read(Path('records.txt').read_text()))
    print(Counter(len(r) for d,r in vals))
    for i,(d,r) in enumerate(vals):
        if r:print(i,r)
