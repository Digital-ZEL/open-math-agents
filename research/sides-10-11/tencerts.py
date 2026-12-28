"""Regenerate the five finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-149,-60,30,117,198,292]
def generate(i):
    assert 1<=i<=5
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side10.json').read_bytes()))
    text=core(10,150,10,9).replace('Span10',f'Ten{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 10 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(10,a,rows[a],150,10,9)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 10 a) (hi : endStart 10 a ≤ {end-1}) :
    max 150 (167 - allowance 10 a) ∈ fixedSupport 10 a := by
  have val : allowance 10 a = ((2*(300-endStart 10 a)+10)/27).toNat := by norm_num [allowance]
  rw [folded 10 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 10 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show max 150 (167 - ((2*(300-endStart 10 a)+10)/27).toNat) = {s} by omega]
    exact {name} (endStart 10 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Ten{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
