"""Regenerate the 163 finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-599, -589, -578, -567, -556, -545, -534, -523, -512, -501, -490, -479, -468, -457, -446, -435, -424, -413, -402, -391, -380, -369, -358, -347, -336, -325, -314, -303, -292, -281, -270, -259, -248, -237, -226, -215, -204, -193, -182, -171, -160, -149, -138, -127, -116, -105, -94, -83, -72, -61, -50, -39, -28, -17, -6, 5, 16, 27, 38, 49, 60, 71, 82, 93, 104, 115, 126, 137, 148, 159, 170, 181, 192, 203, 214, 225, 236, 247, 258, 269, 280, 291, 301, 312, 323, 334, 345, 356, 367, 378, 389, 400, 411, 422, 433, 444, 455, 466, 477, 488, 499, 510, 521, 532, 543, 554, 565, 576, 587, 598, 609, 620, 631, 642, 653, 664, 675, 686, 697, 708, 719, 730, 741, 752, 763, 774, 785, 796, 807, 818, 829, 840, 851, 862, 873, 884, 895, 906, 917, 928, 939, 950, 961, 972, 983, 994, 1005, 1016, 1027, 1038, 1049, 1060, 1071, 1082, 1093, 1104, 1115, 1126, 1137, 1148, 1159, 1170, 1181, 1192]
def generate(i):
    assert 1<=i<=163
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side20.json').read_bytes()))
    bias=599 if lo<0 else 0
    bits=11 if end<=849 else 12
    text=core(20,bias,bits,11).replace('Span20',f'Twenty{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 20 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(20,a,rows[a],bias,bits,11)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 20 a) (hi : endStart 20 a ≤ {end-1}) :
    max 600 (667 - allowance 20 a) ∈ fixedSupport 20 a := by
  have val : allowance 20 a = ((2*(1200-endStart 20 a)+10)/27).toNat := by norm_num [allowance]
  rw [folded 20 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 20 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show max 600 (667 - ((2*(1200-endStart 20 a)+10)/27).toNat) = {s} by omega]
    exact {name} (endStart 20 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Twenty{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
