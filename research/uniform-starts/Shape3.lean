import Distinct
import Shape3Check

namespace NumberCube
namespace Three
open Finset

lemma unique_partner (b c : Mask) (hsize : cells b + cells c = 10)
    (hfull : ∀ i j, b i j = true ∨ c i j = true) :
    ∃ r s, b r s = true ∧ c = partner b r s := by
  let U := univ.filter (fun p : Fin 3 × Fin 3 => b p.1 p.2 = true ∧ c p.1 p.2 = true)
  have eq : cells b + cells c = (∑ _i : Fin 3, ∑ _j : Fin 3, (1:ℕ)) + U.card := by
    simp only [cells,U,card_filter,Fintype.sum_prod_type,← sum_add_distrib]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    have h := hfull i j
    cases hb : b i j <;> cases hc : c i j <;> simp [hb,hc] at h ⊢
  have hu : U.card = 1 := by
    simp at eq
    omega
  obtain ⟨⟨r,s⟩,hr⟩ := card_eq_one.mp hu
  have iff (i j : Fin 3) : (b i j = true ∧ c i j = true) ↔ i = r ∧ j = s := by
    have h : (i,j) ∈ U ↔ (i,j) ∈ ({(r,s)} : Finset _) := by rw [hr]
    simpa [U] using h
  refine ⟨r,s,((iff r s).mpr ⟨rfl,rfl⟩).1,?_⟩
  funext i j
  have hp := iff i j
  have hf := hfull i j
  apply Bool.eq_iff_iff.mpr
  simp only [partner, Bool.or_eq_true, Bool.not_eq_true',
    Bool.and_eq_true, beq_iff_eq, ← hp]
  cases hb : b i j <;> cases hc : c i j <;> simp [hb,hc] at hf ⊢

/-- The cross has a singleton at each of its four occupied sites.
    Every site must therefore be covered by one of the other layers. -/
lemma cross_impossible (a b c : Mask) (ha : a ∈ table4) (hb : ok b) (hc : ok c)
    (hsize : cells b + cells c = 10)
    (hfull : ∀ i j, a i j = true ∨ b i j = true ∨ c i j = true)
    (h1 : needs a b c) (h2 : needs b a c) (h3 : needs c a b) : False := by
  have cover (i j : Fin 3) : b i j = true ∨ c i j = true := by
    rcases hfull i j with h|h
    · exact h1 i j (fourAlone a ha i j h)
    · exact h
  obtain ⟨r,s,hr,rfl⟩ := unique_partner b c hsize cover
  exact no_partner b hb r s hr hc a ha h2 h3

end Three

open Three Free Free.Three

/-- Geometric lower bound. This formulation allows cancellation on a
    nonempty line, even in an arbitrary additive commutative monoid. -/
theorem three_covered {A : Type*} [AddCommMonoid A] [DecidableEq A]
    (C : Array3 A 3) (hi : Distinct C)
    (hx : ∀ y z, ∃ x, C x y z ≠ 0)
    (hy : ∀ x z, ∃ y, C x y z ≠ 0)
    (hz : ∀ x y, ∃ z, C x y z ≠ 0) : 15 ≤ Free.support C := by
  have ho (x : Fin 3) : ok (plane C x) := by
    refine ⟨?_,?_,?_⟩
    · intro y
      obtain ⟨z,h⟩ := hz x y
      exact ⟨z,has.mpr h⟩
    · intro z
      obtain ⟨y,h⟩ := hy x z
      exact ⟨y,has.mpr h⟩
    · intro y z _
      by_contra! h
      have a : Free.line C (2,x,y) = C x y z :=
        only (C x y) z fun k hk => empty.mp (by simpa using h.1 k hk)
      have b : Free.line C (1,x,z) = C x y z :=
        only (fun i => C x i z) y fun k hk => empty.mp (by simpa using h.2 k hk)
      exact hi.ne (by simp) (a.trans b.symm)
  have bad (a b c : Fin 3) (ha : cells (plane C a) = 4)
      (hbc : cells (plane C b) + cells (plane C c) = 10)
      (hall : ∀ x : Fin 3, x = a ∨ x = b ∨ x = c) : False := by
    refine cross_impossible _ _ _ ((classify _ (ho a)).2.1 ha) (ho b) (ho c) hbc ?_
      (companions C hi a b c hall)
      (companions C hi b a c (fun x => by specialize hall x; tauto))
      (companions C hi c a b (fun x => by specialize hall x; tauto))
    intro y z
    obtain ⟨x,h⟩ := hx y z
    rcases hall x with rfl|rfl|rfl
    · exact Or.inl (has.mpr h)
    · exact Or.inr (Or.inl (has.mpr h))
    · exact Or.inr (Or.inr (has.mpr h))
  by_contra! h
  have eq : Free.support C = 14 := by have := three_lower C hi; omega
  rw [total] at eq
  have h0 := (classify _ (ho 0)).1
  have h1 := (classify _ (ho 1)).1
  have h2 := (classify _ (ho 2)).1
  by_cases a : cells (plane C 0) = 4
  · exact bad 0 1 2 a (by omega) (by decide)
  by_cases b : cells (plane C 1) = 4
  · exact bad 1 0 2 b (by omega) (by decide)
  exact bad 2 0 1 (by omega) (by omega) (by decide)

theorem three_nonzero (C : Free.Array3 ℤ 3) (hi : Free.Distinct C)
    (hz : ∀ l, Free.line C l ≠ 0) : 15 ≤ Free.support C :=
  three_covered C hi
    (fun y z => either (fun x => C x y z) (hz (0,y,z)))
    (fun x z => either (fun y => C x y z) (hz (1,x,z)))
    (fun x y => either (C x y) (hz (2,x,y)))

end NumberCube
