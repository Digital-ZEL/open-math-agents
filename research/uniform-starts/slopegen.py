"""Regenerate the order-four and order-five affine certificates."""
from pathlib import Path
from itertools import product
import json
root=Path(__file__).resolve().parent
def cert(n,data):
    entries={tuple(p):tuple(mb) for p,mb in data}
    assert len(entries)==len(data)==(5*n*n+2)//3
    pos=list(product(range(n),repeat=3))
    assert entries.keys()<=set(pos)
    assert all(type(m)==type(t)==int and m in (0,1) and 0<=t<256 and m+t>0 for m,t in entries.values())
    mask,vals=[sum(entries.get(p,(0,0))[k]<<(width*i) for i,p in enumerate(pos)) for k,width in enumerate((1,8))]
    sums=[tuple(sum(v[k] for p,v in entries.items() if p[:d]+p[d+1:]==ij) for k in range(2)) for d in range(3) for ij in product(range(n),repeat=2)]
    assert sorted(sums)==[(1,t) for t in range(3*n*n)]
    return f'''set_option maxHeartbeats 4000000 in
theorem latin_{['four','five'][n-4]} (a : ℤ) :
    ∃ C : Free.Array3 ℤ {n}, Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*(({n}:ℕ):ℤ)^2-1) ∧
      Free.support C ≤ {len(entries)} ∧ (0 ≤ a → ∀ i j k, 0 ≤ C i j k) :=
  Slope.sound {n} {hex(mask)}
    {hex(vals)} {len(entries)}
    (by decide +kernel) a
'''
def tail():
    src=json.loads((root/'slopes.json').read_text())
    return '\n'.join(cert(n,src[str(n)]) for n in (4,5))+'\nend NumberCube\n'
if __name__=='__main__':
    print(tail(),end='')
