"""Regenerate the 135 finite Lean modules with the preceding package's certificate encoder."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'boundary'))
from pack_rows import core,packet
bounds=[-541, -530, -518, -506, -494, -482, -470, -458, -446, -434, -422, -410, -398, -386, -374, -362, -350, -338, -326, -314, -302, -290, -278, -266, -254, -242, -230, -218, -206, -194, -182, -170, -158, -146, -135, -123, -111, -99, -87, -75, -63, -51, -39, -27, -15, -3, 9, 21, 33, 45, 57, 69, 81, 93, 105, 117, 129, 141, 153, 165, 177, 189, 201, 213, 225, 237, 249, 261, 272, 284, 296, 308, 320, 332, 344, 356, 368, 380, 392, 404, 416, 428, 440, 452, 464, 476, 488, 500, 512, 524, 536, 548, 560, 572, 584, 596, 608, 620, 632, 644, 656, 668, 679, 691, 703, 715, 727, 739, 751, 763, 775, 787, 799, 811, 823, 835, 847, 859, 871, 883, 895, 907, 919, 931, 943, 955, 967, 979, 991, 1003, 1015, 1027, 1039, 1051, 1063, 1075]
def generate(i):
    assert 1<=i<=135
    lo,end=bounds[i-1:i+1]
    rows=dict(json.loads((HERE/'side19.json').read_bytes()))
    bias=541 if lo<0 else 0
    bits=11 if end<=966 else 12
    text=core(19,bias,bits,11).replace('Span19',f'Nineteen{i}')
    parts=[]
    while lo<end:
        hi=lo
        s=len(rows[lo])
        while hi<min(lo+11,end-1) and len(rows[hi+1])==s:hi+=1
        name='part'+str(len(parts))
        text+=f'''set_option maxHeartbeats 240000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport 19 a := by
  interval_cases a
'''
        for a in range(lo,hi+1):text+=packet(19,a,rows[a],bias,bits,11)
        text+='\n'
        parts.append((lo,hi,s,name))
        lo=hi+1
    text+=f'''theorem attained (a : ℤ) (lo : {bounds[i-1]} ≤ endStart 19 a) (hi : endStart 19 a ≤ {end-1}) :
    (if endStart 19 a ≤ 0 then 541 else if endStart 19 a = 278 then 543 else max 542 (602 - allowance 19 a)) ∈ fixedSupport 19 a := by
  have val : allowance 19 a = ((2*(1083-endStart 19 a)+10)/27).toNat := by norm_num [allowance]
  rw [folded 19 a,val]
'''
    for j,(lo,hi,s,name) in enumerate(parts):
        if j+1<len(parts):text+=f'  by_cases h{j} : endStart 19 a ≤ {hi}\n  · '
        else:text+='  '
        text+=f'''rw [show (if endStart 19 a ≤ 0 then 541 else if endStart 19 a = 278 then 543 else max 542 (602 - ((2*(1083-endStart 19 a)+10)/27).toNat)) = {s} by split_ifs <;> omega]
    exact {name} (endStart 19 a) (by omega) (by omega)
'''.replace('    exact','  exact' if j+1==len(parts) else '    exact')
    return text+f'\nend NumberCube.Nineteen{i}\n'
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
