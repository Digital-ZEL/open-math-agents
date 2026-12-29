"""Check a boundary example independently from the proof generator."""
from brute import options
from pathlib import Path
import json
if not __debug__:raise RuntimeError
g=json.loads(Path('control.json').read_text())
r=json.loads(Path('control-receipt.json').read_text())
assert r['inputs']==g and r['workflow']=='triangle-cut'
c=r['result']['colors']
assert g['vertices']==len(c)==14 and set(c)=={0,1}
edges={tuple(x) for x in g['edges']}
assert len(edges)==len(g['edges'])==18 and all(0<=i<j<14 and c[i]!=c[j] for i,j in edges)
assert max(sum(i in e for e in edges) for i in range(14))==5
m=sum(1<<(j*(j-1)//2+i) for i,j in edges if j<11)
assert m==18014399052579915 and m.bit_count()==13
assert {f>>55 for f in options(m,11)}=={0,512,1024}
assert 26+2*3<36 and 2*26+4*3+9<2*36+4
