import Cube
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset

/- A lower bound valid for every such cube, irrespective of construction.
Each positive line needs two units of credit. A positive cell contributes
one unit on each axis, and a bonus on at most one axis. -/
namespace NumberCube
open Finset
variable {n : ℕ}

def live (v : ℕ) : ℕ := if v = 0 then 0 else 1
def support (C : Box n) : ℕ := ∑ x, ∑ y, ∑ z, live (C x y z)

def pay (s v : ℕ) : ℕ := if v = 0 then 0 else if v = s then 2 else 1

lemma funded (a : Fin n → ℕ) :
    2 * live (∑ i, a i) ≤ ∑ i, pay (∑ j, a j) (a i) := by
  by_cases hz : (∑ i, a i) = 0
  · simp [hz,live]
  have h : ∃ i, a i ≠ 0 := by
    by_contra! he
    apply hz
    simp [he]
  obtain ⟨i,hi⟩ := h
  let p := fun i => pay (∑ j, a j) (a i)
  rw [live,if_neg hz]
  by_cases eq : a i = ∑ j, a j
  · have hle : p i ≤ ∑ j, p j := single_le_sum (f := p) (fun j _ => Nat.zero_le _) (mem_univ i)
    have he : p i = 2 := by simp [p,pay,eq,hz]
    exact le_trans (by rw [he]) hle
  have hj : ∃ j, j ≠ i ∧ a j ≠ 0 := by
    by_contra! h
    exact eq (sum_eq_single_of_mem i (mem_univ _) (fun j _ hj => h j hj)).symm
  obtain ⟨j,hji,hj⟩ := hj
  have hs : (∑ k ∈ ({j,i} : Finset (Fin n)), p k) ≤ ∑ k, p k :=
    sum_le_sum_of_subset (subset_univ _)
  apply le_trans _ hs
  rw [sum_pair hji]
  unfold p pay
  split_ifs <;> omega

lemma distinct {C : Box n} (he : Exact C) : Function.Injective (line C) := by
  obtain ⟨e,h⟩ := he
  intro i j hij
  obtain ⟨a,rfl⟩ := e.surjective i
  obtain ⟨b,rfl⟩ := e.surjective j
  rw [h,h] at hij
  exact congrArg e (Fin.ext hij)

lemma budget {C : Box n} (he : Exact C) (x y z : Fin n) :
    pay (line C (0,y,z)) (C x y z) +
    pay (line C (1,x,z)) (C x y z) +
    pay (line C (2,x,y)) (C x y z) ≤ 4*live (C x y z) := by
  have a : line C (0,y,z) ≠ line C (1,x,z) := (distinct he).ne (by simp)
  have b : line C (0,y,z) ≠ line C (2,x,y) := (distinct he).ne (by simp)
  have c : line C (1,x,z) ≠ line C (2,x,y) := (distinct he).ne (by simp)
  unfold pay live
  split_ifs <;> omega

lemma income {C : Box n} (he : Exact C) :
    6*n^2 ≤ (∑ l : Line n, 2*live (line C l)) + 2 := by
  obtain ⟨e,h⟩ := he
  rw [← Equiv.sum_comp e]
  have h1 (i : Fin (3*n^2)) : 2*live (line C (e i)) + (if i.val = 0 then 2 else 0) = 2 := by
    rw [h,live]
    split <;> decide
  have hh := sum_congr (s₁ := univ) rfl (fun i _ => h1 i)
  rw [sum_add_distrib] at hh
  by_cases hn : 3*n^2 = 0
  · have : n = 0 := by simpa using hn
    simp [this]
  let z : Fin (3*n^2) := ⟨0,by omega⟩
  have hz : (∑ i : Fin (3*n^2), if i.val = 0 then 2 else 0) = 2 := by
    rw [sum_eq_single_of_mem z (mem_univ _) ?_]
    · rfl
    · intro i _ hi
      exact if_neg (fun h0 => hi (Fin.ext h0))
  rw [hz] at hh
  simp only [sum_const,card_univ,Fintype.card_fin,smul_eq_mul] at hh
  omega

lemma accounting (C : Box n) :
    (∑ l : Line n, 2*live (line C l)) ≤ ∑ x, ∑ y, ∑ z,
      (pay (line C (0,y,z)) (C x y z) +
       pay (line C (1,x,z)) (C x y z) +
       pay (line C (2,x,y)) (C x y z)) := by
  simp only [Line,Fintype.sum_prod_type,Fin.sum_univ_three,sum_add_distrib]
  apply Nat.add_le_add
  · apply Nat.add_le_add
    · rw [sum_comm (f := fun x y => ∑ z, pay (line C (0,y,z)) (C x y z))]
      apply sum_le_sum
      intro y _
      rw [sum_comm (f := fun x z => pay (line C (0,y,z)) (C x y z))]
      apply sum_le_sum
      intro z _
      exact funded (fun x => C x y z)
    · apply sum_le_sum
      intro x _
      rw [sum_comm (f := fun y z => pay (line C (1,x,z)) (C x y z))]
      apply sum_le_sum
      intro z _
      exact funded (fun y => C x y z)
  · apply sum_le_sum
    intro x _
    apply sum_le_sum
    intro y _
    exact funded (C x y)

/-- If s cells are positive, then 4s+2 ≥ 6n². -/
theorem lower (n : ℕ) (C : Box n) (he : Exact C) : 6*n^2 ≤ 4*support C + 2 := by
  apply le_trans (income he)
  apply Nat.add_le_add_right
  apply le_trans (accounting C)
  simp only [support,mul_sum]
  exact sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ => budget he x y z

end NumberCube
