from trees import build, path, flat
from verify import reject
import json
from pathlib import Path

if __name__=='__main__':
    catalog=json.loads(Path(__file__).with_name('starts.json').read_text())
    assert sum(2*len(L) for L in catalog.values())==734366
    assert [w for u,i,j,w in path(676,74)]==[1,321]
    assert [w for u,i,j,w in path(676,29)]==[1,1]
    for n,t in [(6,1),(52,74),(52,1987),(52,1999),(52,76),(110,1),(210,1),(320,1)]:
        a=1-3*n*n-t
        A,B=build(n,t),build(n,a)
        assert B==[[p,-v] for p,v in A]
        A[1][1]+=1
        reject(n,t,A)
        B[1][0]=B[0][0]
        reject(n,a,B)
    for n,t in [(51,74),(52,1980),(52,-10091),(52,0)]:
        try: build(n,t)
        except ValueError: continue
        raise AssertionError((n,t))
    print('Eight pairs, sixteen corruptions and four excluded inputs passed.')
