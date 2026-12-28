import BranchCut
namespace BranchCut
open BaseCut Finset
variable {n : ℕ}

theorem complete (g : Graph n) (ok : Part n → Bool)
    (valid : ∀ J, free (rel g) J → ok J = true)
    (k : ℕ) (U : Part n) (room : U.card ≤ k) : check g ok k U = true := by
  have hit {U : Part n} (fail : ¬ ok U = true) : (hot g U).Nonempty := by
    by_contra no
    apply fail
    apply valid
    intro x hx y hy he
    exact no ⟨x,mem_filter.mpr ⟨hx,y,hy,he⟩⟩
  induction k generalizing U with
  | zero =>
    rw [check]
    by_contra bad
    obtain ⟨x,h⟩ := hit bad
    have := card_pos.mpr (show U.Nonempty from ⟨x,(mem_filter.mp h).1⟩)
    omega
  | succ k ih =>
    rw [check]
    split
    · rfl
    rename_i bad
    rw [dif_pos (hit bad)]
    let x := (hot g U).min' (hit bad)
    have hx : x ∈ hot g U := min'_mem _ _
    obtain ⟨mem,y,hy,edge⟩ := mem_filter.mp hx
    apply (Bool.and_eq_true _ _).mpr
    constructor
    · apply ih
      have := card_erase_lt_of_mem mem
      change (U.erase x).card ≤ k
      omega
    · apply ih
      have lt : (U.filter fun z => g x z = false).card < U.card := by
        apply card_lt_card
        refine ⟨filter_subset _ _,?_⟩
        intro sub
        have := (mem_filter.mp (sub hy)).2
        simp [edge] at this
      change (U.filter fun z => g x z = false).card ≤ k
      omega

theorem exactTest (g : Graph n) (a : ℕ) :
    (∃ C w, test g a C w = true) ↔ Weights (rel g) a := by
  constructor
  · rintro ⟨C,w,h⟩
    exact sound g a C w h
  · rintro ⟨C,w,h⟩
    refine ⟨C,w,?_⟩
    unfold test
    dsimp only
    apply complete
    · intro J hj
      have t := h J hj
      simp only [Nat.mul_add,sum_add_distrib] at t
      simp only [decide_eq_true_eq,loss_eq,fee]
      exact t
    · simp
end BranchCut
