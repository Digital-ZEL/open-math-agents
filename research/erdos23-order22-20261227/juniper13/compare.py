from pathlib import Path as P
import json,tempfile,subprocess as sp,sys
from erdos23_chain import apply
if not __debug__:raise RuntimeError
sys.path.insert(0,'../prefixaudit')
from remaining import compare
n=13
_,raw=compare(P('..'),n)
for folder in ['maple13', 'pine13', 'alder13', 'beech13', 'larch13', 'hazel13', 'cypress13']:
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
