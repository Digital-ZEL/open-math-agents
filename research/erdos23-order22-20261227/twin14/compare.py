from pathlib import Path as P
import json,tempfile,subprocess as sp,sys
from erdos23_chain import apply
if not __debug__:raise RuntimeError
sys.path.insert(0,'../prefixaudit')
from remaining import compare
n=14
_,raw=compare(P('..'),n)
for folder in ['oak14', 'crown14']:
    raw=apply(n,raw,P('..')/folder)
with tempfile.TemporaryDirectory() as tmp:
    src=P(tmp)/'prior'
    src.write_bytes(raw)
    output=P(tmp)/'remaining'
    result=sp.check_output([sys.executable,'-B','batchaudit.py',str(n),src,
        f'../eleven/kept11-{n}.txt',f'../eleven/kept12-{n}.actual',output])
    assert result==P('audit.json').read_bytes()
    assert output.read_bytes()==apply(n,raw,P('.'))
    print(result.decode())

from deeper import measure
tally,xs=measure(P('../eleven/kept12-14.actual'),raw)
assert tally==json.loads(P('depth12.json').read_text())
assert xs==list(map(int,P('intersect12.txt').read_text().split()))
parents={m%2**55 for m in xs}
from collections import Counter
counts=Counter(int(m)%2**55 for m in P('../eleven/kept12-14.actual').open())
assert {m for m in parents if counts[m]==1}=={m for m,_,_ in json.loads(P('cases.json').read_text())}
with tempfile.TemporaryDirectory() as tmp:
    src=P(tmp)/'prior'
    src.write_bytes(raw)
    exe=P(tmp)/'alternate'
    sp.run(['g++','-O3','-std=c++17','-Wall','-Wextra','-Werror','alternate.cpp','-o',exe],check=True)
    result=sp.run([exe,'../eleven/kept12-14.actual',src],capture_output=True,check=True)
    assert result.stdout==P('intersect12.txt').read_bytes()
    assert list(map(int,result.stderr.split()))==[tally[k] for k in ('retained','tight','intersection')]
from paircheck import verify
assert verify(P('../eleven/kept12-14.actual'),raw,xs)==1917
print(tally)
