"""Regenerate the seventy-six finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-433+17*i for i in range(77)]
def generate(i):
    assert 1<=i<=76
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side17.json').read_bytes()))
    bias=433 if lo<0 else 0
    bits=11
    text=core(17,bias,bits,10).replace('Span17',f'Seventeen{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 17 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(17,a,rows[a],bias,bits,10)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 17 a) (hi : endStart 17 a ≤ {end-1}) :
    (if endStart 17 a ≤ 0 then 433 else if endStart 17 a = 224 then 435 else max 434 (482 - allowance 17 a)) ∈ fixedSupport 17 a := by
  have val : allowance 17 a = ((2*(867-endStart 17 a)+10)/27).toNat := by norm_num [allowance]
  rw [folded 17 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 17 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show (if endStart 17 a ≤ 0 then 433 else if endStart 17 a = 224 then 435 else max 434 (482 - ((2*(867-endStart 17 a)+10)/27).toNat)) = {s} by split_ifs <;> omega]
    exact {name} (endStart 17 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Seventeen{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
