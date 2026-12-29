import SharpFloor

namespace NumberCube.FifthStart
open Finset OddEdge
set_option maxHeartbeats 6000000
set_option maxRecDepth 8000

def cube (t : ℕ) : Free.Array3 ℤ 5 :=
  fun x y z => (Sparse.field 7 t (25*x.val + 5*y.val + z.val) : ℤ)

def one : Free.Array3 ℤ 5 := cube 0x29005800000c800000011000001a8000000000000f2000cc00000000215600b800001b804c0001c7201180000160000bc000006800000c00005001380000000070000000000ca53600000000151d00000005c00000000188000b52002a000006800f80000000000600006c00007
def two : Free.Array3 ℤ 5 := cube 0x3884000000178000000005664b000001425000000030000005c0001d000000058000003e00000008c03200000007055b80009000062980000080000005c0000000029000000060000004e00033000001e00000006a01522000000000680005ad8000000000036d0000000111e

def Good (C : Free.Array3 ℤ 5) : Prop :=
  Free.Distinct C ∧ univ.image (Free.line C) = Icc (21:ℤ) 95 ∧ Free.support C = 38

lemma valid (C : Free.Array3 ℤ 5)
    (h : univ.image (Free.line C) = Icc (21:ℤ) 95) (s : Free.support C = 38) : Good C := by
  refine ⟨?_,h,s⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ, ← card_image_iff,h,Int.card_Icc,card_univ]
  simp [Line]

theorem sharp :
    Good one ∧ Good two ∧
    (supp one \ seen (supp one)).card = 1 ∧
    (onL (supp one) (0,0,0)).card = 3 ∧
    (supp two \ seen (supp two)).card = 2 ∧
    (onL (supp two \ seen (supp two)) (2,0,0)).card = 2 ∧
    IsLeast (fixedSupport 5 21) 38 := by
  have g1 := valid one (by decide +kernel) (by decide +kernel)
  have g2 := valid two (by decide +kernel) (by decide +kernel)
  refine ⟨g1,g2,by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  refine ⟨⟨one,g1.1,?_,g1.2.2⟩,fun s hs => ?_⟩
  · exact g1.2.1
  · have h := corrected_floor_lower (by decide : 3 ≤ 5) hs
    exact le_trans (by decide : 38 ≤ correctedFloor 5 21) h

end NumberCube.FifthStart
