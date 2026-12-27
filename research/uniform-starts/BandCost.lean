import Prescribed
namespace NumberCube.Band
open Finset
variable {n : ℕ}

/- A line with sum below twice the first target costs five units. A line
with a larger sum costs four. No occupied cell can pay more than nine
units across its three lines. -/
def demand (a t : ℤ) : ℕ := if t < 2*a then 5 else 4

def contribution (a t v : ℤ) : ℕ :=
  if v = 0 then 0 else if v < a then 3 else if v = t then 5 else 2

lemma chip {a t v : ℤ} (hv : v ≠ 0) : 2 ≤ contribution a t v := by
  unfold contribution
  split_ifs <;> omega

lemma extra {a t v : ℤ} (hv : v ≠ 0) (h : v < a) : 3 ≤ contribution a t v := by
  simp [contribution,hv,h]

lemma both (a t : ℤ) (p : Fin n → ℤ) (i j : Fin n) (ne : i ≠ j) :
    contribution a t (p i) + contribution a t (p j) ≤
      ∑ k, contribution a t (p k) := by
  rw [← sum_pair (f := fun k => contribution a t (p k)) ne]
  exact sum_le_sum_of_subset (subset_univ _)

lemma companion (p : Fin n → ℤ) (i : Fin n) (h : p i ≠ ∑ j, p j) :
    ∃ j, j ≠ i ∧ p j ≠ 0 := by
  by_contra! he
  exact h (sum_eq_single_of_mem i (mem_univ _) (fun j _ hj => he j hj)).symm

lemma paid (a : ℤ) (ha : 0 < a) (p : Fin n → ℤ) (ht : a ≤ ∑ k, p k) :
    demand a (∑ k, p k) ≤ ∑ k, contribution a (∑ j, p j) (p k) := by
  let t := ∑ k, p k
  change a ≤ t at ht
  change demand a t ≤ ∑ k, contribution a t (p k)
  have hd : demand a t ≤ 5 := by unfold demand; split <;> decide
  by_cases low : ∃ i, p i ≠ 0 ∧ p i < a
  · obtain ⟨i,hi,h⟩ := low
    obtain ⟨j,hj,hne⟩ := companion p i (show p i ≠ t by omega)
    exact hd.trans ((Nat.add_le_add (extra hi h) (chip hne)).trans (both a t p i j hj.symm))
  push Not at low
  have nonneg (k : Fin n) : 0 ≤ p k := by
    by_cases h : p k = 0
    · omega
    exact ha.le.trans (low k h)
  have ex : ∃ i, p i ≠ 0 := by
    by_contra! hu
    have : t = 0 := sum_eq_zero (fun k _ => hu k)
    omega
  obtain ⟨i,hi⟩ := ex
  have ai := low i hi
  by_cases eq : p i = t
  · have hh := single_le_sum (f := fun k => contribution a t (p k))
      (fun k _ => Nat.zero_le _) (mem_univ i)
    exact hd.trans (le_trans (by simp [contribution,eq,not_lt.mpr ht,
      show t ≠ 0 by omega]) hh)
  obtain ⟨j,hj,hne⟩ := companion p i eq
  have aj := low j hne
  have h : (∑ k ∈ ({i,j} : Finset (Fin n)), p k) ≤ t :=
    sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun k _ _ => nonneg k)
  rw [sum_pair hj.symm] at h
  rw [demand,if_neg (by omega)]
  exact (Nat.add_le_add (chip hi) (chip hne)).trans (both a t p i j hj.symm)

lemma total (C : Free.Array3 ℤ n) (hi : Free.Distinct C) (a : ℤ) (x y z : Fin n) :
    contribution a (Free.line C (0,y,z)) (C x y z) +
    contribution a (Free.line C (1,x,z)) (C x y z) +
    contribution a (Free.line C (2,x,y)) (C x y z) ≤ 9*Free.live (C x y z) := by
  have h1 : Free.line C (0,y,z) ≠ Free.line C (1,x,z) := hi.ne (by simp)
  have h2 : Free.line C (0,y,z) ≠ Free.line C (2,x,y) := hi.ne (by simp)
  have h3 : Free.line C (1,x,z) ≠ Free.line C (2,x,y) := hi.ne (by simp)
  unfold contribution Free.live
  split_ifs <;> omega

theorem budget (C : Free.Array3 ℤ n) (hi : Free.Distinct C) (a : ℤ) (ha : 0 < a)
    (hr : ∀ l, a ≤ Free.line C l) :
    (∑ l, demand a (Free.line C l)) ≤ 9*Free.support C := by
  have h := sum_le_sum (s := univ) fun x _ => sum_le_sum (s := univ) fun y _ =>
    sum_le_sum (s := univ) fun z _ => total C hi a x y z
  unfold Free.support
  simp only [mul_sum]
  refine le_trans ?_ h
  simp only [Line,Fintype.sum_prod_type,Fin.sum_univ_three,sum_add_distrib]
  apply Nat.add_le_add
  · apply Nat.add_le_add
    · rw [sum_comm (f := fun x y => ∑ z, contribution a (Free.line C (0,y,z)) (C x y z))]
      refine sum_le_sum fun y _ => ?_
      rw [sum_comm (f := fun x z => contribution a (Free.line C (0,y,z)) (C x y z))]
      exact sum_le_sum fun z _ => paid a ha (fun x => C x y z) (hr (0,y,z))
    · refine sum_le_sum fun x _ => ?_
      rw [sum_comm (f := fun y z => contribution a (Free.line C (1,x,z)) (C x y z))]
      exact sum_le_sum fun z _ => paid a ha (fun y => C x y z) (hr (1,x,z))
  · exact sum_le_sum fun x _ => sum_le_sum fun y _ => paid a ha (C x y) (hr (2,x,y))

end NumberCube.Band
