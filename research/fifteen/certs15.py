"""Regenerate the forty finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-337+25*i for i in range(41)]
def generate(i):
    assert 1<=i<=40
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side15.json').read_bytes()))
    bias=337 if lo<0 else 0
    bits=10 if end<=340 else 11
    text=core(15,bias,bits,10).replace('Span15',f'Fifteen{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 15 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(15,a,rows[a],bias,bits,10)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 15 a) (hi : endStart 15 a ≤ {end-1}) :
    (if endStart 15 a ≤ 0 then 337 else if endStart 15 a = 176 then 339 else max 338 (375 - allowance 15 a)) ∈ fixedSupport 15 a := by
  have val : allowance 15 a = ((2*(675-endStart 15 a)+1)/27).toNat := by norm_num [allowance]
  rw [folded 15 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 15 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show (if endStart 15 a ≤ 0 then 337 else if endStart 15 a = 176 then 339 else max 338 (375 - ((2*(675-endStart 15 a)+1)/27).toNat)) = {s} by split_ifs <;> omega]
    exact {name} (endStart 15 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Fifteen{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
