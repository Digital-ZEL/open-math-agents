import Masks

namespace NumberCube.Three
open Finset
abbrev I := Fin 3

def plane (C : Box 3) (x : I) : Mask := fun y z => decide (C x y z ≠ 0)
lemma has {C : Box 3} {x y z : I} : plane C x y z = true ↔ C x y z ≠ 0 := by simp [plane]
lemma empty {C : Box 3} {x y z : I} : plane C x y z = false ↔ C x y z = 0 := by simp [plane]

lemma either (g : I → ℕ) (h : (∑ i, g i) ≠ 0) : ∃ i, g i ≠ 0 := by
  by_contra! e
  simp [e] at h

lemma only (g : I → ℕ) (i : I) (h : ∀ j, j ≠ i → g j = 0) : (∑ j, g j) = g i :=
  sum_eq_single_of_mem i (mem_univ _) fun j _ hj => h j hj

lemma regular (C : Box 3) (he : Exact C) (p q : I) (hzero : line C (0,p,q) = 0)
    (x : I) : ok (plane C x) := by
  refine ⟨?_,?_,?_⟩
  · intro y
    have h := (distinct he).ne (show (2,x,y) ≠ ((0,p,q) : Line 3) by simp)
    rw [hzero] at h
    obtain ⟨j,hj⟩ := either (C x y) h
    exact ⟨j,has.mpr hj⟩
  · intro z
    have h := (distinct he).ne (show (1,x,z) ≠ ((0,p,q) : Line 3) by simp)
    rw [hzero] at h
    obtain ⟨i,hi⟩ := either (fun i => C x i z) h
    exact ⟨i,has.mpr hi⟩
  · intro y z _
    by_contra! h
    have a : line C (2,x,y) = C x y z :=
      only (C x y) z fun k hk => empty.mp (by simpa using h.1 k hk)
    have b : line C (1,x,z) = C x y z :=
      only (fun i => C x i z) y fun k hk => empty.mp (by simpa using h.2 k hk)
    exact (distinct he).ne (by simp) (a.trans b.symm)

lemma companions (C : Box 3) (he : Exact C) (a b c : I)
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
    exact (distinct he).ne (by simp) (hx.trans hz.symm)
  · have hy : line C (1,a,z) = C a y z := only (fun i => C a i z) y (fun j hj => empty.mp (h2 j hj))
    exact (distinct he).ne (by simp) (hx.trans hy.symm)

lemma compatible (C : Box 3) (he : Exact C) (p q : I) (hzero : line C (0,p,q) = 0)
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
    simpa using distinct he (h0.trans hzero.symm)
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

lemma total (C : Box 3) :
    support C = cells (plane C 0) + cells (plane C 1) + cells (plane C 2) := by
  have ht (x y z : I) : live (C x y z) = (plane C x y z).toNat := by
    by_cases h : C x y z = 0 <;> simp [h, live,plane]
  simp only [support,cells,Fin.sum_univ_three,ht]

lemma lowerX (C : Box 3) (he : Exact C) (p q : I) (hzero : line C (0,p,q) = 0) :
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

def rotate (C : Box 3) : Box 3 := fun x y z => C z x y

lemma rotExact (C : Box 3) (h : Exact C) : Exact (rotate C) := by
  apply of_cover
  obtain ⟨e,he⟩ := h
  intro k
  specialize he k
  obtain ⟨a,b,c,hk⟩ : ∃ a b c, e k = (a,b,c) := ⟨(e k).1,(e k).2.1,(e k).2.2,rfl⟩
  rw [hk] at he
  fin_cases a
  · exact ⟨(2,b,c),he⟩
  · exact ⟨(0,c,b),he⟩
  · exact ⟨(1,c,b),he⟩

lemma rotSupport (C : Box 3) : support (rotate C) = support C := by
  simp only [support,rotate]
  conv_rhs =>
    rw [sum_comm]
    enter [2,x]
    rw [sum_comm]

theorem three_lower (C : Box 3) (he : Exact C) : 14 ≤ support C := by
  have hz : ∃ l, line C l = 0 := by
    obtain ⟨e,h⟩ := he
    exact ⟨e ⟨0,by decide⟩,h ⟨0,by decide⟩⟩
  obtain ⟨⟨a,b,c⟩,h⟩ := hz
  fin_cases a
  · exact lowerX C he b c h
  · rw [← rotSupport C]
    exact lowerX _ (rotExact C he) c b h
  · rw [← rotSupport C,← rotSupport (rotate C)]
    exact lowerX _ (rotExact _ (rotExact C he)) b c h

end NumberCube.Three
