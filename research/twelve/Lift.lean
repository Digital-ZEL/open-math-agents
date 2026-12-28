import DenseNine

namespace NumberCube.Lift
open Finset
set_option maxHeartbeats 3000000

/-- Three centered permutations whose pointwise sum is zero. -/
def A (h i : ℤ) := i - h
def B (h i : ℤ) := if i ≤ h then i else i - 2*h - 1
def C (h i : ℤ) := -A h i - B h i

def Perm (h : ℤ) (f : ℤ → ℤ) : Prop :=
  Set.BijOn f (Set.Icc 0 (2*h)) (Set.Icc (-h) h)

lemma bij (h : ℤ) (f : ℤ → ℤ)
    (b : ∀ i, 0 ≤ i → i ≤ 2*h → -h ≤ f i ∧ f i ≤ h)
    (inj : ∀ i j, 0 ≤ i → i ≤ 2*h → 0 ≤ j → j ≤ 2*h → f i = f j → i = j) : Perm h f := by
  have e : (Icc 0 (2*h)).image f = Icc (-h) h := by
    apply eq_of_subset_of_card_le
    · intro x hx
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
      exact mem_Icc.mpr (b i (mem_Icc.mp hi).1 (mem_Icc.mp hi).2)
    · rw [card_image_of_injOn (by intro i hi j hj; exact inj i j (mem_Icc.mp hi).1 (mem_Icc.mp hi).2 (mem_Icc.mp hj).1 (mem_Icc.mp hj).2),Int.card_Icc,Int.card_Icc]
      omega
  refine ⟨fun i hi => b i hi.1 hi.2,fun i hi j hj => inj i j hi.1 hi.2 hj.1 hj.2,?_⟩
  intro x hx
  have hy : x ∈ Icc (-h) h := mem_Icc.mpr hx
  rw [← e] at hy
  obtain ⟨i,h,hi⟩ := mem_image.mp hy
  exact ⟨i,mem_Icc.mp h,hi⟩

theorem centered (h : ℤ) :
    Perm h (A h) ∧ Perm h (B h) ∧ Perm h (C h) ∧
    (∀ i, A h i + B h i + C h i = 0) := by
  refine ⟨bij h _ ?_ ?_,bij h _ ?_ ?_,bij h _ ?_ ?_,?_⟩ <;>
    intros <;> simp only [C,A,B] at * <;> (try split_ifs at *) <;> omega

/-- The lower bound survives scaling whenever the new rounding slack is below 27. -/
theorem scaled (n m s : ℕ) (a q h : ℤ)
    (relation : 5*(3*(n:ℤ)^2) = 9*(s:ℤ) + q)
    (hwidth : (m:ℤ)^2 = 2*h + 1)
    (hq : 0 ≤ q) (hu : q+9 ≤ 3*(n:ℤ)^2)
    (ha : 1 ≤ a)
    (slack : (m:ℤ)^2 * (6*(n:ℤ)^2 + 1 - (2*a + 3*q)) < 27)
    {u : ℕ} (hs : u ∈ fixedSupport (n*m) ((m:ℤ)^2*a-h)) :
    s*m^2 ≤ u := by
  have pos : 1 ≤ (m:ℤ)^2 := by have := sq_nonneg (m:ℤ); omega
  have e := mul_le_mul_of_nonneg_left hu (sq_nonneg (m:ℤ))
  have f := mul_nonneg (sq_nonneg (m:ℤ)) hq
  have eq : ((↑(n*m : ℕ) : ℤ))^2 = (n:ℤ)^2 * (m:ℤ)^2 := by push_cast; ring
  have p : 0 < (m:ℤ)^2*a-h := by
    nlinarith only [hwidth,pos,mul_le_mul_of_nonneg_left ha (sq_nonneg (m:ℤ))]
  have p' : (m:ℤ)^2*a-h ≤ endStart (n*m) ((m:ℤ)^2*a-h) := le_max_left _ _
  have low := deficit_lower (q := (m:ℤ)^2*q+9) hs (by omega) (by omega)
    (by rw [eq]; linarith only [e,pos]) (by rw [eq]; linarith only [slack,hwidth,p'])
  rw [eq] at low
  have r := congrArg (fun z : ℤ => z*(m:ℤ)^2) relation
  have : (s:ℤ)*(m:ℤ)^2 ≤ (u:ℤ) := by
    have : (s:ℤ)*(m:ℤ)^2 < (u:ℤ) + 1 := by linarith only [low,r]
    omega
  exact_mod_cast this

end NumberCube.Lift
