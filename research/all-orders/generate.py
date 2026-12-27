"""Deterministically turn sparse JSON into kernel-checkable tables."""
import itertools, json, sys
from pathlib import Path
from validate import read,verify

def packed(xs):
    b=max(1,max(xs).bit_length())
    val=0
    for x in reversed(xs):
        assert 0<=x<1<<b
        val=(val<<b)|x
    return f'field {b} {hex(val)}'

def data(n):
    rows=read(n)
    verify(n,rows)
    lines=[[] for _ in range(3*n*n)]
    for i,(p,_) in enumerate(rows):
        for d in range(3):
            a,b=p[:d]+p[d+1:]
            lines[(d*n+a)*n+b].append(i)
    sums=[sum(rows[j][1] for j in ids) for ids in lines]
    assert max(map(len,lines))<=2
    order=sorted(range(len(lines)),key=sums.__getitem__)
    weights=[v for p,v in rows]
    result={k:[p[d] for p,v in rows] for d,k in enumerate('xyz')}
    result['w']=weights
    result['partialSum']=list(itertools.accumulate(weights,initial=0))
    result['axis']=[j//(n*n) for j in order]
    result['u']=[j//n%n for j in order]
    result['v']=[j%n for j in order]
    result['left']=[(lines[j] or [0])[0] for j in order]
    result['right']=[(lines[j] or [0])[-1] for j in order]
    result['index']=sums
    return result

def table(n,ts):
    return f'def data{n} : Data where\n'+''.join(f'  {k} := {packed(v)}\n' for k,v in ts.items())+'\n'

def output(n):
    ts=data(n)
    s=len(ts['w'])
    d=(3*n*n-1).bit_length()
    return f'''import Packed
namespace NumberCube.Sparse

{table(n,ts)}set_option maxHeartbeats 4000000 in
theorem verified{n} : Exact (build (points {n} {s} data{n})) ∧
    support (build (points {n} {s} data{n})) = {s} := by
  exact certified {n} {s} data{n} {d} (by decide +kernel) (by decide)

end NumberCube.Sparse
'''

if __name__=='__main__':
    for ns in sys.argv[1:]:
        n=int(ns)
        Path(f'Case{n}.lean').write_text(output(n))
