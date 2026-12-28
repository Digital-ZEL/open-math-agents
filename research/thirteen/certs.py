"""Regenerate the sixteen finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-253,-205,-157,-109,-61,-13,35,83,134,180,226,272,318,364,410,456,499]
def generate(i):
    assert 1<=i<=16
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side13.json').read_bytes()))
    bias=253 if lo<0 else 0
    text=core(13,bias,10,9).replace('Span13',f'Thirteen{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 13 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(13,a,rows[a],bias,10,9)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 13 a) (hi : endStart 13 a ≤ {end-1}) :
    (if endStart 13 a ≤ 0 then 253 else if endStart 13 a = 134 then 255 else max 254 (282 - allowance 13 a)) ∈ fixedSupport 13 a := by
  have val : allowance 13 a = ((2*(507-endStart 13 a)+10)/27).toNat := by norm_num [allowance]
  rw [folded 13 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 13 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show (if endStart 13 a ≤ 0 then 253 else if endStart 13 a = 134 then 255 else max 254 (282 - ((2*(507-endStart 13 a)+10)/27).toNat)) = {s} by split_ifs <;> omega]
    exact {name} (endStart 13 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Thirteen{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
