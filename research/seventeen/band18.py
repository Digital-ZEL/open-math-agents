"""Regenerate the three side-eighteen intervals."""
from certs17 import core,packet,HERE,json
bands=[(474,486,504),(487,500,505),(501,513,506)]
def generate(i):
    lo,hi,s=bands[i-1]
    data=json.loads((HERE/'band18.json').read_text())
    assert [t for t,r in data]==list(range(474,514))
    name=f'Band18Part{i}'
    return core(18,0,11,10).replace('Span18',name)+f'''set_option maxHeartbeats 240000000 in
theorem attain (a : ℤ) (lo : {lo} ≤ a) (hi : a ≤ {hi}) : {s} ∈ fixedSupport 18 a := by
  interval_cases a
'''+''.join(packet(18,t,row,0,11,10) for t,row in data if lo<=t<=hi)+f'''
theorem sharp (a : ℤ) (lo : {lo} ≤ endStart 18 a) (hi : endStart 18 a ≤ {hi}) :
    IsLeast (fixedSupport 18 a) {s} := by
  refine ⟨?_,fun s hs => ?_⟩
  · rw [folded 18 a]
    exact attain _ lo hi
  have low := staircase_lower (by decide : 3 ≤ 18) (by omega) hs
  have eq : allowance 18 a = {540-s} := by norm_num [allowance]; omega
  omega
end NumberCube.{name}
'''
if __name__=='__main__':
    import sys
    print(generate(int(sys.argv[1])),end='')
