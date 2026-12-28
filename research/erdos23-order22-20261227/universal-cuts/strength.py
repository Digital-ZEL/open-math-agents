selected=[]
from pathlib import Path as P
from ast import literal_eval
from collections import Counter
from fractions import Fraction
for n in (13,14):
 cnt=Counter()
 for row in P('rows'+str(n)).read_text().splitlines():
    a,C,M=literal_eval(row[1:-1])
    loss=sum(w*sum(((a>>(i*n))&(s if s>>i&1 else (1<<n)-1-s)).bit_count() for i in range(n)) for s,w in C)
    total=sum(w for s,w in C)
    worst=max(sum(w*min((m&s).bit_count(),1+(m&~s).bit_count()) for s,w in C) for m in M)
    bound=Fraction(loss+2*(21-n)*worst,2*total)
    assert bound<18
    cnt[int(bound)]+=1
    if bound<17:assert n==14;selected.append(row)
 print(n,sorted(cnt.items()))
assert len(selected)==9
P('nine').write_text(',\n'.join(selected))
