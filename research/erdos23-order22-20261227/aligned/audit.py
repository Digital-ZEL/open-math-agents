"""Independent exact cut evaluation over every independent attachment."""
from pathlib import Path
from ast import literal_eval
if not __debug__:raise RuntimeError
records=[]
for line in Path('Aligned.lean').read_text().splitlines():
 if not line.startswith('('):continue
 m,(g,cuts,maxes)=literal_eval(line.rstrip(',]').replace('⟨','(').replace('⟩',')'))
 A=[(g>>(13*i))&8191 for i in range(13)]
 edges=[(1<<i)|(1<<j) for i in range(13) for j in range(i) if A[i]>>j&1]
 assert len(edges)==m.bit_count()
 assert all(w>0 and 0<s<8192 for s,w in cuts)
 base=sum(w*(18-sum((e&s) in (0,e) for e in edges)) for s,w in cuts)
 margins={}
 maxima=set()
 for t in range(8192):
  blocked=0
  for i in range(13):
   if t>>i&1:blocked|=A[i]
  if t&blocked:continue
  if t|blocked==8191:maxima.add(t)
  margins[t]=base-8*sum(w*min((t&s).bit_count(),1+(t&~s).bit_count()) for s,w in cuts)
 assert sorted(maxes)==sorted(maxima)
 low=min(margins.values())
 assert low>0 and low==min(margins[t] for t in maxima)
 records.append((m,len(cuts),len(maxima),len(margins),low))
assert len(records)==87
for rec in records:print(*rec)
