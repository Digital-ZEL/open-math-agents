import RadixTest
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace AffineIdentity
open Finset
variable {α : Type}

/-- Signed multiplicity of a single integer in the family. -/
def mass (R : List (Row α)) (s : α) (z : ℤ) :=
  value R s (fun w => if z = w then 1 else 0)

def energy (R : List (Row α)) (s : α) := value R s (mass R s)

def visited (R : List (Row α)) (s : α) : Finset ℤ :=
  (R.flatMap (fun p => (List.range (p.length s)).map fun (i : ℕ) =>
    p.start s + (i : ℤ)*p.step)).toFinset

private theorem expand (R : List (Row α)) (s : α) (S : Finset ℤ)
    (hS : visited R s ⊆ S) (f : ℤ → ℤ) :
    value R s f = ∑ z ∈ S, mass R s z * f z := by
  induction R with
  | nil => simp [value,mass]
  | cons p R ih =>
    have hr : visited R s ⊆ S := by
      intro x hx
      apply hS
      simp only [visited,List.mem_toFinset,List.flatMap_cons,List.mem_append] at hx ⊢
      exact Or.inr hx
    have hp (i : ℕ) (hi : i ∈ range (p.length s)) :
        p.start s + (i : ℤ)*p.step ∈ S := by
      apply hS
      simp only [visited,List.mem_toFinset,List.flatMap_cons,List.mem_append,List.mem_map]
      exact Or.inl ⟨i,List.mem_range.mpr (mem_range.mp hi),rfl⟩
    have e (g : ℤ → ℤ) : value (p::R) s g = testRow p s g + value R s g := by
      simp [value]
    rw [e,ih hr]
    unfold mass
    simp only [e,add_mul,sum_add_distrib]
    congr 1
    unfold testRow
    simp only [mul_assoc, ← mul_sum, sum_mul]
    congr 1
    rw [sum_comm]
    apply sum_congr rfl
    intro i hi
    simp only [ite_mul, one_mul, zero_mul, sum_ite_eq', if_pos (hp i hi)]

theorem energy_squares (R : List (Row α)) (s : α) :
    energy R s = ∑ z ∈ visited R s, mass R s z * mass R s z :=
  expand R s _ (by exact fun _ h => h) _

theorem energy_zero (R : List (Row α)) (s : α) :
    energy R s = 0 ↔ ∀ f, value R s f = 0 := by
  refine ⟨?_,fun h => h _⟩
  rw [energy_squares, sum_eq_zero_iff_of_nonneg (fun i _ => mul_self_nonneg _)]
  intro h f
  rw [expand R s (visited R s) (fun _ h => h)]
  apply sum_eq_zero
  intro z hz
  rw [mul_self_eq_zero.mp (h z hz),zero_mul]

/-- Number of matching index pairs, equal to intersection size for nonzero steps. -/
def pairCount (p q : Row α) (s : α) : ℤ :=
  ∑ i ∈ range (p.length s), ∑ j ∈ range (q.length s),
    if p.start s + (i : ℤ)*p.step = q.start s + (j : ℤ)*q.step then (1:ℤ) else 0

def pairs (R : List (Row α)) (s : α) : ℤ :=
  (R.map (fun p => (R.map (fun q => (p.weight*q.weight)*pairCount p q s)).sum)).sum

private theorem row_pairs (p : Row α) (R : List (Row α)) (s : α) :
    testRow p s (mass R s) =
      (R.map (fun q => (p.weight*q.weight)*pairCount p q s)).sum := by
  induction R with
  | nil => simp [testRow,mass,value]
  | cons q R ih =>
    have e (z : ℤ) : mass (q::R) s z =
        testRow q s (fun w => if z = w then 1 else 0) + mass R s z := by
      simp [mass,value]
    rw [List.map_cons,List.sum_cons,← ih]
    simp only [testRow,e,sum_add_distrib,mul_add,pairCount,← mul_sum,mul_assoc]

theorem pair_energy (R : List (Row α)) (s : α) : pairs R s = energy R s := by
  simp only [energy,value,pairs,row_pairs]

/-- One integer, computed at the mixed-radix assignment, decides the identity. -/
theorem energy_test (R : List (Row α)) (D : List ℤ) (B : Box)
    (v : α → List ℤ) (s : α) (special : v s = weights B)
    (pos : ∀ d ∈ D, 0 < d) (incl : ∀ p ∈ R, p.step ∈ D)
    (bounds : ∀ p ∈ R, ∀ i : ℤ, 0 ≤ i → i ≤ D.sum-p.step →
      InBox B v (fun x => p.start x+i) ∧ InBox B v (fun x => stop p x+i)) :
    pairs R s = 0 ↔ ∀ x f, value R x f = 0 := by
  rw [pair_energy]
  exact (energy_zero _ _).trans (radix R D B v s special pos incl bounds)

end AffineIdentity
