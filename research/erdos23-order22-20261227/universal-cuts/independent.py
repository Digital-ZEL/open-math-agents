from pathlib import Path
from ast import literal_eval
from functools import lru_cache
if not __debug__:raise RuntimeError("Assertions required")
for n in (13,14):
 limit=1<<n
 full=(1<<limit)-1
 cols=[sum(1<<j for j in range(limit) if (j>>i)&1) for i in range(n)]
 @lru_cache(None)
 def down(m):
    a=full
    for i,c in enumerate(cols):
        if not (m>>i)&1:a&=~c
    return a
 def audit(g,row):
    assert ord(g[0])==63+n
    code,cuts,maxes=literal_eval(row[1:-1])
    a=b=0
    for j in range(n):
        for i in range(j):
            p=j*(j-1)//2+i
            if (ord(g[1+p//6])-63) & (32>>(p%6)):
                a|=(1<<(n*i+j))|(1<<(n*j+i))
                b|=cols[i]&cols[j]
    assert a==code
    count=full^b
    for m in maxes:
        assert 0<=m<limit and not (b>>m)&1
        count&=~down(m)
    assert count==0,'coverage'
    budget=0
    for s,w in cuts:
        assert 0<=s<limit and w>0
        cost=sum(((a>>(n*i))&(s if s>>i&1 else limit-1-s)).bit_count() for i in range(n))
        budget+=(36-cost)*w
    for m in maxes:
        bill=sum(w*min((m&s).bit_count(),1+m.bit_count()-(m&s).bit_count()) for s,w in cuts)
        assert 2*(21-n)*bill<budget,'price'
 keys=[s.split()[0] for s in Path('weights'+str(n)).read_text().splitlines()]
 rows=Path('rows'+str(n)).read_text().splitlines()
 for g,row in zip(keys,rows,strict=True):audit(g,row)
 code,cuts,maxes=literal_eval(rows[0][1:-1])
 for bad,reason in [((code,cuts,maxes[1:]),'coverage'),((code,[(0,1)],maxes),'price')]:
    try:audit(keys[0],'⟨'+repr(bad)[1:-1]+'⟩')
    except AssertionError as e:assert str(e)==reason
    else:raise RuntimeError('corruption accepted')
 print(n,len(keys),'passed, negative controls rejected',flush=True)
