import Density
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.FinCases
namespace NumberCube.Three
open Finset
abbrev Mask := Fin 3 → Fin 3 → Bool
def cells (m : Mask) : ℕ := ∑ i, ∑ j, (m i j).toNat
def ok (m : Mask) : Prop := (∀ i, ∃ j, m i j = true) ∧
  (∀ j, ∃ i, m i j = true) ∧
  ∀ i j, m i j = true → (∃ k, k ≠ j ∧ m i k = true) ∨ (∃ k, k ≠ i ∧ m k j = true)
instance (m : Mask) : Decidable (ok m) := by unfold ok; infer_instance
def table4 : List Mask := [
  ![![false,false,true],![false,false,true],![true,true,false]],
  ![![false,false,true],![true,true,false],![false,false,true]],
  ![![false,true,false],![false,true,false],![true,false,true]],
  ![![false,true,false],![true,false,true],![false,true,false]],
  ![![false,true,true],![true,false,false],![true,false,false]],
  ![![true,false,false],![false,true,true],![true,false,false]],
  ![![true,false,false],![true,false,false],![false,true,true]],
  ![![true,false,true],![false,true,false],![false,true,false]],
  ![![true,true,false],![false,false,true],![false,false,true]]]

def alone (m : Mask) (i j : Fin 3) : Prop :=
  m i j = true ∧ ((∀ k, k ≠ j → m i k = false) ∨ (∀ k, k ≠ i → m k j = false))

instance (m : Mask) (i j : Fin 3) : Decidable (alone m i j) := by unfold alone; infer_instance

def needs (a b c : Mask) : Prop :=
  ∀ i j, alone a i j → b i j = true ∨ c i j = true

def fits (a b c : Mask) : Prop :=
  needs a b c ∧ needs b a c ∧ needs c a b ∧
  8 ≤ cells (fun i j => a i j || b i j || c i j)

instance (a b c : Mask) : Decidable (fits a b c) := by unfold fits needs; infer_instance

def forced (m : Mask) : Mask := fun i j => decide (alone m i j)
def meet (a b : Mask) : Mask := fun i j => a i j && b i j

-- Only 512 possible masks. The four-cell layers are crosses.
set_option maxHeartbeats 1500000 in
lemma classify : ∀ m : Mask, ok m → 4 ≤ cells m ∧
    (cells m = 4 → m ∈ table4) ∧
    (cells m = 5 → 2 ≤ cells (forced m)) := by
  decide +kernel

lemma fourAlone : ∀ m ∈ table4, ∀ i j, m i j = true → alone m i j := by
  decide +kernel

lemma overlap : ∀ a ∈ table4, ∀ b ∈ table4, 3 ≤ cells (meet a b) → a = b := by
  decide +kernel

lemma ruleOut {a b c : Mask} (ha : a ∈ table4) (hb : b ∈ table4) (na : cells a = 4)
    (nc : cells c = 5) (hc : 2 ≤ cells (forced c)) (h : fits a b c) : False := by
  obtain ⟨ab,ba,ca,hu⟩ := h
  let u : Mask := fun i j => a i j || b i j || c i j
  have hl : cells u ≤ cells c + cells (meet a b) := by
    simp only [cells, ← sum_add_distrib]
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    have h1 : a i j = true → b i j = true ∨ c i j = true :=
      fun e => ab i j (fourAlone a ha i j e)
    have h2 : b i j = true → a i j = true ∨ c i j = true :=
      fun e => ba i j (fourAlone b hb i j e)
    dsimp only [u,meet]
    cases ea : a i j <;> cases eb : b i j <;> cases ec : c i j <;>
      simp [ea,eb,ec] at h1 h2 ⊢
  change 8 ≤ cells u at hu
  have he := overlap a ha b hb (by omega)
  subst b
  have hl' : cells u + cells (forced c) ≤ cells a + cells c := by
    simp only [cells, ← sum_add_distrib]
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    by_cases h : alone c i j
    · have ht := (ca i j h).elim id id
      simp [u,forced,ht,h,h.1]
    · simp only [u,forced,decide_eq_false h]
      cases a i j <;> cases c i j <;> decide
  omega

end NumberCube.Three
