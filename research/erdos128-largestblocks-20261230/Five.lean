import Mathlib
namespace SparseHalf
theorem fiveBudget (s h t x : ℝ) :
    ((h ≤ 1) → (0 ≤ t) → (h ≤ 84/100 + t) → (s ≤ 21/100*h - t/20) →
     30401/10000*s + 13/4 - 4846/10000*h + 1/4000 < 169/50) ∧
    ((21/100 ≤ x) → (x ≤ 1/2) → (s ≤ x^2 + 45/1000*(1-x)) →
     30401/10000*s + (13 - 298/100*x)^2/52 + 1/4000 < 169/50) := by
  constructor
  · intro hu tn fifth mass
    linarith
  · intro lo hi mass
    nlinarith only [mass, lo, hi, mul_nonneg (sub_nonneg.mpr lo) (sub_nonneg.mpr hi)]
end SparseHalf
