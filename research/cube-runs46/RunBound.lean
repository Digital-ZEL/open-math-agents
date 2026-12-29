import Period

namespace NumberCube.FlatCovers

/-- Least common multiple of the odd integers up to 2D+1. -/
def oddLcm : ℕ → ℕ
  | 0 => 1
  | n+1 => Nat.lcm (oddLcm n) (2*(n+1)+1)

lemma dividesOddLcm (D d : ℕ) (h : d ≤ D) : 2*d+1 ∣ oddLcm D := by
  induction D with
  | zero =>
    rw [show d=0 by omega,oddLcm]
  | succ n ih =>
    rw [oddLcm]
    by_cases last : d=n+1
    · subst d; exact Nat.dvd_lcm_right _ _
    exact Nat.dvd_trans (ih (by omega)) (Nat.dvd_lcm_left _ _)

/-- Every missing odd factor with no admissible nontrivial divisor is forced. -/
theorem runBounds {S : ℕ → ℤ → Prop} {B : ℕ → Prop}
    (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (stable : ∀ r b : ℕ, 2*b+22 ≤ r → (S r (3*(r:ℤ)-b) ↔ B b))
    (zero : B 0) (q D : ℕ) (size : 22*(2*D+1) ≤ q) :
    (oddLcm D ∣ q → ∀ d : ℕ, d ≤ D → Tree S q (3*(q:ℤ)-d)) ∧
    ((∀ d : ℕ, d ≤ D → Tree S q (3*(q:ℤ)-d)) →
      ∀ d : ℕ, d ≤ D → (∀ b : ℕ, B b → 2*b+1 ∣ 2*d+1 → b=0) → 2*d+1 ∣ q) := by
  constructor
  · intro div d hd
    apply (defect cap stable q d (by omega)).mpr
    exact ⟨0,d,zero,by omega,Nat.dvd_trans (dividesOddLcm D d hd) div⟩
  · intro all d hd forced
    obtain ⟨b,h,m,e,dv⟩ := (defect cap stable q d (by omega)).mp (all d hd)
    have z := forced b m ⟨2*h+1,e⟩
    subst b
    rw [e]; simpa using dv

end NumberCube.FlatCovers

namespace NumberCube.Half

/-- A long consecutive run of optimal starts at every multiple of the odd lcm. -/
theorem oddRun (k D : ℕ) (hk : 6 ≤ k) (div : FlatCovers.oddLcm D ∣ k)
    (a : ℤ) (l : 3*(k:ℤ)^2-D ≤ endStart (k*2) a)
    (u : endStart (k*2) a ≤ 3*(k:ℤ)^2) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  let d := (3*(k:ℤ)^2-endStart (k*2) a).toNat
  have e : endStart (k*2) a = 3*(k:ℤ)^2-d := by unfold d; omega
  have dv := Nat.dvd_trans (FlatCovers.dividesOddLcm D d (by unfold d; omega)) div
  obtain ⟨x,hx⟩ := dv
  have pos : 0 < x := by
    by_contra bad
    rw [show x=0 by omega,Nat.mul_zero] at hx
    omega
  have size : k*k = k*x*(2*d+1) := by rw [Nat.mul_assoc,Nat.mul_comm x,← hx]
  apply scaled_minimum15 k (k*x) d a (3*((↑(k*x:ℕ)):ℤ))
    (hk.trans (Nat.le_mul_of_pos_right k pos)) size (by omega) (by omega)
  rw [e,pow_two,← Nat.cast_mul,size]
  push_cast
  ring

end NumberCube.Half
