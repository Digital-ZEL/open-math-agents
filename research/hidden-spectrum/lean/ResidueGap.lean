import NeighborBounds

namespace NumberCube.ResidueGap
open Finset OddEdge LastFour SingleWeight NeighborBounds
set_option maxHeartbeats 5000000

/-- Equality in the lower sum bound determines the entire set. -/
lemma forced (A : Finset ℤ) (a k : ℤ)
    (ka : (A.card : ℤ) = k) (la : ∀ z ∈ A, a ≤ z)
    (eq : 2*(∑ z ∈ A, z) = k*(2*a+k-1)) :
    A = Icc a (a+k-1) := by
  let J := Icc a (a+k-1)
  have kj : (J.card : ℤ) = k := by unfold J; rw [Int.card_Icc]; omega
  have sub : J ⊆ A := by
    intro u hu
    by_contra h
    obtain ⟨b,hb⟩ := exists_mem_notMem_of_card_lt_card
      (show (J.erase u).card < A.card by rw [card_erase_of_mem hu]; have := card_pos.mpr ⟨u,hu⟩; omega)
    have out : b ∉ J := by
      intro g
      exact hb.2 (mem_erase.mpr ⟨by rintro rfl; exact h hb.1,g⟩)
    have lo := la b hb.1
    have fresh : u ∉ A.erase b := fun g => h (mem_erase.mp g).2
    have small := smallest (insert u (A.erase b)) a k
      (by rw [card_insert_of_notMem fresh,card_erase_add_one hb.1,ka])
      (by
        intro z hz
        rcases mem_insert.mp hz with rfl|g
        · exact (mem_Icc.mp hu).1
        exact la _ (mem_erase.mp g).2)
    have se := sum_erase_add A (fun v : ℤ => v) hb.1
    rw [sum_insert fresh] at small
    simp only [J,mem_Icc] at hu out
    omega
  exact (eq_of_subset_of_card_le sub (by omega)).symm

def mark (b : ℤ) : ℤ := if b%4 = 3 then 1 else 0

/-- A finite obstruction for two disjoint triples in a 36-element set.
    Translations of the two triples are fresh and distinct from one another. -/
lemma obstruction (A Y X : Finset ℤ) (x : ℤ)
    (ka : A.card = 36) (la : ∀ b ∈ A, 25 ≤ b)
    (ky : Y.card = 3) (kx : X.card = 3) (sy : Y ⊆ A) (sx : X ⊆ A)
    (dis : Disjoint Y X) (mass : (∑ b ∈ A, b) + x = 1558)
    (fy : ∀ b ∈ Y, 25 ≤ b + (-8) ∧ b + (-8) ∉ A)
    (fx : ∀ b ∈ X, 25 ≤ b + x ∧ b + x ∉ A)
    (sep : ∀ u ∈ Y, ∀ v ∈ X, u + (-8) ≠ v + x) : False := by
  let B := Y.image (· + (-8))
  let D := X.image (· + x)
  have inj (U : Finset ℤ) (v : ℤ) : Set.InjOn (· + v) (↑U : Set ℤ) :=
    fun _ _ _ _ h => add_right_cancel h
  have cb : B.card = 3 := (card_image_of_injOn (inj Y (-8))).trans ky
  have cd : D.card = 3 := (card_image_of_injOn (inj X x)).trans kx
  have sb : (∑ b ∈ B, b) = (∑ b ∈ Y, b)-24 := by
    unfold B
    rw [sum_image (inj Y (-8)),sum_add_distrib,sum_const,Int.nsmul_eq_mul,ky]
    norm_num
    ring
  have sd : (∑ b ∈ D, b) = (∑ b ∈ X, b)+3*x := by
    unfold D
    rw [sum_image (inj X x),sum_add_distrib,sum_const,Int.nsmul_eq_mul,kx]
    norm_num
  have dj : Disjoint B D := by
    refine disjoint_left.mpr ?_
    intro b hb hd
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hb
    obtain ⟨v,hv,h⟩ := mem_image.mp hd
    exact sep u hu v hv h.symm
  have out : Disjoint A (B ∪ D) := by
    refine disjoint_left.mpr ?_
    intro b hb h
    rcases mem_union.mp h with g|g
    · obtain ⟨u,hu,rfl⟩ := mem_image.mp g
      exact (fy u hu).2 hb
    obtain ⟨v,hv,rfl⟩ := mem_image.mp g
    exact (fx v hv).2 hb
  have sub : Y ∪ X ⊆ A := union_subset sy sx
  have diff := card_sdiff_add_card_eq_card sub
  rw [card_union_of_disjoint dis] at diff
  let L := A \ (Y ∪ X)
  let R := A ∪ (B ∪ D)
  have kl : (L.card : ℤ) = 30 := by unfold L; omega
  have kr : (R.card : ℤ) = 42 := by
    unfold R
    rw [card_union_of_disjoint out,card_union_of_disjoint dj]; omega
  have ll : ∀ b ∈ L, 25 ≤ b := fun b h => la b (mem_sdiff.mp h).1
  have lr : ∀ b ∈ R, 25 ≤ b := by
    intro b hb
    rcases mem_union.mp hb with h|h
    · exact la b h
    rcases mem_union.mp h with g|g
    · obtain ⟨u,hu,rfl⟩ := mem_image.mp g
      exact (fy u hu).1
    obtain ⟨v,hv,rfl⟩ := mem_image.mp g
    exact (fx v hv).1
  have sl : (∑ b ∈ L, b) + ((∑ b ∈ Y, b)+(∑ b ∈ X, b)) = ∑ b ∈ A, b := by
    rw [← sum_union dis]
    exact sum_sdiff sub
  have sr : (∑ b ∈ R, b) = (∑ b ∈ A, b)+((∑ b ∈ B, b)+(∑ b ∈ D, b)) := by
    unfold R
    rw [sum_union out,sum_union dj]
  have low := smallest L 25 30 kl ll
  have high := smallest R 25 42 kr lr
  have bound := (shifted A Y 25 36 3 (-8) (by omega) (by omega) sy la
    (fun b hb => (fy b hb).1) (fun b hb => (fy b hb).2)).2.2.2.2
  have four : x = 4 := by omega
  have flo := forced L 25 30 kl ll (by omega)
  have fhi := forced R 25 42 kr lr (by omega)
  have ty : (∑ b ∈ B, mark b) = (∑ b ∈ Y, mark b) := by
    unfold B
    rw [sum_image (inj Y (-8))]
    refine sum_congr rfl ?_
    intro b _
    simp only [mark]
    split_ifs <;> omega
  have tx : (∑ b ∈ D, mark b) = (∑ b ∈ X, mark b) := by
    unfold D
    rw [sum_image (inj X x)]
    refine sum_congr rfl ?_
    intro b _
    simp only [mark]
    split_ifs <;> omega
  have left : (∑ b ∈ L, mark b) + ((∑ b ∈ Y, mark b)+(∑ b ∈ X, mark b)) = ∑ b ∈ A, mark b := by
    rw [← sum_union dis]
    exact sum_sdiff sub
  have right : (∑ b ∈ R, mark b) = (∑ b ∈ A, mark b)+((∑ b ∈ B, mark b)+(∑ b ∈ D, mark b)) := by
    unfold R
    rw [sum_union out,sum_union dj]
  have cl : (∑ b ∈ L, mark b) = 7 := by rw [flo]; decide +kernel
  have ch : (∑ b ∈ R, mark b) = 10 := by rw [fhi]; decide +kernel
  omega

/-- The exceptional missing negative label on side five.
    At start 25 disjoint neighbor sets force a lower bound of -7. -/
theorem exception (C : Free.Array3 ℤ 5) (hi : Free.Distinct C)
    (hr : univ.image (Free.line C) = Icc 25 99) (hs : Free.support C = 38)
    (p r : Point 5) (hp : p ∈ supp C \ seen (supp C)) (hr' : r ∈ supp C \ seen (supp C))
    (ne : p ≠ r) (hc : (near C r ∩ near C p).card = 0) :
    -7 ≤ w C p := by
  have rng : univ.image (Free.line C) = Icc 25 (25+3*(5:ℤ)^2-1) := by norm_num; exact hr
  have lower := (byOverlap 5 33 25 1 20 C (by decide) (by decide) (by decide)
    (by decide) (by decide) hi rng hs p r hp hr' ne).2.1 hc
  by_contra bad
  have y : w C p = -8 := by omega
  obtain ⟨two,mx,sep⟩ := rigidity 5 33 25 C (by decide) (by decide) (by decide) hi rng hs
  have eq : supp C \ seen (supp C) = {p,r} := by
    symm
    refine eq_of_subset_of_card_le ?_ ?_
    · intro v hv
      rcases mem_insert.mp hv with h|h
      · exact h.symm ▸ hp
      · exact (mem_singleton.mp h).symm ▸ hr'
    rw [two,card_pair ne]
  have vs : seen (supp C) ⊆ supp C := filter_subset _ _
  have ka : (values C).card = 36 := by
    unfold values
    rw [card_image_of_injOn (vis hi)]
    have := card_sdiff_add_card_eq_card vs
    have := (count C).trans hs
    omega
  have low (l) : 25 ≤ Free.line C l := by
    have h := mem_image_of_mem (Free.line C) (mem_univ l)
    rw [hr] at h
    exact (mem_Icc.mp h).1
  have la (v) (h : v ∈ values C) : 25 ≤ v := (mem_Icc.mp (visible_range rng h)).1
  have mass : (∑ v ∈ values C, v) + w C p + w C r = ∑ v ∈ supp C, w C v := by
    have d := sum_sdiff (f := w C) vs
    rw [eq,sum_pair ne] at d
    unfold values
    rw [sum_image (vis hi)]
    omega
  have total : (∑ v ∈ Icc (25:ℤ) 99, v) = 3*∑ v ∈ supp C, w C v := by
    rw [← hr,sum_image hi.injOn,balance,mul_sum]
    simp [deg,size]
  have it : (∑ v ∈ Icc (25:ℤ) 99, v) = 4650 := by decide +kernel
  have dis : ∀ l ∈ F p, l ∉ F r := by
    intro l h g
    exact ne (card_le_one.mp (sep l) p (mem_filter.mpr ⟨hp,h⟩) r (mem_filter.mpr ⟨hr',g⟩))
  obtain ⟨cp,sp,fp⟩ := neighbors hi hp mx sep
  obtain ⟨cr,sr,fr⟩ := neighbors hi hr' mx sep
  rw [y] at fp
  refine ResidueGap.obstruction (values C) (near C p) (near C r) (w C r)
    ka la cp cr sp sr ?_ (by omega) ?_ ?_ ?_
  · refine disjoint_left.mpr ?_
    intro u hu hv
    exact (card_pos.mpr ⟨u,mem_inter.mpr ⟨hv,hu⟩⟩).ne' hc
  · intro b hb
    obtain ⟨out,l,_,e⟩ := fp b hb
    exact ⟨e ▸ low l,out⟩
  · intro b hb
    obtain ⟨out,l,_,e⟩ := fr b hb
    exact ⟨e ▸ low l,out⟩
  intro u hu v hv h
  obtain ⟨j,hj,ej⟩ := (fp u hu).2
  obtain ⟨l,hl,el⟩ := (fr v hv).2
  exact dis j hj ((hi (el.trans (ej.trans h).symm)) ▸ hl)

end NumberCube.ResidueGap
