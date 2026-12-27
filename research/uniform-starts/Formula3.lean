import Prescribed

namespace NumberCube
open Finset

/-- Two disjoint cyclic Latin squares. The first carries 0,3,...,24.
Through each of its cells the three lines meet the second square in
three distinct residues, completing a block of three consecutive sums. -/
private def baseThree : Free.Array3 ℤ 3 := fun x y z =>
  if z = x+y then 3 * (3 * (x.val : ℤ) + y.val)
  else if z = x+y+2 then ((y+2-x).val : ℤ)
  else 0

/-- Split the shift between the two squares. With r = (-a) % 3 in the
interior, the first square loses one cell and the second loses three. -/
private def splitThree (a r : ℤ) : Free.Array3 ℤ 3 :=
  offset (offset baseThree (a+r) 0) (-r) 2

private lemma imageThree (a r : ℤ) :
    univ.image (Free.line (splitThree a r)) = Icc a (a+26) := by
  have base : univ.image (Free.line baseThree) = Icc (0 : ℤ) 26 := by decide +kernel
  have step (l : Line 3) : Free.line (splitThree a r) l = Free.line baseThree l + a := by
    rw [splitThree,offset_line,offset_line]
    omega
  ext z
  have pre : z-a ∈ univ.image (Free.line baseThree) ↔
      z ∈ univ.image (Free.line (splitThree a r)) := by
    simp only [mem_image,step,eq_sub_iff_add_eq]
  rw [← pre,base,mem_Icc,mem_Icc]
  omega

set_option maxHeartbeats 2000000 in
private lemma middleThree (a : ℤ) (hl : -26 ≤ a) (hu : a ≤ 0) :
    Free.support (splitThree a ((-a)%3)) = 14 := by
  interval_cases a <;> decide +kernel

private lemma outerThree (a : ℤ) (ha : ¬ (-26 ≤ a ∧ a ≤ 0)) :
    Free.support (splitThree a 0) = 15 := by
  have same (x y z : Fin 3) :
      Free.live (splitThree a 0 x y z) = Free.live (splitThree 1 0 x y z) := by
    by_cases h : z = x+y
    · simp only [splitThree,offset,baseThree,add_zero,neg_zero,h,if_true,ite_self,Free.live]
      split_ifs <;> omega
    · simp [splitThree,offset,h]
  have one : Free.support (splitThree 1 0) = 15 := by decide +kernel
  simpa only [Free.support,same] using one

theorem three_witness (a : ℤ) :
    ∃ C : Free.Array3 ℤ 3, Free.Distinct C ∧ univ.image (Free.line C) = Icc a (a+26) ∧
      Free.support C = (if -26 ≤ a ∧ a ≤ 0 then 14 else 15) := by
  let r := if -26 ≤ a ∧ a ≤ 0 then (-a)%3 else 0
  refine ⟨splitThree a r,?_,imageThree a r,?_⟩
  · apply Set.injOn_univ.mp
    rw [← coe_univ, ← card_image_iff, imageThree, Int.card_Icc, card_univ]
    simp only [Line,Fintype.card_prod,Fintype.card_fin]
    omega
  · dsimp only [r]
    split
    · next h => exact middleThree a h.1 h.2
    · next h => exact outerThree a h

end NumberCube
