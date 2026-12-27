import Recipe
import FiniteRange
import Numbering
import Lift

namespace NumberCube
open Geometry

/-- The construction at large odd orders, including placement of every cell. -/
theorem sharp_large_odd (n : ℕ) (hn : 47 ≤ n) (ho : n % 2 = 1) :
    ∃ C : Box n, Exact C ∧ support C = (if n=3 then 14 else (6*n^2+1)/4) := by
  obtain ⟨r,b,Q,hr,hl,hu,he,hworks,hq,hsize,_,hlabels⟩ := odd_parameters n hn ho
  obtain ⟨v,hv,hzero⟩ := assembly r b hr hl hu hworks
  obtain ⟨w,hw⟩ := assign r b (boxes r b) Q hu hq
  have ha : Fintype.card (Alphabet r (b+2)) = n := (card_alphabet r b).trans he.symm
  have hi : Fintype.card (Marks r b (boxes r b)) = (if n=3 then 14 else (6*n^2+1)/4) := by
    rw [card_marks,if_neg (by omega)]
    change Q = b*(b+3)+42*r+boxes r b at hq
    rw [← hq,hsize]
  exact lift_ring ha hi v _ (succ_ne _ _ _) hv hzero w fun k h1 h2 =>
    hw k (hlabels k h1 h2)

/-- Every cube order at least two attains the minimum with consecutive sums.
Even if signed entries and gaps between sums are allowed, no smaller support
is possible. At order three the exact minimum is one higher than the formula. -/
theorem sharp_all (n : ℕ) (hn : 2 ≤ n) :
    (∃ C : Box n, Exact C ∧ support C = (if n=3 then 14 else 3*n^2/2)) ∧
    (∀ C : Free.Array3 ℤ n, Free.Distinct C →
      (if n=3 then 14 else 3*n^2/2) ≤ Free.support C) := by
  rw [show 3*n^2/2 = (6*n^2+1)/4 by omega]
  by_cases h : n ≤ 46 ∨ n % 2 = 0
  · exact sharp_finite n hn h
  exact ⟨sharp_large_odd n (by omega) (by omega), Free.min_support n⟩

end NumberCube
