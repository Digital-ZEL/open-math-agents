"""Regenerate the three side-nineteen intervals."""
from certs18 import core,packet,HERE,json
bands=[(792,804,581),(805,818,582),(819,831,583)]
def generate(i):
    lo,hi,s=bands[i-1]
    data=json.loads((HERE/'band19.json').read_text())
    assert [t for t,r in data]==list(range(792,832))
    name=f'Band19Part{i}'
    return core(19,0,11,11).replace('Span19',name)+f'''set_option maxHeartbeats 240000000 in
theorem attain (a : ℤ) (lo : {lo} ≤ a) (hi : a ≤ {hi}) : {s} ∈ fixedSupport 19 a := by
  interval_cases a
'''+''.join(packet(19,t,row,0,11,11) for t,row in data if lo<=t<=hi)+f'''
theorem sharp (a : ℤ) (lo : {lo} ≤ endStart 19 a) (hi : endStart 19 a ≤ {hi}) :
    IsLeast (fixedSupport 19 a) {s} := by
  refine ⟨?_,fun s hs => ?_⟩
  · rw [folded 19 a]
    exact attain _ lo hi
  have low := staircase_lower (by decide : 3 ≤ 19) (by omega) hs
  have eq : allowance 19 a = {602-s} := by norm_num [allowance]; omega
  omega
end NumberCube.{name}
'''
if __name__=='__main__':
    import sys
    print(generate(int(sys.argv[1])),end='')
