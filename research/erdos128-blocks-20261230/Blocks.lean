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
set_option maxHeartbeats 2400000
variable {V L : Type*} [Fintype V] [Fintype L] [DecidableEq L]

def partSize (c : V → L) (a : L) : ℝ :=
  ((univ.filter fun i => c i = a).card : ℝ)

def links (G : SimpleGraph V) (c : V → L) (a b : L) : ℝ :=
  ∑ i with c i = a, ∑ j with c j = b, if G.Adj i j then (1 : ℝ) else 0

lemma massParts (c : V → L) (w : L → ℝ) :
    ∑ i, w (c i) = ∑ a, partSize c a * w a := by
  rw [← sum_fiberwise_of_maps_to (g:=c) (t:=univ) (fun i _ => mem_univ _) (fun i => w (c i))]
  apply sum_congr rfl
  intro a _
  calc
    _ = ∑ _i ∈ univ.filter (fun i => c i = a), w a :=
      sum_congr rfl (fun i hi => congrArg w (mem_filter.mp hi).2)
    _ = _ := by simp [partSize]

lemma energyParts (G : SimpleGraph V) (c : V → L) (w : L → ℝ) :
    energy G (fun i => w (c i)) = ∑ a, ∑ b, links G c a b * (w a * w b) := by
  unfold energy
  have fib (f : V → ℝ) : ∑ i, f i = ∑ a, ∑ i with c i = a, f i :=
    (sum_fiberwise_of_maps_to (g:=c) (t:=univ) (fun i _ => mem_univ _) f).symm
  rw [fib]
  apply sum_congr rfl
  intro a _
  conv_lhs => arg 2; ext i; rw [fib]
  rw [sum_comm]
  apply sum_congr rfl
  intro b _
  unfold links
  rw [sum_mul]
  apply sum_congr rfl
  intro i hi
  rw [sum_mul]
  apply sum_congr rfl
  intro j hj
  simp only [(mem_filter.mp hi).2,(mem_filter.mp hj).2]
  split <;> simp

theorem blocks (G : SimpleGraph V) (c : V → L) (w : L → ℝ)
    (box : ∀ a, 0 ≤ w a ∧ w a ≤ 1)
    (mass : (Fintype.card V : ℝ) ≤ 2 * ∑ a, partSize c a * w a)
    (budget : 25 * (∑ a, ∑ b, links G c a b * (w a * w b)) ≤ (Fintype.card V : ℝ)^2) :
    ∃ S : Set V, 2*S.ncard+1 ≥ Fintype.card V ∧
      50 * (G.induce S).edgeSet.ncard ≤ Fintype.card V ^ 2 := by
  apply rounding G (fun i => w (c i)) (fun i => box _)
  · rwa [massParts]
  · rwa [energyParts]

def pattern13 (i : Fin 13) : ℕ := ![0,0,2,0,0,2,1,0,2,2,0,2,2] i
def allowed13 (i j : Fin 13) : Bool :=
  decide (i+1=j ∨ i+5=j ∨ j+1=i ∨ j+5=i)

lemma numbers13 : (∑ i, pattern13 i) = 13 ∧
    (∀ i, pattern13 i ≤ 2) ∧
    (∑ i, ∑ j, if allowed13 i j then pattern13 i * pattern13 j else 0) = 24 := by
  decide +kernel

theorem cyclic13 (G : SimpleGraph V) (c : V → Fin 13)
    (cap : ∀ a b, 150 * links G c a b ≤
      if allowed13 a b then (Fintype.card V : ℝ)^2 else 0) :
    ∃ S : Set V, 2*S.ncard+1 ≥ Fintype.card V ∧
      50 * (G.induce S).edgeSet.ncard ≤ Fintype.card V ^ 2 := by
  let p := fun i => (pattern13 i : ℝ)
  let n := (Fintype.card V : ℝ)
  have total : ∑ i, p i = 13 := by unfold p; exact_mod_cast numbers13.1
  have shift (i : Fin 13) : ∑ r, p (r+i) = 13 :=
    (Equiv.sum_comp (Equiv.addRight i) p).trans total
  have avg : ∑ _ : Fin 13, n ≤ ∑ r : Fin 13, ∑ i, p (r+c i) := by
    rw [sum_comm (f:=fun r i => p (r+c i))]
    simp [shift,n,mul_comm]
  obtain ⟨r,_,hr⟩ := exists_le_of_sum_le univ_nonempty avg
  let w := fun i => p (r+i) / 2
  apply blocks G c w
  · intro a
    have h : p (r+a) ≤ 2 := by unfold p; exact_mod_cast numbers13.2.1 (r+a)
    unfold w
    exact ⟨by unfold p; positivity, by linarith⟩
  · rw [← massParts, mul_sum]
    simpa only [w, mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)] using hr
  · let f := fun i j => if allowed13 i j then p i * p j else 0
    have summ : ∑ i, ∑ j, f i j = 24 := by
      unfold f p
      exact_mod_cast numbers13.2.2
    have rot : ∑ i, ∑ j, f (r+i) (r+j) = 24 := by
      have slide (g : Fin 13 → ℝ) : ∑ i, g (r+i) = ∑ i, g i :=
        Equiv.sum_comp (Equiv.addLeft r) g
      simp_rw [slide (f _)]
      exact (slide (fun i => ∑ j, f i j)).trans summ
    have lim : ∑ i, ∑ j, links G c i j * (w i * w j) ≤
        ∑ i, ∑ j, n^2 / 600 * f (r+i) (r+j) := by
      apply sum_le_sum
      intro i _
      apply sum_le_sum
      intro j _
      have inv : allowed13 (r+i) (r+j) = allowed13 i j := by
        simp [allowed13,add_assoc]
      have h := mul_le_mul_of_nonneg_right (cap i j)
        (show 0 ≤ p (r+i) * p (r+j) by unfold p; positivity)
      unfold f w
      rw [inv]
      unfold n
      split_ifs at * <;> linarith
    simp only [← mul_sum,rot] at lim
    unfold n at lim
    linarith
end
end SparseHalf
