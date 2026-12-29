import EvenMiddle
import Eventual

namespace NumberCube.Half.Growth

/-- The threshold may depend on the integer start. -/
theorem fixedInteger (a : ℤ) :
    ∃ K : ℕ, ∀ k : ℕ, K ≤ k → IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases h : 0 < a
  · exact positiveStart a h
  refine ⟨(-a).toNat+2,?_⟩
  intro k hk
  apply evenMiddle k a (by omega)
  unfold endStart
  have b : (k:ℤ) ≤ ((k*2:ℕ):ℤ)^2 := by
    push_cast
    have one : (1:ℤ) ≤ (k:ℤ)*2 := by omega
    nlinarith
  omega

end NumberCube.Half.Growth
