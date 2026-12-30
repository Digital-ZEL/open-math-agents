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
end
end SparseHalf
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
noncomputable section
set_option maxHeartbeats 2000000
def near5 (i j : Fin 5) : Prop := i+1=j ∨ j+1=i
def shape (a b d : Fin 5) : Prop :=
  a ≠ b ∧ a ≠ d ∧ b ≠ d ∧ ¬near5 a b ∧ ¬near5 b d

lemma choose5 (m : Fin 5 → ℝ) :
    ∃ a b d, shape a b d ∧ m a ≤ m b ∧
    2 * (∑ i, m i) ≤ 5*(m a+m b) ∧
    (∑ i, m i) ≤ 2*(m a+m b)+m d := by
  obtain ⟨p,_,hp⟩ := exists_max_image univ (fun i => m i + m (i+2)) univ_nonempty
  have tot : ∑ i, m i = m p + m (p+1) + m (p+2) + m (p+3) + m (p+4) := by
    rw [← Equiv.sum_comp (Equiv.addLeft p) m]
    simp only [Fin.sum_univ_succ, Equiv.coe_addLeft, Finset.sum_empty, Finset.univ_eq_empty, add_zero]
    simp only [← add_assoc]
    rfl
  have h (i : Fin 5) : m i + m (i+2) ≤ m p + m (p+2) := hp i (mem_univ _)
  have h1 := h (p+1)
  have h2 := h (p+2)
  have h3 := h (p+3)
  have h4 := h (p+4)
  rw [add_assoc,show (1:Fin 5)+2=3 by decide] at h1
  rw [add_assoc,show (2:Fin 5)+2=4 by decide] at h2
  rw [add_assoc,show (3:Fin 5)+2=0 by decide,add_zero] at h3
  rw [add_assoc,show (4:Fin 5)+2=1 by decide] at h4
  rcases le_total (m p) (m (p+2)) with l|l
  · refine ⟨p,p+2,p+4,?_,l,by linarith,by linarith⟩
    fin_cases p <;> unfold shape near5 <;> decide
  · refine ⟨p+2,p,p+3,?_,l,by linarith,by linarith⟩
    fin_cases p <;> unfold shape near5 <;> decide

lemma fill5 (a b d n : ℝ) (hab : a ≤ b)
    (large : 2*n ≤ 5*(a+b)) (room : n ≤ 2*(a+b)+d) :
    ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ n ≤ 2*(a+b+t*d) ∧ 50*a*(t*d) ≤ n^2 := by
  by_cases h : n ≤ 2*(a+b)
  · exact ⟨0,le_rfl,zero_le_one,by linarith,by nlinarith [sq_nonneg n]⟩
  have pos : 0 < 2*d := by linarith
  let t := (n-2*(a+b))/(2*d)
  have e : t*(2*d) = n-2*(a+b) := div_mul_cancel₀ _ pos.ne'
  refine ⟨t,div_nonneg (by linarith) pos.le,(div_le_one pos).mpr (by linarith),by linarith,?_⟩
  have h1 : 50*a*(t*d) ≤ 25*(a+b)*(t*d) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hab) (show 0 ≤ t*d by linarith)]
  apply h1.trans
  nlinarith [congrArg (fun x => (a+b)*x) e,
    mul_nonneg (show 0 ≤ 5*(a+b)-2*n by linarith) (show 0 ≤ 10*(a+b)-n by linarith)]

def mark5 (a i : Fin 5) : ℝ := if i = a then 1 else 0

lemma point5 (a b d : Fin 5) (hs : shape a b d) (t : ℝ)
    (i j : Fin 5) (h : near5 i j) :
    (mark5 a i + mark5 b i + t * mark5 d i) *
    (mark5 a j + mark5 b j + t * mark5 d j) ≤
      mark5 a i * (t * mark5 d j) + t * mark5 d i * mark5 a j := by
  have irr (u : Fin 5) : ¬ near5 u u := by fin_cases u <;> unfold near5 <;> decide
  have sym (u v : Fin 5) (e : near5 u v) : near5 v u := Or.symm e
  unfold shape at hs
  unfold mark5
  split_ifs <;> first | norm_num; done | grind

variable {V : Type*} [Fintype V]
theorem pentagon (G : SimpleGraph V) (c : V → Fin 5)
    (edges : ∀ i j, G.Adj i j → near5 (c i) (c j)) :
    ∃ S : Set V, 2*S.ncard+1 ≥ Fintype.card V ∧
      50 * (G.induce S).edgeSet.ncard ≤ Fintype.card V ^ 2 := by
  let m := fun k => ∑ i, mark5 k (c i)
  have total : ∑ k, m k = (Fintype.card V : ℝ) := by
    unfold m
    rw [sum_comm]
    simp [mark5]
  obtain ⟨a,b,d,hs,hab,h1,h2⟩ := choose5 m
  rw [total] at h1 h2
  obtain ⟨t,ht,hu,hm,he⟩ := fill5 _ _ _ _ hab h1 h2
  let x := fun i => mark5 a (c i) + mark5 b (c i) + t * mark5 d (c i)
  apply rounding G x
  · intro i
    unfold shape at hs
    unfold x mark5
    split_ifs <;> grind
  · simpa only [x,sum_add_distrib,← mul_sum,m] using hm
  · have e : energy G x ≤ ∑ i, ∑ j,
        (mark5 a (c i) * (t * mark5 d (c j)) + t * mark5 d (c i) * mark5 a (c j)) := by
      apply sum_le_sum
      intro i _
      apply sum_le_sum
      intro j _
      split
      · exact point5 a b d hs t _ _ (edges i j (by assumption))
      · unfold mark5
        split_ifs <;> positivity
    simp only [sum_add_distrib,← mul_sum,← sum_mul] at e
    unfold m at he
    linarith
end
end SparseHalf
