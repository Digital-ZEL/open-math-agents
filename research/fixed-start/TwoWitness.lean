import Shifts

namespace NumberCube
open Finset

/-- Entries in binary order, with the last coordinate changing fastest. -/
private def cells₂ (a b c d e f g h : ℤ) : Free.Array3 ℤ 2 := fun x y z =>
  if x = 0 then
    if y = 0 then (if z = 0 then a else b) else (if z = 0 then c else d)
  else
    if y = 0 then (if z = 0 then e else f) else (if z = 0 then g else h)

private def base₂ : ℤ → Free.Array3 ℤ 2
  | -5 => cells₂ 0 (-5) (-3) 1 2 4 3 0
  | -4 => cells₂ 0 (-4) (-2) 1 2 4 5 0
  | -3 => cells₂ 0 (-3) (-1) 1 2 6 5 0
  | -2 => cells₂ 0 (-2) 4 1 6 2 3 0
  | -1 => cells₂ 0 (-1) 3 1 2 6 7 0
  | 0 => cells₂ 0 0 1 2 4 6 4 5
  | 1 => cells₂ 0 1 5 2 4 8 6 0
  | _ => cells₂ 0 2 6 3 4 8 7 0

set_option maxHeartbeats 2000000 in
private lemma base_right₂ (a : ℤ) (hl : -5 ≤ a) (hu : a ≤ 2) :
    univ.image (Free.line (base₂ a)) = Icc a (a+11) ∧ Free.support (base₂ a) = 6 := by
  interval_cases a <;> decide +kernel

/-- Add a−2 on the odd part of the cube. Every edge meets this part once.
Only cell 000 remains zero. -/
private lemma larger₂ (a : ℤ) (ha : 2 < a) :
    ∃ C : Free.Array3 ℤ 2, univ.image (Free.line C) = Icc a (a+11) ∧
      Free.support C = 7 := by
  let C := cells₂ 0 a (a+4) 3 (a+2) 8 7 (a-2)
  have step (l : Line 2) : Free.line C l = Free.line (base₂ 2) l + (a-2) := by
    change Free.line C l = Free.line (cells₂ 0 2 6 3 4 8 7 0) l + (a-2)
    rcases l with ⟨d,x,y⟩
    fin_cases d <;> fin_cases x <;> fin_cases y <;>
      simp [Free.line, Fin.sum_univ_two, C, cells₂] <;> omega
  refine ⟨C,?_,?_⟩
  · ext z
    have pre : z-(a-2) ∈ univ.image (Free.line (base₂ 2)) ↔ z ∈ univ.image (Free.line C) := by
      simp only [mem_image,step,eq_sub_iff_add_eq]
    rw [← pre,(base_right₂ 2 (by decide) (by decide)).1,mem_Icc,mem_Icc]
    omega
  · have h₀ : a ≠ 0 := by omega
    have h₁ : a+4 ≠ 0 := by omega
    have h₂ : a+2 ≠ 0 := by omega
    have h₃ : a-2 ≠ 0 := by omega
    simp [Free.support,Fin.sum_univ_two,Free.live,C,cells₂,h₀,h₁,h₂,h₃]

private lemma right₂ (a : ℤ) (ha : -5 ≤ a) :
    ∃ C : Free.Array3 ℤ 2, univ.image (Free.line C) = Icc a (a+11) ∧
      Free.support C = (if a ≤ 2 then 6 else 7) := by
  by_cases h : a ≤ 2
  · rw [if_pos h]
    exact ⟨base₂ a,base_right₂ a ha h⟩
  · rw [if_neg h]
    exact larger₂ a (by omega)

/-- Negating all cells reflects the start a to −11−a. -/
private lemma image₂ (a : ℤ) :
    ∃ C : Free.Array3 ℤ 2, univ.image (Free.line C) = Icc a (a+11) ∧
      Free.support C = (if -13 ≤ a ∧ a ≤ 2 then 6 else 7) := by
  by_cases ha : -5 ≤ a
  · obtain ⟨C,hi,hs⟩ := right₂ a ha
    exact ⟨C,hi,by rw [hs]; split_ifs <;> omega⟩
  obtain ⟨C,hi,hs⟩ := right₂ (-11-a) (by omega)
  let D : Free.Array3 ℤ 2 := fun x y z => -C x y z
  have neg (l : Line 2) : Free.line D l = -Free.line C l := by
    unfold Free.line
    split_ifs <;> simp only [D,sum_neg_distrib]
  refine ⟨D,?_,?_⟩
  · ext z
    have pre : -z ∈ univ.image (Free.line C) ↔ z ∈ univ.image (Free.line D) := by
      simp only [mem_image,neg,neg_eq_iff_eq_neg]
    rw [← pre,hi,mem_Icc,mem_Icc]
    omega
  · have h : Free.support D = Free.support C := by simp [Free.support,D,Free.live]
    rw [h,hs]
    split_ifs <;> omega

/-- The specified twelve consecutive sums are attained at the stated support.
Surjectivity onto a set of twelve elements also proves distinctness. -/
theorem two_witness (a : ℤ) :
    ∃ C : Free.Array3 ℤ 2, Free.Distinct C ∧ univ.image (Free.line C) = Icc a (a+11) ∧
      Free.support C = (if -13 ≤ a ∧ a ≤ 2 then 6 else 7) := by
  obtain ⟨C,hi,hs⟩ := image₂ a
  refine ⟨C,?_,hi,hs⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ, ← card_image_iff, hi, Int.card_Icc, card_univ]
  simp only [Line,Fintype.card_prod,Fintype.card_fin]
  omega

end NumberCube
