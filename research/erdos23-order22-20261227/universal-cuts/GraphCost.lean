import Mathlib
/-! Count each monochromatic edge once, using an arbitrary order on the labels. -/
namespace GraphCost
open Finset
open scoped Classical
variable {V : Type} [LinearOrder V]

def fee (J S : Finset V) := min (J ∩ S).card (1 + (J \ S).card)
def Free (G : SimpleGraph V) (J : Finset V) := ∀ x ∈ J, ∀ y ∈ J, ¬ G.Adj x y
noncomputable def inside (G : SimpleGraph V) (T S : Finset V) :=
  ∑ x ∈ T, ∑ y ∈ T, if G.Adj x y ∧ (x ∈ S ↔ y ∈ S) then 1 else (0 : ℕ)
noncomputable def loss (G : SimpleGraph V) (T S : Finset V) :=
  ∑ x ∈ T, ∑ y ∈ T, if x < y ∧ G.Adj x y ∧ (x ∈ S ↔ y ∈ S) then 1 else (0 : ℕ)

lemma twice (G : SimpleGraph V) (T S : Finset V) : inside G T S = 2 * loss G T S := by
  unfold inside loss
  rw [two_mul]
  conv_rhs =>
    rhs
    rw [sum_comm]
  rw [← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  rw [← sum_add_distrib]
  refine sum_congr rfl fun y _ => ?_
  by_cases a : G.Adj x y
  · have b := a.symm
    rcases lt_or_gt_of_ne a.ne with h | h <;>
      simp [a,b,h,not_lt.mpr h.le,(show (y ∈ S ↔ x ∈ S) ↔ (x ∈ S ↔ y ∈ S) from iff_comm)]
  · have b : ¬ G.Adj y x := fun e => a e.symm
    simp [a,b]
end GraphCost
