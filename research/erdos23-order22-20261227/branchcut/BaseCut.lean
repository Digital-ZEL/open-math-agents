import Mathlib
/-! A finite weighted cut statement on the labels alone, with no reference to an ambient graph. -/
namespace BaseCut
open Finset
open scoped Classical
variable {n : ℕ}

abbrev Part (n : ℕ) := Finset (Fin n)
abbrev Matrix (n : ℕ) := Fin n → Fin n → Prop
def free (H : Matrix n) (J : Part n) := ∀ x ∈ J, ∀ y ∈ J, ¬ H x y
noncomputable def deg (H : Matrix n) (x : Fin n) := (univ.filter (H x)).card
noncomputable def cost (H : Matrix n) (S : Part n) :=
  ∑ x, ∑ y, if H x y ∧ (x ∈ S ↔ y ∈ S) then 1 else (0 : ℕ)
def price (J S : Part n) := min (J ∩ S).card (1+(J \ S).card)

structure Input (H : Matrix n) (a : ℕ) : Prop where
  sym : ∀ x y, H x y → H y x
  ir : ∀ x, ¬ H x x
  tri : ∀ x y z, H x y → H x z → ¬ H y z
  cap : ∀ x, deg H x < a
  edges : 36 ≤ ∑ x, deg H x ∧ (∑ x, deg H x) ≤ 54

def Weights (H : Matrix n) (a : ℕ) : Prop :=
  ∃ (C : Finset (Part n)) (w : Part n → ℕ), ∀ J, free H J →
    (∑ S ∈ C, w S * (cost H S + a * (2 * price J S))) < ∑ S ∈ C, w S * 36

def Test (n a : ℕ) : Prop := ∀ H : Matrix n, Input H a → Weights H a

theorem choose {α : Type} (H : Matrix n) (I : Finset α) (J : α → Part n)
    (ne : I.Nonempty) (ok : ∀ i ∈ I, free H (J i)) (cert : Weights H I.card) :
    ∃ S, cost H S + 2 * ∑ i ∈ I, price (J i) S < 36 := by
  obtain ⟨C,w,h⟩ := cert
  by_contra! bad
  have lt := sum_lt_sum_of_nonempty ne (fun j hj => h _ (ok j hj))
  apply (not_le.mpr lt)
  rw [sum_comm (s := I) (t := C),sum_comm (s := I) (t := C)]
  refine sum_le_sum fun S _ => ?_
  have bound := Nat.mul_le_mul_left I.card (Nat.mul_le_mul_left (w S) (bad S))
  simp only [← mul_sum,sum_add_distrib,sum_const,smul_eq_mul]
  calc
    _ = I.card * (w S * 36) := by ring
    _ ≤ _ := bound
    _ = _ := by ring
end BaseCut
