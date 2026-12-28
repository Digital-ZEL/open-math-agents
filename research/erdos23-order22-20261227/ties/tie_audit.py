"""Run with python3 -B tie_audit.py /path/to/math-harness /path/to/all-bases."""
import sys,json,hashlib
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
scripts=Path(sys.argv[1]).resolve()/'scripts'
root=Path(sys.argv[2]).resolve()
sys.path.insert(0,str(scripts))
import weighted_cut as wc
assert Path(wc.__file__).resolve()==scripts/'weighted_cut.py'
def check(name):
 data=(root/name).read_bytes()
 seen=set()
 for row in data.decode().splitlines():
  key,stage,*w=row.split()
  assert key not in seen and len(w)%2==0
  seen.add(key)
  cuts=[[int(m[1:]),int(v)] for m,v in zip(w[::2],w[1::2])]
  ok=wc.weighted_cut(key,cuts)
  d=ok['edges']-18
  gap=ok['minimum_margin']
  assert ok['status']=='pass' and d>0 and gap>0
  # Empty cut contributes -d for every maximal set, independent of its mask.
  tie=[[m,v*d] for m,v in cuts]+[[0,gap]]
  bad=wc.weighted_cut(key,tie)
  assert bad['status']=='fail' and bad['minimum_margin']==0 and bad['worst_mask']==ok['worst_mask']
 return name,len(seen),hashlib.sha256(data).hexdigest()
if __name__=='__main__':
 if not __debug__: raise RuntimeError('enable assertions')
 with ProcessPoolExecutor(max_workers=4) as pool:
  for row in pool.map(check,['higher/dense/weights13','weights14','higher/dense/weights14','wide/weights14']):
   print(json.dumps(row),flush=True)
