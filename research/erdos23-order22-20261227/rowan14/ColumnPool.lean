import Duo
/-! An exact reduction of the column search for the Duo budget. -/
namespace ColumnPool
open Finset PrefixTree Spare OpenSetBound
variable {n : ℕ}

def pool (E : Edges n) (k d : ℕ) :=
  (available E k d).filter fun j => d - seen E j < (late n k).card

theorem trim (E : Edges n) (k d : ℕ) (R : Finset (Fin n)) :
    Duo.budget E k d (R ∩ pool E k d) ≤ Duo.budget E k d R := by
  let S := R ∩ pool E k d
  let D := (R ∩ available E k d) \ S
  let t := (late n k).card
  let fee := fun j => d - seen E j
  let width := fun A : Finset (Fin n) => (choices E k d).sup (fun J => (J \ A).card)
  have sub : S ⊆ R := inter_subset_left
  have paid : t * D.card ≤ ∑ j ∈ R \ S, fee j := by
    have each (j) (hj : j ∈ D) : t ≤ fee j := by
      obtain ⟨h,hs⟩ := mem_sdiff.mp hj
      obtain ⟨r,a⟩ := mem_inter.mp h
      exact Nat.le_of_not_gt (fun lt => hs (mem_inter.mpr ⟨r,mem_filter.mpr ⟨a,lt⟩⟩))
    have incl : D ⊆ R \ S := by
      intro j hj
      obtain ⟨h,hs⟩ := mem_sdiff.mp hj
      exact mem_sdiff.mpr ⟨(mem_inter.mp h).1,hs⟩
    have total := sum_le_sum (s := D) each
    rw [sum_const,smul_eq_mul,Nat.mul_comm] at total
    exact total.trans (sum_le_sum_of_subset incl)
  have lost : width S ≤ width R + D.card := by
    apply Finset.sup_le
    intro J hJ
    have avail : J ⊆ available E k d := mem_powerset.mp (mem_filter.mp hJ).1
    have cover : J \ S ⊆ (J \ R) ∪ D := by
      intro i hi
      obtain ⟨a,b⟩ := mem_sdiff.mp hi
      by_cases r : i ∈ R
      · exact mem_union_right _ (mem_sdiff.mpr ⟨mem_inter.mpr ⟨r,avail a⟩,b⟩)
      exact mem_union_left _ (mem_sdiff.mpr ⟨a,r⟩)
    exact (card_le_card cover).trans ((card_union_le _ _).trans
      (Nat.add_le_add_right (Finset.le_sup (f := fun U => (U \ R).card) hJ) _))
  change t * width S + ∑ j ∈ S, fee j ≤ t * width R + ∑ j ∈ R, fee j
  rw [← sum_sdiff sub]
  have h := Nat.mul_le_mul_left t lost
  rw [Nat.mul_add] at h
  omega

theorem optimum (E : Edges n) (k d : ℕ) :
    ∃ S ⊆ pool E k d, ∀ R : Finset (Fin n), Duo.budget E k d S ≤ Duo.budget E k d R := by
  obtain ⟨S,hS,hmin⟩ := Finset.exists_min_image (pool E k d).powerset (Duo.budget E k d)
    ⟨∅,mem_powerset.mpr (empty_subset _)⟩
  refine ⟨S,mem_powerset.mp hS,fun R => ?_⟩
  exact (hmin _ (mem_powerset.mpr inter_subset_right)).trans (trim E k d R)

def reject (z : Fin n) (a lo k : ℕ) (E : Edges n) : Bool :=
  decide (∃ S ∈ (pool E k (Strong.bound z a k E)).powerset, Duo.reject z a lo k E S = true)

theorem exactTest (z : Fin n) (a lo k : ℕ) (E : Edges n) :
    reject z a lo k E = true ↔ ∃ R, Duo.reject z a lo k E R = true := by
  unfold reject
  rw [decide_eq_true_eq]
  constructor
  · rintro ⟨S,_,h⟩
    exact ⟨S,h⟩
  rintro ⟨R,h⟩
  let d := Strong.bound z a k E
  obtain ⟨S,hs,best⟩ := optimum E k d
  have early : S ⊆ univ \ late n k := by
    intro j hj
    exact (mem_filter.mp (mem_filter.mp (hs hj)).1).1
  refine ⟨S,mem_powerset.mpr hs,?_⟩
  have le := best R
  unfold Duo.reject at h ⊢
  obtain ⟨_,small⟩ := of_decide_eq_true h
  apply decide_eq_true
  refine ⟨early,?_⟩
  dsimp [d] at le
  omega
end ColumnPool
