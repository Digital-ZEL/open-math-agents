import CubeIntervals
set_option maxHeartbeats 4000000

namespace NumberCube.Nine
open Finset

def decode (t : ℕ) : Free.Array3 ℤ 9 :=
  fun x y z => (Sparse.field 9 t (81*x.val+9*y.val+z.val) : ℤ)

def pick (p : ℕ) (k : Fin 243) : Line 9 :=
  let q := Sparse.field 8 p k.val
  (Sparse.wrap 3 (q/81), Sparse.wrap 9 (q/9), Sparse.wrap 9 q)

def Realized (a : ℤ) (s : ℕ) : Prop :=
  ∃ C : Free.Array3 ℤ 9, Free.Distinct C ∧
    univ.image (Free.line C) = Icc a (a+242) ∧ Free.support C = s ∧
    ∀ i j k, 0 ≤ C i j k

lemma verified (a : ℤ) (s t p : ℕ)
    (h : (∀ k : Fin 243, Free.line (decode t) (pick p k) = a + k.val) ∧
         Free.support (decode t) = s ∧ (∀ i j k, 0 ≤ decode t i j k)) :
    Realized a s := by
  have hc : (Icc a (a+242)).card = (univ : Finset (Line 9)).card := by
    rw [Int.card_Icc,card_univ]
    simp only [Line,Fintype.card_prod,Fintype.card_fin]
    omega
  have hr : univ.image (Free.line (decode t)) = Icc a (a+242) := by
    symm
    refine eq_of_subset_of_card_le ?_ (card_image_le.trans_eq hc.symm)
    intro x hx
    rw [mem_Icc] at hx
    let k : Fin 243 := ⟨(x-a).toNat, by omega⟩
    exact mem_image.mpr ⟨pick p k,mem_univ _,(h.1 k).trans (by dsimp [k]; omega)⟩
  refine ⟨decode t,?_,hr,h.2⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ, ← card_image_iff, hr]
  exact hc

lemma attain {a : ℤ} {s : ℕ} (h : Realized a s) : s ∈ fixedSupport 9 a := by
  obtain ⟨C,hi,hr,hs,_⟩ := h
  exact ⟨C,hi,hr.trans (congrArg (fun z : ℤ => Icc a z) (show a+242 = a+3*(9:ℤ)^2-1 by ring)),hs⟩

end NumberCube.Nine
