import Prescribed

namespace NumberCube.Weighted
open Finset
variable {n : ℕ}

/- The payment from a cell depends on its value v and the sum t of the
line under inspection. A cell with v = t can get the special rate on
at most one line. The threshold k and scale b are free parameters. -/
def bonus (k b v : ℤ) := min b (max (k-v) 0)

def price (a k b t v : ℤ) : ℤ :=
  if v = 0 then 0 else if v < a then 3*b else
    if v = t then 5*b - 2 * bonus k b v else 2*b + bonus k b v

def fee (k b t : ℤ) := 5*b - max (t-(2*k-b)) 0 - 2 * max (k-t) 0

lemma bounds (k v : ℤ) {b : ℤ} (hb : 0 ≤ b) :
    0 ≤ bonus k b v ∧ bonus k b v ≤ b := by unfold bonus; omega

lemma floor_price (a k t v : ℤ) {b : ℤ} (hb : 0 ≤ b) (h : v ≠ 0) :
    2*b ≤ price a k b t v := by
  have := bounds k v hb
  unfold price
  split_ifs <;> omega

lemma partner (p : Fin n → ℤ) (i : Fin n) (h : p i ≠ ∑ j, p j) :
    ∃ j, j ≠ i ∧ p j ≠ 0 := by
  by_contra! he
  exact h (sum_eq_single_of_mem i (mem_univ _) (fun j _ hj => he j hj)).symm

lemma line_bound (a k b : ℤ) (ha : 0 < a) (hb : 0 ≤ b)
    (p : Fin n → ℤ) (ht : a ≤ ∑ i, p i) :
    fee k b (∑ i, p i) ≤ ∑ i, price a k b (∑ j, p j) (p i) := by
  let t := ∑ j, p j
  let w := fun i => price a k b t (p i)
  change a ≤ t at ht
  change fee k b t ≤ ∑ i, w i
  have nn (i) : 0 ≤ w i := by
    by_cases h : p i = 0
    · simp [w,price,h]
    exact le_trans (by omega) (floor_price a k t _ hb h)
  have pair (i j) (h : i ≠ j) : w i + w j ≤ ∑ l, w l := by
    rw [← sum_pair (f := w) h]
    exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun x _ _ => nn x)
  have limit : fee k b t ≤ 5*b := by unfold fee; omega
  by_cases small : ∃ i, p i ≠ 0 ∧ p i < a
  · obtain ⟨i,hi,hs⟩ := small
    obtain ⟨j,hj,hne⟩ := partner p i (show p i ≠ t by omega)
    have h₁ : w i = 3*b := by simp [w,price,hi,hs]
    have h₂ : 2*b ≤ w j := floor_price a k t _ hb hne
    exact le_trans (by omega) (pair i j hj.symm)
  push Not at small
  have pos (i) : 0 ≤ p i := by
    by_cases h : p i = 0
    · omega
    exact ha.le.trans (small i h)
  have ex : ∃ i, p i ≠ 0 := by
    by_contra! hu
    have : t = 0 := sum_eq_zero (fun l _ => hu l)
    omega
  obtain ⟨i,hi⟩ := ex
  have single (i) (h : p i = t) : fee k b t ≤ ∑ l, w l := by
    refine le_trans ?_ (single_le_sum (f := w) (fun x _ => nn x) (mem_univ i))
    simp only [w,price,h,if_neg (show t ≠ 0 by omega),if_neg (not_lt.mpr ht),ite_true]
    unfold fee bonus
    omega
  by_cases he : p i = t
  · exact single i he
  obtain ⟨j,hj,hne⟩ := partner p i he
  by_cases he' : p j = t
  · exact single j he'
  by_cases more : ∃ l, l ≠ i ∧ l ≠ j ∧ p l ≠ 0
  · obtain ⟨l,li,lj,hl⟩ := more
    have hh : w l + (w i + w j) ≤ ∑ r, w r := by
      rw [← sum_pair (f := w) hj.symm, ← sum_insert (by simp [li,lj] : l ∉ ({i,j} : Finset (Fin n)))]
      exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun x _ _ => nn x)
    have h₁ : 2*b ≤ w i := floor_price a k t _ hb hi
    have h₂ : 2*b ≤ w j := floor_price a k t _ hb hne
    have h₃ : 2*b ≤ w l := floor_price a k t _ hb hl
    omega
  have eq : p i + p j = t := by
    rw [← sum_pair (f := p) hj.symm]
    refine sum_subset (subset_univ _) fun l _ hn => ?_
    simp only [mem_insert,mem_singleton,not_or] at hn
    exact by_contra (fun h => more ⟨l,hn.1,hn.2,h⟩)
  refine le_trans ?_ (pair i j hj.symm)
  simp only [w,price,if_neg hi,if_neg hne,if_neg (not_lt.mpr (small i hi)),
    if_neg (not_lt.mpr (small j hne)),if_neg he,if_neg he']
  unfold fee bonus
  omega

lemma cell_bound (C : Free.Array3 ℤ n) (hi : Free.Distinct C) (a k b : ℤ)
    (hb : 0 ≤ b) (x y z : Fin n) :
    price a k b (Free.line C (0,y,z)) (C x y z) +
    price a k b (Free.line C (1,x,z)) (C x y z) +
    price a k b (Free.line C (2,x,y)) (C x y z) ≤ 9*b*(Free.live (C x y z) : ℤ) := by
  have h1 : Free.line C (0,y,z) ≠ Free.line C (1,x,z) := hi.ne (by simp)
  have h2 : Free.line C (0,y,z) ≠ Free.line C (2,x,y) := hi.ne (by simp)
  have h3 : Free.line C (1,x,z) ≠ Free.line C (2,x,y) := hi.ne (by simp)
  have := bounds k (C x y z) hb
  unfold price Free.live
  split_ifs <;> simp only [Nat.cast_zero,Nat.cast_one,mul_zero,mul_one] <;> omega

theorem budget (C : Free.Array3 ℤ n) (hi : Free.Distinct C) (a k b : ℤ)
    (ha : 0 < a) (hb : 0 ≤ b) (hr : ∀ l, a ≤ Free.line C l) :
    (∑ l, fee k b (Free.line C l)) ≤ 9*b*(Free.support C : ℤ) := by
  have h := sum_le_sum (s := univ) fun x _ => sum_le_sum (s := univ) fun y _ =>
    sum_le_sum (s := univ) fun z _ => cell_bound C hi a k b hb x y z
  unfold Free.support
  simp only [Nat.cast_sum,mul_sum]
  refine le_trans ?_ h
  simp only [Line,Fintype.sum_prod_type,Fin.sum_univ_three,sum_add_distrib]
  apply add_le_add
  · apply add_le_add
    · rw [sum_comm (f := fun x y => ∑ z, price a k b (Free.line C (0,y,z)) (C x y z))]
      refine sum_le_sum fun y _ => ?_
      rw [sum_comm (f := fun x z => price a k b (Free.line C (0,y,z)) (C x y z))]
      exact sum_le_sum fun z _ => line_bound a k b ha hb (fun x => C x y z) (hr (0,y,z))
    · refine sum_le_sum fun x _ => ?_
      rw [sum_comm (f := fun y z => price a k b (Free.line C (1,x,z)) (C x y z))]
      exact sum_le_sum fun z _ => line_bound a k b ha hb (fun y => C x y z) (hr (1,x,z))
  · exact sum_le_sum fun x _ => sum_le_sum fun y _ => line_bound a k b ha hb (C x y) (hr (2,x,y))

end NumberCube.Weighted
