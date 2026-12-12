import Mathlib.Tactic.Linarith

/-! Pairwise rounding of twin-class occupancies in minimum-conflict selection.
The two classes have capacities A and B. The fixed outside selection gives
linear costs a,b. The cross coefficient w is zero or one in an unweighted
simple graph. The conclusion also holds for every nonnegative integer w. -/
namespace Selection

def price (a b w x y : ℤ) : ℤ := a*x + b*y + w*x*y

theorem round_pair (A B a b w x y : ℤ)
    (hx : 0 ≤ x) (hA : x ≤ A) (hy : 0 ≤ y) (hB : y ≤ B) (hw : 0 ≤ w) :
    ∃ u v : ℤ, 0 ≤ u ∧ u ≤ A ∧ 0 ≤ v ∧ v ≤ B ∧ u+v = x+y ∧
      (u = 0 ∨ u = A ∨ v = 0 ∨ v = B) ∧ price a b w u v ≤ price a b w x y := by
  by_cases h : a - b + w*(y-x) ≤ 0
  · let t := min (A-x) y
    have ht : 0 ≤ t := le_min (by omega) hy
    have hl : t ≤ A-x := min_le_left _ _
    have hr : t ≤ y := min_le_right _ _
    refine ⟨x+t,y-t,by omega,by omega,by omega,by omega,by omega,?_,?_⟩
    · unfold t
      omega
    · unfold price
      nlinarith only [mul_nonpos_of_nonneg_of_nonpos ht h, mul_nonneg hw (mul_self_nonneg t)]
  · let t := min x (B-y)
    have ht : 0 ≤ t := le_min hx (by omega)
    have hl : t ≤ x := min_le_left _ _
    have hr : t ≤ B-y := min_le_right _ _
    refine ⟨x-t,y+t,by omega,by omega,by omega,by omega,by omega,?_,?_⟩
    · unfold t
      omega
    · unfold price
      nlinarith only [mul_nonneg ht (le_of_not_ge h), mul_nonneg hw (mul_self_nonneg t)]

end Selection
