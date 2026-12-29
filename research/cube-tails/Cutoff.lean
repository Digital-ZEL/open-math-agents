import Growth65

namespace NumberCube.Half.Growth

/-- A finite interval of covers certifies the whole tail. -/
theorem tailCovers (A m : ℕ) (t : ℤ) (hA : 4 ≤ A)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m)
    (base : ∀ q : ℕ, A ≤ q → q < 5*A+m → Covers q t) :
    ∀ q : ℕ, A ≤ q → Covers q t := by
  intro q
  induction q using Nat.strong_induction_on with
  | h q ih =>
    intro hq
    by_cases small : q < 5*A+m
    · exact base q hq small
    let p := (q-m)/5
    have hp : A ≤ p := by unfold p; omega
    have lt : p < q := by unfold p; omega
    have c := five (ih p lt hp) (by omega) l u ((q-m)%5) (by omega)
    rwa [show 5*p+m+(q-m)%5 = q by unfold p; omega] at c

/-- Use a certified tail on any square or any odd multiple of a tail length. -/
theorem cutoff (A m : ℕ) (t : ℤ) (hA : 4 ≤ A)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m)
    (base : ∀ q : ℕ, A ≤ q → q < 5*A+m → Covers q t)
    (k q h : ℕ) (a : ℤ) (hq : A ≤ q)
    (size : k*k = q*(2*h+1)) (start : endStart (k*2) a = (2*(h:ℤ)+1)*t-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded,start]
  apply assemble
  rw [size]
  exact multiply q h t (tailCovers A m t hA l u base q hq)

end NumberCube.Half.Growth
