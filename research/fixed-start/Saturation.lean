import Shifts
namespace NumberCube
open Finset
namespace Free
variable {n : ℕ}

/-- At the incidence lower bound, every occupied cell matches one of
the three line sums through it. This step allows signed entries. -/
lemma attained {C : Array3 ℤ n} (hi : Distinct C) (hn : ∀ l, line C l ≠ 0)
    (hs : 2*support C = 3*n^2) (x y z : Fin n) (h : C x y z ≠ 0) :
    C x y z = line C (0,y,z) ∨ C x y z = line C (1,x,z) ∨
    C x y z = line C (2,x,y) := by
  let p (t : Triple n) := pay (line C (0,t.2.1,t.2.2)) (C t.1 t.2.1 t.2.2) +
    pay (line C (1,t.1,t.2.2)) (C t.1 t.2.1 t.2.2) +
    pay (line C (2,t.1,t.2.1)) (C t.1 t.2.1 t.2.2)
  let q (t : Triple n) := 4*live (C t.1 t.2.1 t.2.2)
  have le (t : Triple n) (_ : t ∈ univ) : p t ≤ q t := budget hi _ _ _
  have eq : ∑ t, p t = ∑ t, q t := by
    refine le_antisymm (sum_le_sum le) ?_
    have ht := accounting C
    rw [nozero (not_exists.mpr hn)] at ht
    have he : 4 * support C = 6*n^2 := by omega
    rw [← he] at ht
    simpa only [p,q,Triple,Fintype.sum_prod_type,support,mul_sum] using ht
  have hz := (sum_eq_sum_iff_of_le le).mp eq (x,y,z) (mem_univ _)
  by_contra! he
  simp [p,q,pay,live,h,he.1,he.2.1,he.2.2] at hz

lemma mass_identity (C : Array3 ℤ n) :
    (∑ l, line C l) = 3 * ∑ x, ∑ y, ∑ z, C x y z := by
  have flip (y : Fin n) : (∑ z, ∑ x, C x y z) = ∑ x, ∑ z, C x y z := sum_comm
  have flip' (x : Fin n) : (∑ z, ∑ y, C x y z) = ∑ y, ∑ z, C x y z := sum_comm
  simp only [Line,Fintype.sum_prod_type,Fin.sum_univ_three]
  simp [line,flip,flip']
  rw [sum_comm (f := fun y x => ∑ z, C x y z)]
  ring

private def credit (k t v : ℤ) := if v = t then max (k-t) 0 else 0

private lemma credit_limit (k t : ℤ) (row : Fin n → ℤ)
    (ht : 0 < t) (hp : ∀ i, 0 ≤ row i) (he : ∑ i, row i = t) :
    ∑ i, credit k t (row i) ≤ max (k-t) 0 := by
  by_cases h : ∃ i, row i = t
  · obtain ⟨i,hi⟩ := h
    rw [sum_eq_single_of_mem i (mem_univ _)]
    · simp [credit,hi]
    intro j _ hj
    have ne : row j ≠ t := by
      intro hz
      have hh : (∑ u ∈ ({j,i} : Finset (Fin n)), row u) ≤ ∑ u, row u :=
        sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun u _ _ => hp u)
      rw [sum_pair hj,hz,hi,he] at hh
      omega
    simp [credit,ne]
  · push Not at h
    simp [credit,h]

/-- Distinct singleton sums leave a bounded total shortfall below k. -/
theorem shortfall {C : Array3 ℤ n} (hi : Distinct C) (hp : ∀ l, 0 < line C l)
    (hs : 2*support C = 3*n^2) (k : ℤ) :
    k * (support C : ℤ) ≤ (∑ x, ∑ y, ∑ z, C x y z) +
      ∑ l, max (k - line C l) 0 := by
  have he := attained hi (fun l => (hp l).ne') hs
  have hc (x y z : Fin n) : 0 ≤ C x y z := by
    by_cases h : C x y z = 0
    · omega
    rcases he x y z h with e|e|e <;> rw [e] <;> exact (hp _).le
  let u (x y z : Fin n) := credit k (line C (0,y,z)) (C x y z)
  let v (x y z : Fin n) := credit k (line C (1,x,z)) (C x y z)
  let w (x y z : Fin n) := credit k (line C (2,x,y)) (C x y z)
  have costs (x y z : Fin n) :
      k * (live (C x y z) : ℤ) ≤ C x y z + (u x y z + v x y z + w x y z) := by
    by_cases h : C x y z = 0
    · simp [live,h,u,v,w,credit]; split_ifs <;> omega
    have ho := he x y z h
    simp only [live,if_neg h,Nat.cast_one,mul_one,u,v,w,credit]
    split_ifs <;> omega
  have hcost := sum_le_sum (s := univ) (fun x _ => sum_le_sum (s := univ)
    (fun y _ => sum_le_sum (s := univ) (fun z _ => costs x y z)))
  simp only [sum_add_distrib,← mul_sum] at hcost
  simp only [support,Nat.cast_sum]
  refine hcost.trans (add_le_add (le_refl _) ?_)
  simp only [Line,Fintype.sum_prod_type,Fin.sum_univ_three]
  apply add_le_add
  · apply add_le_add
    · rw [sum_comm (f := fun x y => ∑ z, u x y z)]
      refine sum_le_sum fun y _ => ?_
      rw [sum_comm (f := fun x z => u x y z)]
      exact sum_le_sum fun z _ => credit_limit k _ (fun x => C x y z)
        (hp (0,y,z)) (fun x => hc x y z) rfl
    · refine sum_le_sum fun x _ => ?_
      rw [sum_comm (f := fun y z => v x y z)]
      exact sum_le_sum fun z _ => credit_limit k _ (fun y => C x y z)
        (hp (1,x,z)) (fun y => hc x y z) rfl
  · exact sum_le_sum fun x _ => sum_le_sum fun y _ =>
      credit_limit k _ (C x y) (hp (2,x,y)) (hc x y) rfl

end Free
end NumberCube
