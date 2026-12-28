"""Regenerate the sixty-four finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-383, -366, -348, -330, -312, -294, -276, -258, -241, -223, -205, -187, -169, -151, -133, -116, -98, -80, -62, -44, -26, -8, 9, 27, 45, 63, 81, 99, 117, 134, 152, 170, 188, 206, 224, 242, 259, 277, 295, 313, 331, 349, 367, 384, 402, 420, 438, 456, 474, 492, 509, 527, 545, 563, 581, 599, 617, 634, 652, 670, 688, 706, 724, 742, 760]
def generate(i):
    assert 1<=i<=64
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side16.json').read_bytes()))
    bias=383 if lo<0 else 0
    bits=10 if end<=250 and i not in (16,17,19,21) else 11
    text=core(16,bias,bits,10).replace('Span16',f'Sixteen{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 16 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(16,a,rows[a],bias,bits,10)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 16 a) (hi : endStart 16 a ≤ {end-1}) :
    max 384 (427 - allowance 16 a) ∈ fixedSupport 16 a := by
  have val : allowance 16 a = ((2*(768-endStart 16 a)+10)/27).toNat := by norm_num [allowance]
  rw [folded 16 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 16 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show max 384 (427 - ((2*(768-endStart 16 a)+10)/27).toNat) = {s} by omega]
    exact {name} (endStart 16 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Sixteen{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
