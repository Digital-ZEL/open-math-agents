"""Regenerate the twelve finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-215,-162,-109,-56,-3,50,103,156,209,262,315,368,420]
def generate(i):
    assert 1<=i<=12
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side12.json').read_bytes()))
    bias=215 if lo<0 else 0
    text=core(12,bias,10,9).replace('Span12',f'Twelve{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 12 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(12,a,rows[a],bias,10,9)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 12 a) (hi : endStart 12 a ≤ {end-1}) :
    max 216 (240 - allowance 12 a) ∈ fixedSupport 12 a := by
  have val : allowance 12 a = ((2*(432-endStart 12 a)+1)/27).toNat := by norm_num [allowance]
  rw [folded 12 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 12 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show max 216 (240 - ((2*(432-endStart 12 a)+1)/27).toNat) = {s} by omega]
    exact {name} (endStart 12 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Twelve{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
