import json,hashlib,sys
from pathlib import Path as P
if not __debug__:raise RuntimeError('Enable assertions')
def digest(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
    for block in iter(lambda:f.read(2**20),b''):h.update(block)
 return h.hexdigest()
rows=[]
for i in range(10):
 def path(ext):return P(f'parts/{i}.'+ext)
 gen=path('gen').read_text().splitlines()
 assert gen[-1].startswith('>Z ') and f'class={i}/10' in gen[0]
 n=int(gen[-1].split()[1])
 assert path('g6').stat().st_size==15*n
 a=path('alog').read_text().splitlines()
 assert a[-1].startswith('summary ') and a[-2].startswith('leaves ')
 cnt,fail,terms=map(int,a[-1].split()[1:])
 hist=[list(map(int,r.split())) for r in a[:-2] if 'processed' not in r]
 assert n==cnt and fail==len(path('checked').read_text().splitlines())
 assert sum(c for t,c in hist)==cnt-fail and sum(t*c for t,c in hist)==terms
 assert all(t>0 for t,c in hist)
 rows.append(dict(shard=i,graphs=n,exceptions=fail,terms=terms,checks=int(a[-2].split()[1]),sha256=digest(path('g6')),hist=hist))
assert P('checkedleft').read_bytes()==P('case13').read_bytes()
d={k:sum(r[k] for r in rows) for k in ['graphs','exceptions','terms','checks']}
d['via_independent']=d['graphs']-d['exceptions']
assert d['graphs']==18838128 and d['exceptions']==87
print(d)
out=json.dumps(dict(total=d,parts=rows),indent=1)+'\n'
if '--record' in sys.argv:P('results.json').write_text(out)
else:assert out==P('results.json').read_text()
