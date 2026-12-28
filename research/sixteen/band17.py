"""Lean proof for the reflected starts 616 through 629 at side seventeen."""
from certs16 import core,packet,HERE,json

def generate():
    data=json.loads((HERE/'band17.json').read_text())
    assert [t for t,r in data]==list(range(616,630))
    return core(17,0,11,10)+'''set_option maxHeartbeats 240000000 in
theorem attain (a : ℤ) (lo : 616 ≤ a) (hi : a ≤ 629) : 464 ∈ fixedSupport 17 a := by
  interval_cases a
'''+''.join(packet(17,t,row,0,11,10) for t,row in data)+'''
theorem sharp (a : ℤ) (lo : 616 ≤ endStart 17 a) (hi : endStart 17 a ≤ 629) :
    IsLeast (fixedSupport 17 a) 464 := by
  refine ⟨?_,fun s hs => ?_⟩
  · rw [folded 17 a]
    exact attain _ lo hi
  have low := staircase_lower (by decide : 3 ≤ 17) (by omega) hs
  have eq : allowance 17 a = 18 := by norm_num [allowance]; omega
  omega
end NumberCube.Span17
'''
if __name__=='__main__':print(generate(),end='')
