"""Regenerate the hundred finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-485, -471, -457, -442, -428, -413, -399, -384, -370, -355, -341, -327, -312, -298, -283, -269, -254, -240, -225, -211, -196, -182, -168, -153, -139, -124, -110, -95, -81, -66, -52, -38, -23, -9, 6, 20, 35, 49, 64, 78, 93, 107, 121, 136, 150, 165, 179, 194, 208, 223, 237, 251, 266, 280, 295, 309, 324, 338, 353, 367, 382, 396, 410, 425, 439, 454, 468, 483, 497, 512, 526, 540, 555, 569, 584, 598, 613, 627, 642, 656, 671, 685, 699, 714, 728, 743, 757, 772, 786, 801, 815, 829, 844, 858, 873, 887, 902, 916, 931, 945, 960]
def generate(i):
    assert 1<=i<=100
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side18.json').read_bytes()))
    bias=485 if lo<0 else 0
    bits=11
    text=core(18,bias,bits,10).replace('Span18',f'Eighteen{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 18 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(18,a,rows[a],bias,bits,10)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 18 a) (hi : endStart 18 a ≤ {end-1}) :
    max 486 (540 - allowance 18 a) ∈ fixedSupport 18 a := by
  have val : allowance 18 a = ((2*(972-endStart 18 a)+1)/27).toNat := by norm_num [allowance]
  rw [folded 18 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 18 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show max 486 (540 - ((2*(972-endStart 18 a)+1)/27).toNat) = {s} by omega]
    exact {name} (endStart 18 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Eighteen{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
