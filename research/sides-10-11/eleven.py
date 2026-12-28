"""Regenerate the eight finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-181,-114,-47,20,87,154,221,288,355]
def generate(i):
    assert 1<=i<=8
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side11.json').read_bytes()))
    text=core(11,182,10,9).replace('Span11',f'Eleven{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 11 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(11,a,rows[a],182,10,9)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 11 a) (hi : endStart 11 a ≤ {end-1}) :
    (if endStart 11 a ≤ 0 then 181 else if endStart 11 a = 98 then 183 else max 182 (202 - allowance 11 a)) ∈ fixedSupport 11 a := by
  have val : allowance 11 a = ((2*(363-endStart 11 a)+10)/27).toNat := by norm_num [allowance]
  rw [folded 11 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 11 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show (if endStart 11 a ≤ 0 then 181 else if endStart 11 a = 98 then 183 else max 182 (202 - ((2*(363-endStart 11 a)+10)/27).toNat)) = {s} by split_ifs <;> omega]
    exact {name} (endStart 11 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Eleven{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
