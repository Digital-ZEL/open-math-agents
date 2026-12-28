from pathlib import Path as P
import sys,subprocess as sp,hashlib
def collect(n,m):
 keys=[]
 for i in range(m):
    f=P(str(n))/f'{i:03}'
    lines=f.with_suffix('.log').read_text().splitlines()
    assert lines[-1].startswith('summary ')
    items=f.with_suffix('.left').read_text().splitlines()
    assert len(items)==int(lines[-1].split()[2])
    keys.extend(items)
 assert len(keys)==len(set(keys))
 return sorted(keys)
if not __debug__:raise RuntimeError
assert collect(13,20)==[]
keys=collect(14,250)
P('pending.g6').write_text(''.join(k+'\n' for k in keys))
a=sp.run(['./full'],input=P('pending.g6').read_bytes(),capture_output=True,check=True)
P('weights14').write_bytes(a.stdout)
out=a.stdout.decode().splitlines()
assert keys==[l.split()[0] for l in out]
print(len(out),a.stderr.decode().strip())
assert all(l.split()[1] in ('0','2') for l in out)
