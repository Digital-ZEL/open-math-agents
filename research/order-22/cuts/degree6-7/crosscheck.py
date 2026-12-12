"""Run both algorithms on identical inputs. Exercise the real failure path
with a zero target on a 7-regular, saturated, non-bipartite circulant."""
from pathlib import Path
from itertools import combinations
import subprocess as sp, tempfile, os, json, sys
def graph():
    jumps={1,17,5,21,8,11,14}
    A=[{(x+j)%22 for j in jumps} for x in range(22)]
    assert all(bool(A[i]&A[j])==(j not in A[i]) for i,j in combinations(range(22),2))
    T=sorted(set(range(1,22))-A[0])
    bits=''.join(str(int(T[i] in A[T[j]])) for j in range(len(T)) for i in range(j))
    assert bits.count('1')==28
    bits+='0'*(-len(bits)%6)
    g='M'+''.join(chr(int(bits[k:k+6],2)+63) for k in range(0,len(bits),6))
    return (g+'\n').encode()
def test():
    if not __debug__:raise RuntimeError('Enable assertions')
    g=graph()
    p=sp.run(['./fast','14'],input=g,capture_output=True,check=True)
    assert p.stdout in [b'',g] and sum(map(int,p.stderr.split()[:10]))==1
    q=sp.run(['./finish','14'],input=g,capture_output=True,check=True)
    assert not q.stdout
    print('Saturated circulant',g.strip(),p.stderr.strip(),q.stderr.strip())
    with tempfile.TemporaryDirectory() as t:
        # Tighten the target all the way to bipartiteness for both searches.
        for f in ['pass.cpp','branch.inc','extra.inc','finish.cpp']:
            s=Path(f).read_text().replace('18','1').replace('17','0')
            if f=='finish.cpp':s=s.replace('if(m<1 ||','if(m<18 ||')
            Path(t,f).write_text(s)
        for f in ['pass','finish']:
            sp.run(['g++','-std=c++17','-O2',str(Path(t,f+'.cpp')),'-o',str(Path(t,f))],check=True)
            bad=sp.run([str(Path(t,f)),'14'],input=g,capture_output=True)
            assert bad.returncode==(1 if f=='finish' else 0) and bad.stdout==g,(f,bad)
            print('Zero-loss negative control:',f,bad.stderr.decode().strip())
    # Sampled cross-check against the second independent search.
    for n in (14,15):
        path=Path('sample-'+str(n)+'.g6')
        data=path.read_bytes()
        cnt=data.count(b'\n')
        assert cnt==10000
        first=sp.run(['./fast',str(n)],input=data,capture_output=True,check=True)
        second=sp.run(['./finish',str(n)],input=data,capture_output=True,check=True)
        assert sum(map(int,first.stderr.split()[:10]))==cnt and not second.stdout
        print(n,first.stderr.decode().strip(),second.stderr.decode().strip())
if __name__=='__main__':test()
