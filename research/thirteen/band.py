"""Lean proof for the reflected starts 472 through 485 at side fourteen."""
from certs import core,packet,HERE,json

def generate():
    data=json.loads((HERE/'band14.json').read_text())
    assert [t for t,r in data]==list(range(472,486))
    return core(14,0,11,10)+'''set_option maxHeartbeats 240000000 in
theorem attain (a : ℤ) (lo : 472 ≤ a) (hi : a ≤ 485) : 319 ∈ fixedSupport 14 a := by
  interval_cases a
'''+''.join(packet(14,t,row,0,11,10) for t,row in data)+'''
theorem sharp (a : ℤ) (lo : 472 ≤ endStart 14 a) (hi : endStart 14 a ≤ 485) :
    IsLeast (fixedSupport 14 a) 319 := by
  refine ⟨?_,fun s hs => ?_⟩
  · rw [folded 14 a]
    exact attain _ lo hi
  have low := staircase_lower (by decide : 3 ≤ 14) (by omega) hs
  have eq : allowance 14 a = 8 := by norm_num [allowance]; omega
  omega
end NumberCube.Span14
'''
if __name__=='__main__':print(generate(),end='')
