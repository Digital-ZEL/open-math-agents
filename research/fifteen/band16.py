"""Lean proof for the reflected starts 544 through 557 at side sixteen."""
from certs15 import core,packet,HERE,json

def generate():
    data=json.loads((HERE/'band16.json').read_text())
    assert [t for t,r in data]==list(range(544,558))
    return core(16,0,11,10)+'''set_option maxHeartbeats 240000000 in
theorem attain (a : ℤ) (lo : 544 ≤ a) (hi : a ≤ 557) : 411 ∈ fixedSupport 16 a := by
  interval_cases a
'''+''.join(packet(16,t,row,0,11,10) for t,row in data)+'''
theorem sharp (a : ℤ) (lo : 544 ≤ endStart 16 a) (hi : endStart 16 a ≤ 557) :
    IsLeast (fixedSupport 16 a) 411 := by
  refine ⟨?_,fun s hs => ?_⟩
  · rw [folded 16 a]
    exact attain _ lo hi
  have low := staircase_lower (by decide : 3 ≤ 16) (by omega) hs
  have eq : allowance 16 a = 16 := by norm_num [allowance]; omega
  omega
end NumberCube.Span16
'''
if __name__=='__main__':print(generate(),end='')
