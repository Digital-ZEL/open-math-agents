import LastFour
import SharpFloor

namespace NumberCube.VisibleLimit
open Finset OddEdge
set_option maxHeartbeats 6000000
set_option maxRecDepth 8000

def exampleFive : Free.Array3 ℤ 5 :=
  fun x y z => (Sparse.field 7 0x4400037220000000d40000000000607c00050000000000e803601080000130000000130001a0000b400000640005e000330000f000000b000000e0000000200001900000000000a918000016002e0170000509000060a8000900004a0000056018804e0002900000000068000 (25*x.val + 5*y.val + z.val) : ℤ)

theorem cutoff :
    (∀ (n q : ℕ) (a : ℤ) (C : Free.Array3 ℤ n), 3*n^2 = 2*q+9 →
      Free.Distinct C → univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) →
      Free.support C = q+5 → seen (supp C) = supp C → 2*a ≤ (q:ℤ)+2) ∧
    (Free.Distinct exampleFive ∧ univ.image (Free.line exampleFive) = Icc (17:ℤ) 91 ∧
      Free.support exampleFive = 38 ∧ seen (supp exampleFive) = supp exampleFive ∧
      IsLeast (fixedSupport 5 17) 38) := by
  constructor
  · intro n q a C hn hi hr hs hall
    have total : (∑ x ∈ Icc a (a+3*(n:ℤ)^2-1), x) = 3*∑ p ∈ supp C, w C p := by
      rw [← hr,sum_image hi.injOn,balance, mul_sum]
      simp [deg,size]
    have ne : 3*(n:ℤ)^2 = 2*(q:ℤ)+9 := by exact_mod_cast hn
    let A := (seen (supp C)).image (w C)
    have ca : (A.card : ℤ) = (q:ℤ)+5 := by
      unfold A
      rw [card_image_of_injOn (vis hi),hall,count,hs]
      omega
    have low : ∀ x ∈ A, a ≤ x := fun x hx => (mem_Icc.mp (visible_range hr hx)).1
    have small := LastFour.smallest A a _ ca low
    unfold A at small
    rw [sum_image (vis hi),hall] at small
    have large := LastFour.interval a (3*(n:ℤ)^2) (by omega)
    rw [total,ne] at large
    by_contra! h
    have extra := mul_nonneg (show 0 ≤ 2*a-(q:ℤ)-3 by omega) (show 0 ≤ (q:ℤ)+6 by omega)
    linarith only [large,small,extra,show 0 ≤ (q:ℤ) by omega]
  · have hr : univ.image (Free.line exampleFive) = Icc (17:ℤ) 91 := by decide +kernel
    have hi : Free.Distinct exampleFive := by
      apply Set.injOn_univ.mp
      rw [← coe_univ, ← card_image_iff,hr,Int.card_Icc,card_univ]
      simp [Line]
    have hs : Free.support exampleFive = 38 := by decide +kernel
    refine ⟨hi,hr,hs,by decide +kernel,⟨exampleFive,hi,hr,hs⟩,fun s h => ?_⟩
    exact le_trans (by decide : 38 ≤ correctedFloor 5 17) (corrected_floor_lower (by decide) h)

end NumberCube.VisibleLimit
