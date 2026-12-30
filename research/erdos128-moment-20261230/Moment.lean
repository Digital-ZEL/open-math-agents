import Mathlib
namespace SparseHalf
theorem momentBudget (s e p : ℝ)
    (small : s ≤ 1/5) (mantel : 4*e ≤ 1)
    (moment : s - 2*p ≤ (1-4*e)/5 + (1/5-s)/5 + (1-4*e)/4) :
    3*s + 13*e - 39/8*p + 141/10000 < 169/50 := by
  linarith
end SparseHalf
