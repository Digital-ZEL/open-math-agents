from pathlib import Path
import sys
if not __debug__:raise RuntimeError
for line in Path(sys.argv[1]).read_text().splitlines():
 g,stage,*a=line.split()
 m=int(''.join(f'{ord(x)-63:06b}' for x in g[1:])[::-1],2)
 cuts=[(int(s[1:]),int(w)) for s,w in zip(a[::2],a[1::2],strict=True)]
 edges=[(1<<i)|(1<<j) for i in range(13) for j in range(i) if m>>(i*(i-1)//2+j)&1]
 assert len(edges)==m.bit_count() and len(dict(cuts))==len(cuts)
 base=sum(w*(18-sum((e&s) in (0,e) for e in edges)) for s,w in cuts)
 independent=[0]
 for i in range(13):
  row=m>>(i*(i-1)//2)&((1<<i)-1)
  independent += [t|(1<<i) for t in independent if not t&row]
 low,t=min((base-8*sum(w*min((t&s).bit_count(),1+(t&~s).bit_count()) for s,w in cuts),t) for t in independent)
 if len(sys.argv)==2:assert low>0
 print(m,len(cuts),len(independent),low,t)
