import UniformStarts

namespace NumberCube
open Finset

/-- Two disjoint blocks of total length L with C missing integers between them. -/
def inBlocks (C L e x : ℤ) : Prop :=
  (0 ≤ x ∧ x < L-e) ∨ (L-e+C ≤ x ∧ x < L+C)

def upperMark (L e x : ℤ) : ℤ := if L-e ≤ x then 1 else 0

private def crossing (C w : ℤ) : ℤ :=
  if C < w then 1 else if w < -C then -1 else 0

private theorem charge {C L e x w : ℤ} (gap : L ≤ C) (lo : 0 ≤ e) (hi : e ≤ L)
    (hx : inBlocks C L e x) (hy : inBlocks C L e (x+w)) :
    upperMark L e (x+w) = upperMark L e x + crossing C w := by
  unfold inBlocks at hx hy
  unfold upperMark crossing
  split_ifs <;> omega

/-- Double lines are indexed both by three slots per hidden cell and
    by two slots per anchor. Count singleton and double sums in the upper
    block, allowing arbitrary signed anchor values and hidden offsets. -/
theorem separated_count {A H : Type} [Fintype A] [Fintype H]
    (link : H × Fin 3 ≃ A × Fin 2) (x : A → ℤ) (w : H → ℤ)
    {C L e : ℤ} (gap : L ≤ C) (lo : 0 ≤ e) (hi : e ≤ L)
    (hx : ∀ a, inBlocks C L e (x a))
    (hy : ∀ h i, inBlocks C L e (x (link (h,i)).1 + w h)) :
    (3 : ℤ) ∣ (∑ a, upperMark L e (x a)) +
      ∑ h, ∑ i : Fin 3, upperMark L e (x (link (h,i)).1 + w h) := by
  have twice := link.sum_comp (fun p => upperMark L e (x p.1))
  rw [Fintype.sum_prod_type, Fintype.sum_prod_type] at twice
  simp only [Fin.sum_univ_two, sum_add_distrib] at twice
  have hit (h : H) (i : Fin 3) := charge gap lo hi (hx _) (hy h i)
  simp_rw [hit, sum_add_distrib]
  rw [twice]
  refine ⟨(∑ a, upperMark L e (x a)) + ∑ h, crossing C (w h), ?_⟩
  simp only [Fin.sum_univ_three, sum_add_distrib]
  ring

end NumberCube
