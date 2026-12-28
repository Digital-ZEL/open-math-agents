import UniformStarts

namespace NumberCube
open Finset

/-- A partial labeling preserves the distinction between different line supports. -/
private theorem partial_labels {P L : Type} [DecidableEq L] (U : Finset L)
    (I : P → Finset L) (hi : ∀ p, I p ⊆ U ∧ (I p).card = 3) (D : Finset P) :
    ∃ v : P → ℕ, (∀ p, 1 ≤ v p ∧ v p ≤ 3*(U.card - 3)+1) ∧
      ∀ i ∈ U, ∀ j ∈ U,
        (∑ p ∈ D, if i ∈ I p then v p else 0) = (∑ p ∈ D, if j ∈ I p then v p else 0) →
        ∀ p ∈ D, (i ∈ I p ↔ j ∈ I p) := by
  classical
  induction D using Finset.induction_on with
  | empty => exact ⟨fun _ => 1, fun _ => ⟨le_rfl, Nat.le_add_left 1 _⟩, by simp⟩
  | @insert p D hp ih =>
    obtain ⟨v,hv,sep⟩ := ih
    let S (i : L) := ∑ q ∈ D, if i ∈ I q then v q else 0
    let bad := (I p ×ˢ (U \ I p)).image (fun ij => S ij.2 - S ij.1)
    have small : bad.card ≤ 3*(U.card - 3) := by
      refine card_image_le.trans ?_
      rw [card_product, card_sdiff_of_subset (hi p).1, (hi p).2]
    have fresh : ∃ t ∈ Icc 1 (3*(U.card - 3)+1), t ∉ bad := by
      by_contra! h
      have z := card_le_card (show Icc 1 (3*(U.card - 3)+1) ⊆ bad from fun t ht => h t ht)
      rw [Nat.card_Icc] at z
      omega
    obtain ⟨t,ht,hfree⟩ := fresh
    let w (q : P) := if q = p then t else v q
    have hit (i : L) : (∑ q ∈ insert p D, if i ∈ I q then w q else 0) =
        (if i ∈ I p then t else 0) + S i := by
      rw [sum_insert hp]
      have he : w p = t := by simp [w]
      rw [he]
      apply congrArg (fun z : ℕ => (if i ∈ I p then t else 0) + z)
      refine sum_congr rfl fun q hq => ?_
      have ne : q ≠ p := by rintro rfl; contradiction
      simp [w,ne]
    have avoid (i j : L) (a : i ∈ I p) (b : j ∈ U) (c : j ∉ I p) : t + S i ≠ S j := by
      intro eq
      apply hfree
      exact mem_image.mpr ⟨(i,j),mem_product.mpr ⟨a,mem_sdiff.mpr ⟨b,c⟩⟩,
        show S j - S i = t by omega⟩
    refine ⟨w, ?_, ?_⟩
    · intro q
      unfold w
      split
      · exact mem_Icc.mp ht
      · exact hv q
    intro i a j b e
    rw [hit,hit] at e
    have agree : (i ∈ I p ↔ j ∈ I p) ∧ S i = S j := by
      by_cases x : i ∈ I p <;> by_cases y : j ∈ I p <;> simp [x,y] at e ⊢
      · exact e
      · exact (avoid i j x b y e).elim
      · exact (avoid j i y a x e.symm).elim
      · exact e
    intro q hq
    rcases mem_insert.mp hq with rfl | hq
    · exact agree.1
    exact sep i a j b agree.2 q hq

/-- Positive integer labels bounded solely by the number of lines.
    The conclusion is injectivity of the sums, with no prescribed interval. -/
theorem bounded_distinct_labels {P L : Type} [DecidableEq L] (U : Finset L)
    (I : P → Finset L) (D : Finset P)
    (hi : ∀ p, I p ⊆ U ∧ (I p).card = 3)
    (hs : ∀ i ∈ U, ∀ j ∈ U, (∀ p ∈ D, (i ∈ I p ↔ j ∈ I p)) → i = j) :
    ∃ v : P → ℕ, (∀ p, 1 ≤ v p ∧ v p ≤ 3*(U.card - 3)+1) ∧
      Set.InjOn (fun i => ∑ p ∈ D, if i ∈ I p then v p else 0) (↑U : Set L) := by
  obtain ⟨v,hv,h⟩ := partial_labels U I hi D
  exact ⟨v,hv,fun i a j b e => hs i a j b (h i a j b e)⟩

end NumberCube
