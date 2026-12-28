"""Emit the positive witnesses at side nine for direct kernel computation."""
from itertools import product
import sys
from expand import build,HERE
def packet(a,k):
    pts=dict(build(9,a))
    assert len(pts)==135-k and all(0<v<512 for v in pts.values())
    inverse={}
    for d,i,j in product(range(3),range(9),range(9)):
        s=sum(pts.get((i,j)[:d]+(x,)+(i,j)[d:],0) for x in range(9))
        inverse[s]=d*81+9*i+j
    assert set(inverse)==set(range(a,a+243))
    t=sum(v<<(9*(81*x+9*y+z)) for (x,y,z),v in pts.items())
    p=sum(inverse[a+i]<<(8*i) for i in range(243))
    return f'  · exact verified {a} {135-k}\n      {hex(t)}\n      {hex(p)}\n      (by decide +kernel)\n'
def common():
    s=(HERE.parent/'staircase/SixTail.lean').read_text()
    s=s[s.index('namespace NumberCube.Six'):s.index('set_option maxHeartbeats')]
    for a,b in [('NumberCube.Six','NumberCube.Nine'),('ℤ 6','ℤ 9'),('ℕ 6','ℕ 9'),('Line 6','Line 9'),('field 8','field 9'),('field 7','field 8'),('36*x.val+6*y.val','81*x.val+9*y.val'),('Fin 108','Fin 243'),('q/36','q/81'),('wrap 6 (q/6)','wrap 9 (q/9)'),('wrap 6 q','wrap 9 q'),('a+107','a+242'),('fixedSupport 6','fixedSupport 9')]:
        s=s.replace(a,b)
    s=s.replace('by rw [hr]; congr 1; norm_num; ring','hr.trans (congrArg (fun z : ℤ => Icc a z) (show a+242 = a+3*(9:ℤ)^2-1 by ring))')
    return 'import CubeIntervals\nset_option maxHeartbeats 4000000\n\n'+s+'end NumberCube.Nine\n'
def generate(k):
    lhs=243-27*(k+1)//2+1
    rhs=243-27*k//2
    if k==9:lhs,rhs=0,4
    target='122-3*j' if k==9 else 'j'
    out=f"""import NineCore

namespace NumberCube.Nine
set_option maxHeartbeats 80000000 in
theorem row{k} (j : ℤ) (hl : {lhs} ≤ j) (hu : j ≤ {rhs}) :
    Realized ({target}) {135-k} := by
  interval_cases j
"""
    for a in range(lhs,rhs+1):out+=packet(122-3*a if k==9 else a,k)
    return out+'\nend NumberCube.Nine\n'
if __name__=='__main__':
    print(common() if sys.argv[1]=='base' else generate(int(sys.argv[1])),end='')
