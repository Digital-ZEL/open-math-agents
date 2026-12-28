import BaseCut
/-! A certificate only needs to cover inclusion-maximal independent sets. -/
namespace BaseCut
open Finset
open scoped Classical
variable {n : ℕ}

def largest (H : Matrix n) (M : Part n) : Prop :=
  free H M ∧ ∀ K, free H K → M ⊆ K → K = M

lemma extend (H : Matrix n) (J : Part n) (h : free H J) :
    ∃ M, J ⊆ M ∧ largest H M := by
  let F := (univ : Finset (Part n)).filter fun K => J ⊆ K ∧ free H K
  have ne : F.Nonempty := ⟨J,mem_filter.mpr ⟨mem_univ _,Subset.rfl,h⟩⟩
  obtain ⟨M,hm,top⟩ := exists_max_image F card ne
  obtain ⟨s,f⟩ := (mem_filter.mp hm).2
  refine ⟨M,s,f,?_⟩
  intro K g t
  exact (eq_of_subset_of_card_le t (top K (mem_filter.mpr ⟨mem_univ _,s.trans t,g⟩))).symm

lemma mono {J M : Part n} (s : J ⊆ M) (S : Part n) : price J S ≤ price M S := by
  apply min_le_min
  · apply card_le_card
    intro x hx
    exact mem_inter.mpr ⟨s (mem_inter.mp hx).1,(mem_inter.mp hx).2⟩
  · apply Nat.add_le_add_left
    apply card_le_card
    intro x hx
    exact mem_sdiff.mpr ⟨s (mem_sdiff.mp hx).1,(mem_sdiff.mp hx).2⟩

theorem sufficient (H : Matrix n) (a : ℕ) (C : Finset (Part n)) (w : Part n → ℕ)
    (checks : ∀ M, largest H M →
      (∑ S ∈ C, w S * (cost H S + a * (2 * price M S))) < ∑ S ∈ C, w S * 36) :
    Weights H a := by
  refine ⟨C,w,?_⟩
  intro J h
  obtain ⟨M,s,g⟩ := extend H J h
  refine lt_of_le_of_lt (sum_le_sum ?_) (checks M g)
  intro S _
  exact Nat.mul_le_mul_left _ (Nat.add_le_add_left (Nat.mul_le_mul_left _
    (Nat.mul_le_mul_left _ (mono s S))) _)
end BaseCut
