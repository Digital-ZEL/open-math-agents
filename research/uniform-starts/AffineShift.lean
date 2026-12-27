import Prescribed

namespace NumberCube
open Finset
namespace Slope
variable {n : ℕ}

/-- A pair of packed tables describes the slope and intercept of each entry. -/
def field (n bits w : ℕ) : Free.Array3 ℤ n :=
  fun x y z => (Sparse.field bits w (n*n*x.val+n*y.val+z.val) : ℤ)

def cost (n m t : ℕ) := Free.support (fun x y z => field n 1 m x y z + field n 8 t x y z)

lemma sound (n m t s : ℕ)
    (h : (∀ l, Free.line (field n 1 m) l = 1) ∧
      univ.image (Free.line (field n 8 t)) = Icc (0:ℤ) (3*(n:ℤ)^2-1) ∧
      cost n m t ≤ s) (a : ℤ) :
    ∃ C : Free.Array3 ℤ n, Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) ∧
      Free.support C ≤ s ∧ (0 ≤ a → ∀ i j k, 0 ≤ C i j k) := by
  let C := fun x y z => field n 8 t x y z + a * field n 1 m x y z
  have step (l : Line n) : Free.line C l = Free.line (field n 8 t) l + a := by
    have r := h.1 l
    unfold Free.line at r ⊢
    split_ifs at r ⊢ <;> simp only [C,sum_add_distrib,← mul_sum,r,mul_one]
  have img : univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) := by
    ext z
    have pre : z-a ∈ univ.image (Free.line (field n 8 t)) ↔
        z ∈ univ.image (Free.line C) := by
      simp only [mem_image,step,eq_sub_iff_add_eq]
    rw [← pre,h.2.1,mem_Icc,mem_Icc]
    omega
  refine ⟨C,?_,img,?_,?_⟩
  · apply Set.injOn_univ.mp
    rw [← coe_univ, ← card_image_iff,img,Int.card_Icc,card_univ]
    simp only [Line,Fintype.card_prod,Fintype.card_fin]
    rw [show a+3*(n:ℤ)^2-1+1-a = ((3*n*n:ℕ):ℤ) by push_cast; ring]
    rw [Int.toNat_natCast,mul_assoc]
  · refine le_trans ?_ h.2.2
    refine sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ => ?_
    generalize hx : field n 1 m x y z = u
    generalize hy : field n 8 t x y z = v
    have hu : 0 ≤ u := hx ▸ Int.natCast_nonneg _
    have hv : 0 ≤ v := hy ▸ Int.natCast_nonneg _
    simp only [C,hx,hy,Free.live]
    by_cases hz : u+v = 0
    · simp [show u = 0 by omega,show v = 0 by omega]
    split_ifs <;> omega
  · intro ha x y z
    exact add_nonneg (Int.natCast_nonneg _) (mul_nonneg ha (Int.natCast_nonneg _))

end Slope

set_option maxHeartbeats 4000000 in
theorem latin_four (a : ℤ) :
    ∃ C : Free.Array3 ℤ 4, Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*((4:ℕ):ℤ)^2-1) ∧
      Free.support C ≤ 27 ∧ (0 ≤ a → ∀ i j k, 0 ≤ C i j k) :=
  Slope.sound 4 0x1248218448128421
    0x12700002400022100001e00000000001b000000022c18010000002a000300150002120000000000000f01000c0009010000020600000000000100000202 27
    (by decide +kernel) a

set_option maxHeartbeats 4000000 in
theorem latin_five (a : ℤ) :
    ∃ C : Free.Array3 ℤ 5, Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*((5:ℕ):ℤ)^2-1) ∧
      Free.support C ≤ 42 ∧ (0 ≤ a → ∀ i j k, 0 ≤ C i j k) :=
  Slope.sound 5 0x8208302083040830410304105041041
    0x13000000000004700030000022d0000000000412a0200000000002702000000002400030000003b450100000000210000000000001e00000000003f3900000100001b020000000018000100000100151200000100000f00000200000c0000000000330009000000000206000000000100000000000035020000000302 42
    (by decide +kernel) a

end NumberCube
