import SharpEven
import Order3
import Order5
import Order7
import Order9
import Order11
import Further
import Middle
import Order21
import Mathlib.Tactic.IntervalCases

namespace NumberCube

/-- For every order from 2 to 22, and every even order above 22,
a nonnegative cube with consecutive sums attains the support lower
bound against all integer cubes with distinct sums. -/
theorem sharp_range (n : ℕ) (lo : 2 ≤ n) (hi : n ≤ 22 ∨ n % 2 = 0) :
    (∃ C : Box n, Exact C ∧ support C = (if n = 3 then 14 else (6*n^2+1)/4)) ∧
    (∀ C : Free.Array3 ℤ n, Free.Distinct C →
      (if n = 3 then 14 else (6*n^2+1)/4) ≤ Free.support C) := by
  refine ⟨?_, Free.min_support n⟩
  by_cases he : n % 2 = 0
  · obtain ⟨m,rfl⟩ : ∃ m, n = m*2 := ⟨n/2,by omega⟩
    rw [if_neg (by omega), show 6*(m*2)^2 = 24*m^2 by ring]
    rw [show (24*m^2+1)/4 = 6*m^2 by omega]
    exact (Affine.optimum m (by omega)).1
  have hu : n ≤ 22 := hi.resolve_right he
  interval_cases n <;> try omega
  · exact Optimal3.minimum.1
  · exact Optimal5.minimum.1
  · exact Optimal7.minimum.1
  · exact Optimal9.minimum.1
  · exact Optimal11.minimum.1
  · exact Optimal13.minimum.1
  · exact Optimal15.minimum.1
  · exact Optimal17.minimum.1
  · exact Optimal19.minimum.1
  · exact Optimal21.minimum.1
end NumberCube
