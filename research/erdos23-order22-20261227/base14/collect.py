from pathlib import Path as P
import hashlib,sys,json
if not __debug__:raise RuntimeError('enable assertions')
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
keys=[];rows=[]
for i in range(500):
 def f(ext):return P(f'parts/{i:03}.{ext}')
 d=json.loads(f('json').read_text())
 assert d['engine']=='run' and d['i']==i
 assert sha(f('left'))==d['left'] and sha(f('g6'))==d['sha256']
 assert d['graphs']*18==f('g6').stat().st_size
 incoming=f('left').read_text().splitlines()
 assert len(incoming)==d['exceptions']
 keys.extend(incoming);rows.append(d)
assert len(keys)==len(set(keys))
s={k:sum(d[k] for d in rows) for k in ['graphs','exceptions','terms','checks']}
assert s['graphs']==387874004
s['certified']=s['graphs']-s['exceptions']
prior=set(P(sys.argv[1]).read_text().splitlines())
assert len(prior)==19569
s['listed']=len(set(keys)&prior)
s['new']=len(set(keys)-prior)
print(s)
files={'summary.json':json.dumps(dict(total=s,shards=rows),indent=1)+'\n',
 'exceptions.g6':'\n'.join(sorted(keys))+'\n',
 'new.g6':'\n'.join(sorted(set(keys)-prior))+'\n'}
for p,txt in files.items():
 if '--record' in sys.argv:P(p).write_text(txt)
 else:assert P(p).read_text()==txt,p
