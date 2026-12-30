import Mathlib
/-! Rounding a fractional sparse half, using the edge convention of Erdős 128. -/
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
noncomputable section
variable {V : Type*} [Fintype V]
set_option maxHeartbeats 1200000

def energy (G : SimpleGraph V) (x : V → ℝ) : ℝ :=
  ∑ i, ∑ j, if G.Adj i j then x i * x j else 0

def frac (x : V → ℝ) := univ.filter fun i => 0 < x i ∧ x i < 1
def dir (a b i : V) : ℝ := (if i = a then 1 else 0) - (if i = b then 1 else 0)
def slope (G : SimpleGraph V) (x : V → ℝ) (a b : V) :=
  ∑ i, ∑ j, if G.Adj i j then dir a b i * x j + x i * dir a b j else 0

lemma step (G : SimpleGraph V) (x : V → ℝ) (box : ∀ i, 0 ≤ x i ∧ x i ≤ 1)
    (a b : V) (ha : a ∈ frac x) (hb : b ∈ frac x) (ne : a ≠ b)
    (down : slope G x a b ≤ 0) :
    ∃ y : V → ℝ, (∀ i, 0 ≤ y i ∧ y i ≤ 1) ∧ ∑ i, y i = ∑ i, x i ∧
      energy G y ≤ energy G x ∧ (frac y).card < (frac x).card := by
  let t := min (1-x a) (x b)
  let y := fun i => x i + t * dir a b i
  have ta := (mem_filter.mp ha).2
  have tb := (mem_filter.mp hb).2
  have pos : 0 ≤ t := le_min (by linarith) tb.1.le
  have ua : t ≤ 1-x a := min_le_left _ _
  have ub : t ≤ x b := min_le_right _ _
  have ya : y a = x a + t := by simp [y,dir,ne]
  have yb : y b = x b - t := by simp [y,dir,Ne.symm ne,sub_eq_add_neg]
  have same (i : V) (p : i ≠ a) (q : i ≠ b) : y i = x i := by simp [y,dir,p,q]
  refine ⟨y,?_,?_,?_,?_⟩
  · intro i
    by_cases p : i = a
    · rw [p,ya]; constructor <;> linarith
    by_cases q : i = b
    · rw [q,yb]; constructor <;> linarith
    rw [same i p q]; exact box i
  · have zero : ∑ i, dir a b i = 0 := by simp [dir,sum_sub_distrib]
    simp only [y,sum_add_distrib,← mul_sum,zero,mul_zero,add_zero]
  · apply le_trans _ (add_le_of_nonpos_right (mul_nonpos_of_nonneg_of_nonpos pos down) :
      energy G x + t * slope G x a b ≤ energy G x)
    unfold energy slope
    rw [mul_sum,← sum_add_distrib]
    apply sum_le_sum
    intro i _
    rw [mul_sum,← sum_add_distrib]
    apply sum_le_sum
    intro j _
    by_cases e : G.Adj i j
    · simp only [if_pos e,y]
      have prod : dir a b i * dir a b j ≤ 0 := by
        have ij := e.ne
        unfold dir
        split_ifs <;> norm_num
        all_goals grind
      nlinarith only [mul_nonpos_of_nonneg_of_nonpos (sq_nonneg t) prod]
    · simp [e]
  · apply card_lt_card
    have sub : frac y ⊆ frac x := by
      intro i hi
      by_cases p : i = a
      · exact p.symm ▸ ha
      by_cases q : i = b
      · exact q.symm ▸ hb
      exact mem_filter.mpr ⟨mem_univ _,same i p q ▸ (mem_filter.mp hi).2⟩
    apply (ssubset_iff_of_subset sub).mpr
    rcases le_total (1-x a) (x b) with h|h
    · refine ⟨a,ha,fun k => ?_⟩
      have ht : t = 1-x a := min_eq_left h
      linarith [(mem_filter.mp k).2.2]
    · refine ⟨b,hb,fun k => ?_⟩
      have ht : t = x b := min_eq_right h
      linarith [(mem_filter.mp k).2.1]

theorem reduce (G : SimpleGraph V) (x : V → ℝ) (box : ∀ i, 0 ≤ x i ∧ x i ≤ 1) :
    ∃ y : V → ℝ, (∀ i, 0 ≤ y i ∧ y i ≤ 1) ∧ ∑ i, y i = ∑ i, x i ∧
      energy G y ≤ energy G x ∧ (frac y).card ≤ 1 := by
  induction h : (frac x).card using Nat.strong_induction_on generalizing x with
  | h k ih =>
    by_cases few : (frac x).card ≤ 1
    · exact ⟨x,box,rfl,le_rfl,few⟩
    obtain ⟨a,ha,b,hb,ne⟩ := one_lt_card.mp (lt_of_not_ge few)
    have rev : slope G x b a = -slope G x a b := by
      unfold slope
      simp only [← sum_neg_distrib]
      apply sum_congr rfl
      intro i _
      apply sum_congr rfl
      intro j _
      split
      · unfold dir; ring
      · simp
    have s := step G x box a b ha hb ne
    obtain ⟨z,bz,sz,ez,hz⟩ := (le_total (slope G x a b) 0).elim s
      (fun p => step G x box b a hb ha ne.symm (by rw [rev]; exact neg_nonpos.mpr p))
    obtain ⟨y,by',sy,ey,hy⟩ := ih _ (hz.trans_eq h) z bz rfl
    exact ⟨y,by',sy.trans sz,ey.trans ez,hy⟩

lemma integral (G : SimpleGraph V) (S : Finset V) :
    energy G (fun i => if i ∈ S then 1 else 0) =
      2 * (((G.induce (S : Set V)).edgeSet.ncard) : ℝ) := by
  let F := G.induce (S : Set V)
  have hand := F.sum_degrees_eq_twice_card_edges
  have card : F.edgeSet.ncard = F.edgeFinset.card := by
    conv => lhs; rw [← F.coe_edgeFinset]
    exact Set.ncard_coe_finset _
  let f := fun i => ∑ j ∈ S, if G.Adj i j then (1 : ℝ) else 0
  calc
    _ = ∑ i ∈ S, f i := by
      unfold energy
      have convertSum (g : V → ℝ) :
          (∑ i ∈ S, g i) = ∑ i, if i ∈ S then g i else 0 := by
        rw [sum_ite_mem,univ_inter]
      rw [convertSum]
      apply sum_congr rfl
      intro i _
      by_cases hi : i ∈ S
      · simp only [hi,if_true,one_mul]
        unfold f
        rw [convertSum]
        apply sum_congr rfl
        intro j _
        split_ifs <;> simp
      · simp [hi]
    _ = ∑ i : (S : Set V), f i := sum_subtype S (fun _ => Iff.rfl) f
    _ = ∑ i, (F.degree i : ℝ) := by
      apply sum_congr rfl
      intro i _
      unfold f
      rw [sum_subtype S (F:=inferInstanceAs (Fintype (S : Set V))) (p:=fun j => j ∈ (S : Set V)) (fun _ => Iff.rfl)]
      rw [← F.card_neighborFinset_eq_degree, sum_boole]
      congr 2
      ext j
      simp [F]
    _ = _ := by
      change _ = 2 * (F.edgeSet.ncard : ℝ)
      rw [card,← Nat.cast_sum,hand]
      push_cast
      rfl

theorem rounding (G : SimpleGraph V) (x : V → ℝ)
    (box : ∀ i, 0 ≤ x i ∧ x i ≤ 1)
    (mass : (Fintype.card V : ℝ) ≤ 2 * ∑ i, x i)
    (bound : 25 * energy G x ≤ (Fintype.card V : ℝ)^2) :
    ∃ S : Set V, 2*S.ncard+1 ≥ Fintype.card V ∧
      50 * (G.induce S).edgeSet.ncard ≤ Fintype.card V ^ 2 := by
  obtain ⟨y,by',sy,ey,hy⟩ := reduce G x box
  let S := univ.filter fun i => y i = 1
  let z := fun i => if i ∈ S then (1 : ℝ) else 0
  have low (i : V) : 0 ≤ z i := by unfold z; split <;> norm_num
  have sub (i : V) : z i ≤ y i := by
    unfold z
    split
    · rename_i hi; exact (mem_filter.mp hi).2.ge
    · exact (by' i).1
  have energy' : energy G z ≤ energy G y := by
    apply sum_le_sum
    intro i _
    apply sum_le_sum
    intro j _
    split
    · exact mul_le_mul (sub i) (sub j) (low _) (by' i).1
    · exact le_rfl
  have rem : ∑ i ∈ frac y, y i < 1 := by
    by_cases h : (frac y).Nonempty
    · have hlt := sum_lt_sum_of_nonempty (f:=y) (g:=fun _ => (1 : ℝ)) h
        (fun i hi => (mem_filter.mp hi).2.2)
      have hcard := le_antisymm hy (card_pos.mpr h)
      simpa [hcard] using hlt
    · simp [not_nonempty_iff_eq_empty.mp h]
  have splitMass : ∑ i, y i = (S.card : ℝ) + ∑ i ∈ frac y, y i := by
    have full : (S.card : ℝ) = ∑ i ∈ S, (1 : ℝ) := by simp
    rw [full]
    unfold S frac
    rw [sum_filter,sum_filter,← sum_add_distrib]
    apply sum_congr rfl
    intro i _
    have h := by' i
    split_ifs <;> grind
  refine ⟨(S : Set V),?_,?_⟩
  · rw [Set.ncard_coe_finset]
    have h : (Fintype.card V : ℝ) < 2*(S.card : ℝ)+2 := by linarith
    have k : Fintype.card V < 2*S.card+2 := by exact_mod_cast h
    omega
  · have e : 2 * (((G.induce (S : Set V)).edgeSet.ncard) : ℝ) ≤ energy G x :=
      (integral G S).symm.le.trans (energy'.trans ey)
    have b : 50 * (((G.induce (S : Set V)).edgeSet.ncard) : ℝ) ≤ (Fintype.card V : ℝ)^2 := by linarith
    exact_mod_cast b

/-- Edge moment bounds on a nonempty finite family of fractional halves. -/
theorem meanHalf {K : Type*} [Fintype K] [Nonempty K]
    (G : SimpleGraph V) (x : K → V → ℝ) (cost : V → V → ℝ)
    (box : ∀ k i, 0 ≤ x k i ∧ x k i ≤ 1)
    (mass : ∀ k, (Fintype.card V : ℝ) ≤ 2 * ∑ i, x k i)
    (moments : ∀ i j, G.Adj i j →
      ∑ k, x k i * x k j ≤ (Fintype.card K : ℝ) * cost i j)
    (bound : 25 * (∑ i, ∑ j, if G.Adj i j then cost i j else 0) ≤
      (Fintype.card V : ℝ)^2) :
    ∃ S : Set V, 2*S.ncard+1 ≥ Fintype.card V ∧
      50 * (G.induce S).edgeSet.ncard ≤ Fintype.card V ^ 2 := by
  have upper : ∑ k, energy G (x k) ≤ (Fintype.card K : ℝ) *
      (∑ i, ∑ j, if G.Adj i j then cost i j else 0) := by
    unfold energy
    rw [sum_comm, mul_sum]
    apply sum_le_sum
    intro i _
    rw [sum_comm, mul_sum]
    apply sum_le_sum
    intro j _
    by_cases h : G.Adj i j
    · simpa only [if_pos h] using moments i j h
    · simp [h]
  have existsGood : ∃ k, 25 * energy G (x k) ≤ (Fintype.card V : ℝ)^2 := by
    by_contra! bad
    have lower := sum_lt_sum_of_nonempty (s := (univ : Finset K))
      univ_nonempty (fun k _ => bad k)
    rw [sum_const, card_univ, nsmul_eq_mul, ← mul_sum] at lower
    have h := mul_le_mul_of_nonneg_left bound (Nat.cast_nonneg (α := ℝ) (Fintype.card K))
    linarith
  obtain ⟨k,hk⟩ := existsGood
  exact rounding G (x k) (box k) (mass k) hk

theorem localLoss (q r : ℝ) (hr : 0 ≤ r) (small : 500*r ≤ q) :
    7*q*r + 9/16*r^2 ≤ 141/10000*q^2 := by
  nlinarith only [sq_nonneg r, sq_nonneg (q-500*r), mul_nonneg hr (sub_nonneg.mpr small)]

theorem linkLoss (q r u v : ℝ) (hr : 0 ≤ r) (hv : 0 ≤ v)
    (small : 500*r ≤ q) (small' : 500*v ≤ u) :
    117/4*r*v + 72/13*(q*v+u*r) ≤ 282/10000*q*u := by
  nlinarith only [mul_nonneg hr hv, mul_nonneg hr (sub_nonneg.mpr small'),
    mul_nonneg hv (sub_nonneg.mpr small), mul_nonneg (sub_nonneg.mpr small) (sub_nonneg.mpr small')]

theorem denseHalf {K : Type*} [Fintype K] [Nonempty K]
    (G : SimpleGraph V) (x : K → V → ℝ) (cost : V → V → ℝ)
    (a b s e p m : ℝ)
    (order : (Fintype.card V : ℝ) = 13 * (a+b))
    (nonneg : 0 ≤ p) (miss : 0 ≤ m) (star : p ≤ e)
    (edges : 2*e + m ≤ 2*a*b)
    (trivialBound : s ≤ a^2 + b^2)
    (pairs : s + 2*e ≤ (a+b)^2)
    (weighted : a*b*s ≤ (a^2 + b^2)*(p+m))
    (box : ∀ k i, 0 ≤ x k i ∧ x k i ≤ 1)
    (mass : ∀ k, (Fintype.card V : ℝ) ≤ 2 * ∑ i, x k i)
    (moments : ∀ i j, G.Adj i j →
      ∑ k, x k i * x k j ≤ (Fintype.card K : ℝ) * cost i j)
    (charge : (∑ i, ∑ j, if G.Adj i j then cost i j else 0) ≤
      2*(3*s + 13*e - (72/13)*p + (141/10000)*(s+2*e))) :
    ∃ S : Set V, 2*S.ncard+1 ≥ Fintype.card V ∧
      50 * (G.induce S).edgeSet.ncard ≤ Fintype.card V ^ 2 := by
  have diag : s ≤ (a-b)^2 + 2*(p+m) := by
    by_cases h : a*b ≤ p+m
    · nlinarith
    · have pos : 0 < a*b := by linarith
      apply (mul_le_mul_iff_right₀ pos).mp
      nlinarith only [weighted, mul_nonneg (sq_nonneg (a-b)) (sub_nonneg.mpr (not_le.mp h).le)]
  have ds : s ≤ (a+b)^2 - 4*e + 2*p := by nlinarith
  have em : 4*e ≤ (a+b)^2 := by nlinarith [sq_nonneg (a-b)]
  apply meanHalf G x cost box mass moments
  rw [order]
  nlinarith only [charge, pairs, ds, em, star, sq_nonneg (a+b)]
end
end SparseHalf
