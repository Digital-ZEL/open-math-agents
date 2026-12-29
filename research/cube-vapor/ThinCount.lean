import Ratios

namespace NumberCube.FlatCovers

/-- Quantitative covering recurrence. The weight at each step is the square
of the next weight. N counts the intervals cumulatively over depths. -/
theorem thinCount (D q total : ℕ) (N w : ℕ → ℕ)
    (init : N 0 * w 0 ≤ q) (finish : w D = 1090^D)
    (step : ∀ i, i < D →
      N (i+1) * w (i+1) ≤ 134 * (N i * w i) + 12 * 7^(i+1) * q)
    (split : total * 5^D ≤ 19 * N D * 5^D + 3*q) :
    total * 5^D ≤ 22*q := by
  have bound : ∀ i, i ≤ D → N i * w i ≤ 218^i*q := by
    intro i hi
    induction i with
    | zero => simpa using init
    | succ i ih =>
      have old := ih (by omega)
      have s := step i (by omega)
      have p : 7^i*q ≤ 218^i*q := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) i)
      rw [pow_succ] at s ⊢
      linarith
  have last := bound D le_rfl
  rw [finish,show (1090:ℕ) = 5*218 by decide,mul_pow,← Nat.mul_assoc,Nat.mul_comm (218^D) q] at last
  have small := Nat.le_of_mul_le_mul_right last (by positivity)
  linarith

end NumberCube.FlatCovers
