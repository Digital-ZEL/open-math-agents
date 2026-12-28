import BranchExact
namespace BranchCut
open BaseCut Finset
variable {n : ℕ}

/-- Same cuts and weights as the maximal-set check used in both reductions. -/
theorem fixed (g : Graph n) (a : ℕ) (C : Finset (Part n)) (w : Part n → ℕ) :
    test g a C w = true ↔ ∀ M, largest (rel g) M →
      (∑ S ∈ C, w S * (cost (rel g) S + a * (2 * price M S))) < ∑ S ∈ C, w S * 36 := by
  unfold test
  dsimp only
  constructor
  · intro pass M hm
    have d := bound g _ ?_ n univ pass M (subset_univ _) hm.1
    · simp only [decide_eq_true_eq,loss_eq] at d
      simp only [Nat.mul_add,sum_add_distrib]
      exact d
    · intro K U sub
      simp only [decide_eq_true_eq]
      intro hu
      refine lt_of_le_of_lt (Nat.add_le_add_left ?_ _) hu
      exact sum_le_sum fun S _ => Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _
        (Nat.mul_le_mul_left _ (BaseCut.mono sub S)))
  · intro h
    apply complete
    · intro J hj
      obtain ⟨M,sub,hm⟩ := BaseCut.extend _ J hj
      simp only [decide_eq_true_eq,loss_eq,fee]
      rw [← sum_add_distrib]
      refine lt_of_le_of_lt (sum_le_sum ?_) (h M hm)
      intro S _
      rw [← Nat.mul_add]
      exact Nat.mul_le_mul_left _ (Nat.add_le_add_left (Nat.mul_le_mul_left _
        (Nat.mul_le_mul_left _ (BaseCut.mono sub S))) _)
    · simp
end BranchCut
