import Mathlib

/- Local optimality for a pair (u, u + d), d > 0. S holds all unpaired
labels. F holds the endpoints of the other pairs. The upper bound b applies
to u, so it is the last label of the ambient interval minus d. -/
namespace ShiftWindow
open Finset
set_option maxHeartbeats 1500000

private theorem gap (B : Finset ℤ) (l r : ℤ) (enough : (B.card : ℤ) ≤ r - l) :
    ∃ x : ℤ, l ≤ x ∧ x ≤ r ∧ x ∉ B := by
  by_contra! bad
  have sub : Icc l r ⊆ B := by
    intro x hx
    exact bad x (mem_Icc.mp hx).1 (mem_Icc.mp hx).2
  have := card_le_card sub
  rw [Int.card_Icc] at this
  omega

private theorem swap (S : Finset ℤ) (y u : ℤ) (hy : y ∈ S) (hu : u ∉ S) :
    (insert u (S.erase y)).card = S.card ∧
    (∑ i ∈ insert u (S.erase y), i) + y = (∑ i ∈ S, i) + u := by
  have h : u ∉ S.erase y := fun q => hu (mem_of_mem_erase q)
  have t := sum_erase_add _ (fun i : ℤ => i) hy
  have e := card_pos.mpr ⟨y, hy⟩
  rw [card_insert_of_notMem h, card_erase_of_mem hy, sum_insert h]
  constructor <;> omega

/-- It suffices to compare moves that recycle old endpoints as singles.
Among equal costs prefer the larger low endpoint. -/
theorem locality (a b u d : ℤ) (S F : Finset ℤ) (hd : 0 < d)
    (lo : a ≤ u) (hi : u ≤ b) (low : ∀ i ∈ S, a ≤ i)
    (hu : u ∉ S) (hv : u+d ∉ S)
    (opt : ∀ (x : ℤ) (T : Finset ℤ), a ≤ x → x ≤ b → x ∉ F → x+d ∉ F →
      T ⊆ insert u (insert (u+d) S) → T.card = S.card → x ∉ T → x+d ∉ T →
      (x + (∑ i ∈ T, i) ≤ u + (∑ i ∈ S, i) → x ≤ u) ∧
      u + (∑ i ∈ S, i) ≤ x + (∑ i ∈ T, i)) :
    min (a + (S.card : ℤ)) b - 2 * F.card ≤ u ∧
    u ≤ min (a + (S.card : ℤ) + 2 * F.card) b := by
  let B := F ∪ F.image (fun z => z-d)
  have size : B.card ≤ 2 * F.card := by
    have p := card_union_le F (F.image (fun z => z-d))
    have q := card_image_le (s := F) (f := fun z => z-d)
    unfold B
    omega
  have valid (x : ℤ) (hx : x ∉ B) : x ∉ F ∧ x+d ∉ F := by
    refine ⟨fun h => hx (mem_union_left _ h), fun h => ?_⟩
    exact hx (mem_union_right _ (mem_image.mpr ⟨x+d, h, by omega⟩))
  constructor
  · by_contra! far
    obtain ⟨x,ux,cap,free⟩ := gap B (u+1) (min (a + (S.card : ℤ)) b) (by omega)
    obtain ⟨xf,vf⟩ := valid x free
    have one (y : ℤ) (hy : y ∈ S) (large : x ≤ y)
        (nx : x ∉ S.erase y) (nv : x+d ∉ S.erase y) : False := by
      obtain ⟨c,e⟩ := swap S y u hy hu
      have sub : insert u (S.erase y) ⊆ insert u (insert (u+d) S) := by
        intro i h
        rcases mem_insert.mp h with h|h
        · exact mem_insert.mpr (.inl h)
        exact mem_insert.mpr (.inr (mem_insert.mpr (.inr (mem_of_mem_erase h))))
      have q := (opt x _ (by omega) (by omega) xf vf sub c
        (by simp [nx, show x ≠ u by omega])
        (by simp [nv, show x+d ≠ u by omega])).1
      omega
    by_cases p : x ∈ S
    · by_cases q : x+d ∈ S
      · let R := insert u (S.erase x)
        have hr : x+d ∈ R := by simp [R, q, show x+d ≠ x by omega]
        have vr : u+d ∉ R := by simp [R, hv, show u+d ≠ u by omega]
        obtain ⟨c,e⟩ := swap S x u p hu
        obtain ⟨f,g⟩ := swap R (x+d) (u+d) hr vr
        change R.card = S.card at c
        change (∑ i ∈ R, i) + x = (∑ i ∈ S, i) + u at e
        have sub : insert (u+d) (R.erase (x+d)) ⊆ insert u (insert (u+d) S) := by
          intro i h
          simp only [R, mem_insert, mem_erase] at h ⊢
          tauto
        have ne : x ≠ u+d := fun h => hv (h ▸ p)
        have t := (opt x _ (by omega) (by omega) xf vf sub (f.trans c)
          (by simp [R, ne, show x ≠ u by omega])
          (by simp [show x+d ≠ u+d by omega])).1
        omega
      exact one x p le_rfl (notMem_erase _ _) (fun h => q (mem_of_mem_erase h))
    by_cases q : x+d ∈ S
    · exact one (x+d) q (by omega) (fun h => p (mem_of_mem_erase h)) (notMem_erase _ _)
    have exists_large : ∃ y ∈ S, x ≤ y := by
      by_contra! small
      have sub : insert u S ⊆ Ico a x := by
        intro i h
        rcases mem_insert.mp h with rfl|h
        · exact mem_Ico.mpr ⟨lo, by omega⟩
        exact mem_Ico.mpr ⟨low i h, small i h⟩
      have t := card_le_card sub
      rw [card_insert_of_notMem hu, Int.card_Ico] at t
      omega
    obtain ⟨y,hy,large⟩ := exists_large
    exact one y hy large (fun h => p (mem_of_mem_erase h)) (fun h => q (mem_of_mem_erase h))
  · by_contra! far
    obtain ⟨x,ax,xh,free⟩ := gap (B ∪ S) a (a + (S.card : ℤ) + 2 * F.card)
      (by have := card_union_le B S; omega)
    have q : x ∉ S := fun h => free (mem_union_right _ h)
    obtain ⟨xf,vf⟩ := valid x (fun h => free (mem_union_left _ h))
    by_cases p : x+d ∈ S
    · obtain ⟨c,e⟩ := swap S (x+d) u p hu
      have sub : insert u (S.erase (x+d)) ⊆ insert u (insert (u+d) S) := by
        intro i h
        simp only [mem_insert, mem_erase] at h ⊢
        tauto
      have ne : x+d ≠ u := fun h => hu (h ▸ p)
      have t := (opt x _ ax (by omega) xf vf sub c
        (by simp [q, show x ≠ u by omega]) (by simp [ne])).2
      omega
    have sub : S ⊆ insert u (insert (u+d) S) := by
      intro i h
      simp [h]
    have t := (opt x S ax (by omega) xf vf sub rfl q p).2
    omega

end ShiftWindow
