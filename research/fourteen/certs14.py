"""Regenerate the thirty-two finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-293, -266, -239, -212, -184, -157, -130, -103, -75, -48, -21, 7, 34, 61, 88, 116, 143, 170, 198, 225, 252, 279, 307, 334, 361, 389, 416, 443, 470, 498, 525, 552, 580]
def generate(i):
    assert 1<=i<=32
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side14.json').read_bytes()))
    bias=293 if lo<0 else 0
    bits=10 if end<=432 else 11
    text=core(14,bias,bits,10).replace('Span14',f'Fourteen{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 14 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(14,a,rows[a],bias,bits,10)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 14 a) (hi : endStart 14 a ≤ {end-1}) :
    max 294 (327 - allowance 14 a) ∈ fixedSupport 14 a := by
  have val : allowance 14 a = ((2*(588-endStart 14 a)+10)/27).toNat := by norm_num [allowance]
  rw [folded 14 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 14 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show max 294 (327 - ((2*(588-endStart 14 a)+10)/27).toNat) = {s} by omega]
    exact {name} (endStart 14 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Fourteen{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
