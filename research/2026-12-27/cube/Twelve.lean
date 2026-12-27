import Minima
import Order11
import Mathlib.Tactic.IntervalCases

namespace NumberCube

/-- Number of nonzero cells needed to realize consecutive sums from 0 to 3n²−1.
Order three is exceptional. The statement is restricted to orders 2 through 12. -/
theorem to_twelve (n : ℕ) (hl : 2 ≤ n) (hu : n ≤ 12) :
    OptimalSize n (if n = 3 then 14 else (6*n^2+1)/4) := by
  interval_cases n
  · exact Optimal2.minimum
  · exact Optimal3.minimum
  · exact Optimal4.minimum
  · exact Optimal5.minimum
  · exact Optimal6.minimum
  · exact Optimal7.minimum
  · exact Optimal8.minimum
  · exact Optimal9.minimum
  · exact Optimal10.minimum
  · exact Optimal11.minimum
  · exact Optimal12.minimum

end NumberCube
