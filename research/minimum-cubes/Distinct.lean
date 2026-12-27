import Masks

/- The counting and three-layer arguments work for arbitrary distinct sums.
Entries can lie in any additive commutative monoid with decidable equality.
Cancellations are allowed. No interval assumption is used. -/
namespace NumberCube.Free
open Finset
variable {n : ℕ} {A : Type*} [AddCommMonoid A] [DecidableEq A]

abbrev Array3 (A : Type*) (n : ℕ) := Fin n → Fin n → Fin n → A
def line (C : Array3 A n) (l : Line n) : A :=
  if l.1 = 0 then ∑ x, C x l.2.1 l.2.2
  else if l.1 = 1 then ∑ y, C l.2.1 y l.2.2
  else ∑ z, C l.2.1 l.2.2 z

abbrev Distinct (C : Array3 A n) := Function.Injective (line C)

def live (v : A) : ℕ := if v = 0 then 0 else 1
def support (C : Array3 A n) : ℕ := ∑ x, ∑ y, ∑ z, live (C x y z)

def pay (s v : A) : ℕ := if v = 0 then 0 else if v = s then 2 else 1

lemma funded (a : Fin n → A) :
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
  split_ifs <;> first | omega | grind

lemma budget {C : Array3 A n} (he : Distinct C) (x y z : Fin n) :
    pay (line C (0,y,z)) (C x y z) +
    pay (line C (1,x,z)) (C x y z) +
    pay (line C (2,x,y)) (C x y z) ≤ 4*live (C x y z) := by
  have a : line C (0,y,z) ≠ line C (1,x,z) := (he).ne (by simp)
  have b : line C (0,y,z) ≠ line C (2,x,y) := (he).ne (by simp)
  have c : line C (1,x,z) ≠ line C (2,x,y) := (he).ne (by simp)
  unfold pay live
  split_ifs <;> first | omega | grind

lemma number (n : ℕ) : (∑ _ : Line n, (2:ℕ)) = 6*n^2 := by
  simp only [Line, sum_const, card_univ, Fintype.card_prod, Fintype.card_fin, smul_eq_mul]
  ring

lemma nozero {C : Array3 A n} (hz : ¬ ∃ l, line C l = 0) :
    (∑ l : Line n, 2*live (line C l)) = 6*n^2 := by
  push Not at hz
  rw [← number]
  exact sum_congr rfl (fun l _ => by simp [live,hz l])

lemma income {C : Array3 A n} (he : Distinct C) :
    6*n^2 ≤ (∑ l : Line n, 2*live (line C l)) + 2 := by
  by_cases hz : ∃ l, line C l = 0
  · obtain ⟨z,hz⟩ := hz
    have h (l : Line n) : 2*live (line C l) + (if l=z then 2 else 0) = 2 := by
      by_cases e : l=z
      · simp [e,hz,live]
      have hne : line C l ≠ 0 := fun eq => e (he (eq.trans hz.symm))
      simp [e,hne,live]
    have hh := sum_congr (s₁ := univ) rfl (fun l _ => h l)
    rw [sum_add_distrib, number] at hh
    simpa using hh.ge
  · rw [nozero hz]
    omega

lemma accounting (C : Array3 A n) :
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

lemma charged (C : Array3 A n) (he : Distinct C) :
    (∑ l : Line n, 2*live (line C l)) ≤ 4*support C := by
  apply le_trans (accounting C)
  simp only [support,mul_sum]
  exact sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ => budget he x y z

theorem lower (n : ℕ) (C : Array3 A n) (he : Distinct C) :
    6*n^2 ≤ 4*support C + 2 :=
  le_trans (income he) (Nat.add_le_add_right (charged C he) _)

namespace Three
open NumberCube.Three
abbrev I := Fin 3

def plane (C : Array3 A 3) (x : I) : Mask := fun y z => decide (C x y z ≠ 0)
lemma has {C : Array3 A 3} {x y z : I} : plane C x y z = true ↔ C x y z ≠ 0 := by simp [plane]
lemma empty {C : Array3 A 3} {x y z : I} : plane C x y z = false ↔ C x y z = 0 := by simp [plane]

lemma either (g : I → A) (h : (∑ i, g i) ≠ 0) : ∃ i, g i ≠ 0 := by
  by_contra! e
  simp [e] at h

omit [DecidableEq A] in
lemma only (g : I → A) (i : I) (h : ∀ j, j ≠ i → g j = 0) : (∑ j, g j) = g i :=
  sum_eq_single_of_mem i (mem_univ _) fun j _ hj => h j hj

lemma regular (C : Array3 A 3) (he : Distinct C) (p q : I) (hzero : line C (0,p,q) = 0)
    (x : I) : ok (plane C x) := by
  refine ⟨?_,?_,?_⟩
  · intro y
    have h := (he).ne (show (2,x,y) ≠ ((0,p,q) : Line 3) by simp)
    rw [hzero] at h
    obtain ⟨j,hj⟩ := either (C x y) h
    exact ⟨j,has.mpr hj⟩
  · intro z
    have h := (he).ne (show (1,x,z) ≠ ((0,p,q) : Line 3) by simp)
    rw [hzero] at h
    obtain ⟨i,hi⟩ := either (fun i => C x i z) h
    exact ⟨i,has.mpr hi⟩
  · intro y z _
    by_contra! h
    have a : line C (2,x,y) = C x y z :=
      only (C x y) z fun k hk => empty.mp (by simpa using h.1 k hk)
    have b : line C (1,x,z) = C x y z :=
      only (fun i => C x i z) y fun k hk => empty.mp (by simpa using h.2 k hk)
    exact (he).ne (by simp) (a.trans b.symm)

lemma companions (C : Array3 A 3) (he : Distinct C) (a b c : I)
    (all : ∀ x : I, x = a ∨ x = b ∨ x = c) : needs (plane C a) (plane C b) (plane C c) := by
  intro y z h
  by_contra! e
  have hx : line C (0,y,z) = C a y z := by
    apply only (fun x => C x y z) a
    intro i hi
    rcases all i with h|rfl|rfl
    · contradiction
    · exact empty.mp (by simpa using e.1)
    · exact empty.mp (by simpa using e.2)
  rcases h.2 with h1|h2
  · have hz : line C (2,a,y) = C a y z := only (C a y) z (fun j hj => empty.mp (h1 j hj))
    exact (he).ne (by simp) (hx.trans hz.symm)
  · have hy : line C (1,a,z) = C a y z := only (fun i => C a i z) y (fun j hj => empty.mp (h2 j hj))
    exact (he).ne (by simp) (hx.trans hy.symm)

lemma compatible (C : Array3 A 3) (he : Distinct C) (p q : I) (hzero : line C (0,p,q) = 0)
    (a b c : I) (all : ∀ x : I, x = a ∨ x = b ∨ x = c) :
    fits (plane C a) (plane C b) (plane C c) := by
  refine ⟨companions C he a b c all, companions C he b a c (fun i => by specialize all i; tauto),
    companions C he c a b (fun i => by specialize all i; tauto), ?_⟩
  let u : Mask := fun i j => plane C a i j || plane C b i j || plane C c i j
  have h (i j : I) (hf : u i j = false) : i = p ∧ j = q := by
    simp only [u,Bool.or_eq_false_iff,empty] at hf
    have h0 : line C (0,i,j) = 0 := by
      change ∑ x, C x i j = 0
      apply sum_eq_zero
      intro x _
      rcases all x with rfl|rfl|rfl
      · exact hf.1.1
      · exact hf.1.2
      · exact hf.2
    simpa using he (h0.trans hzero.symm)
  have hcount : (∑ _i : I, ∑ _j : I, (1:ℕ)) ≤ cells u +
      (∑ i : I, ∑ j : I, if i = p then (if j = q then 1 else 0) else 0) := by
    simp only [cells, ← sum_add_distrib]
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    cases huv : u i j with
    | true => simp
    | false =>
      obtain ⟨hi,hj⟩ := h i j huv
      simp [hi,hj]
  change 8 ≤ cells u
  simp [I,sum_ite_irrel] at hcount
  omega

lemma total (C : Array3 A 3) :
    support C = cells (plane C 0) + cells (plane C 1) + cells (plane C 2) := by
  have ht (x y z : I) : live (C x y z) = (plane C x y z).toNat := by
    by_cases h : C x y z = 0 <;> simp [h, live,plane]
  simp only [support,cells,Fin.sum_univ_three,ht]

lemma lowerX (C : Array3 A 3) (he : Distinct C) (p q : I) (hzero : line C (0,p,q) = 0) :
    14 ≤ support C := by
  have low := lower _ C he
  by_contra! h
  have eq : support C = 13 := by omega
  rw [total] at eq
  have h0 := classify _ (regular C he p q hzero 0)
  have h1 := classify _ (regular C he p q hzero 1)
  have h2 := classify _ (regular C he p q hzero 2)
  have bad (a b c : I) (ha : cells (plane C a) = 4) (hb : cells (plane C b) = 4)
      (hc : cells (plane C c) = 5) (all : ∀ x : I, x = a ∨ x = b ∨ x = c) : False :=
    ruleOut ((classify _ (regular C he p q hzero a)).2.1 ha)
      ((classify _ (regular C he p q hzero b)).2.1 hb) ha hc
      ((classify _ (regular C he p q hzero c)).2.2 hc) (compatible C he p q hzero a b c all)
  by_cases a : cells (plane C 0) = 5
  · exact bad 1 2 0 (by omega) (by omega) a (by decide)
  by_cases b : cells (plane C 1) = 5
  · exact bad 0 2 1 (by omega) (by omega) b (by decide)
  exact bad 0 1 2 (by omega) (by omega) (by omega) (by decide)

def rotate (C : Array3 A 3) : Array3 A 3 := fun x y z => C z x y

omit [DecidableEq A] in
lemma rotExact (C : Array3 A 3) (h : Distinct C) : Distinct (rotate C) := by
  rintro ⟨a,b,c⟩ ⟨d,e,f⟩ hEq
  fin_cases a <;> fin_cases d
  · have := h (show line C (1,c,b) = line C (1,f,e) from hEq)
    simp at this ⊢
    exact this.symm
  · have := h (show line C (1,c,b) = line C (2,f,e) from hEq)
    simp at this
  · have := h (show line C (1,c,b) = line C (0,e,f) from hEq)
    simp at this
  · have := h (show line C (2,c,b) = line C (1,f,e) from hEq)
    simp at this
  · have := h (show line C (2,c,b) = line C (2,f,e) from hEq)
    simp at this ⊢
    exact this.symm
  · have := h (show line C (2,c,b) = line C (0,e,f) from hEq)
    simp at this
  · have := h (show line C (0,b,c) = line C (1,f,e) from hEq)
    simp at this
  · have := h (show line C (0,b,c) = line C (2,f,e) from hEq)
    simp at this
  · simpa using h (show line C (0,b,c) = line C (0,e,f) from hEq)

lemma rotSupport (C : Array3 A 3) : support (rotate C) = support C := by
  simp only [support,rotate]
  conv_rhs =>
    rw [sum_comm]
    enter [2,x]
    rw [sum_comm]

theorem three_lower (C : Array3 A 3) (he : Distinct C) : 14 ≤ support C := by
  by_cases hz : ∃ l, line C l = 0
  case neg =>
    have bound := charged C he
    rw [nozero hz] at bound
    omega
  obtain ⟨⟨a,b,c⟩,h⟩ := hz
  fin_cases a
  · exact lowerX C he b c h
  · rw [← rotSupport C]
    exact lowerX _ (rotExact C he) c b h
  · rw [← rotSupport C,← rotSupport (rotate C)]
    exact lowerX _ (rotExact _ (rotExact C he)) b c h

end Three

/-- Any additive coefficient system with distinct line sums obeys this lower bound. -/
theorem min_support (n : ℕ) (C : Array3 A n) (he : Distinct C) :
    (if n=3 then 14 else (6*n^2+1)/4) ≤ support C := by
  by_cases h : n=3
  · subst n
    exact Three.three_lower C he
  · rw [if_neg h]
    have := lower n C he
    omega

end NumberCube.Free
