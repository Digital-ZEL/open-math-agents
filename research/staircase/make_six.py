"""Regenerate the fully checked side-six intervals from the public constructor."""
from cubes import build,HERE
from build_tables import packet
def generate():
    base=(HERE.parent/'uniform-starts'/'FourOuter.lean').read_text()
    body=base[base.index('def Realized'):base.index('set_option maxHeartbeats')]
    body=body.replace('ℤ 4','ℤ 6').replace('a+47','a+107').replace('Fin 48','Fin 108').replace('Line 4','Line 6').replace('fixedSupport 4','fixedSupport 6')
    out="""import Staircase
import AllStarts
import Mathlib.Tactic.IntervalCases

namespace NumberCube.Six
open Finset

def decode (t : ℕ) : Free.Array3 ℤ 6 :=
  fun x y z => (Sparse.field 8 t (36*x.val+6*y.val+z.val) : ℤ)

def pick (p : ℕ) (k : Fin 108) : Line 6 :=
  let q := Sparse.field 7 p k.val
  (Sparse.wrap 3 (q/36), Sparse.wrap 6 (q/6), Sparse.wrap 6 q)

"""+body
    for l,h,s in [(69,81,58),(82,95,59)]:
        out+=f"""set_option maxHeartbeats 30000000 in
theorem band{s} (a : ℤ) (hl : {l} ≤ a) (hu : a ≤ {h}) : Realized a {s} := by
  interval_cases a
"""
        for a in range(l,h+1):out+=packet(6,a,build(6,a),s)
    return out+"""
end NumberCube.Six

namespace NumberCube

/-- Every starting interval with first sum at least 69, and every
    reflection of one of these intervals. -/
theorem six_tail (a : ℤ) (h : 69 ≤ endStart 6 a) :
    IsLeast (fixedSupport 6 a)
      (if endStart 6 a ≤ 81 then 58 else if endStart 6 a ≤ 95 then 59 else 60) := by
  by_cases far : 96 ≤ endStart 6 a
  · rw [if_neg (by omega), if_neg (by omega)]
    exact tail_minimum 6 (by decide) a (by norm_num; omega)
  have hlow (s : ℕ) (hs : s ∈ fixedSupport 6 a) :
      60 ≤ s + ((2*(108-endStart 6 a)+1)/27).toNat := by
    have hh := staircase_lower (by decide : 3 ≤ 6) (by omega) hs
    norm_num [allowance] at hh
    exact hh
  split
  · next h1 =>
    refine ⟨?_,fun s hs => ?_⟩
    · rw [folded 6 a]
      exact Six.attain (Six.band58 _ h h1)
    have := hlow s hs
    omega
  · next h1 =>
    rw [if_pos (by omega)]
    refine ⟨?_,fun s hs => ?_⟩
    · rw [folded 6 a]
      exact Six.attain (Six.band59 _ (by omega) (by omega))
    have := hlow s hs
    omega

end NumberCube
"""
if __name__=='__main__':print(generate(),end='')
