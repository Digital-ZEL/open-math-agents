import UniformStarts

namespace NumberCube.OddUpper

/-- Representatives of w and w-d modulo 2r, on the retained domain. -/
def second (r d : ℕ) := if d < r then 2*d else 2*d+1-2*r
def third (r d : ℕ) := if d < r then d else d+1

def keep (r d : ℕ) : Prop :=
  0 < d ∧ d < 2*r-1 ∧ d ≠ r ∧ d ≠ (if r%2 = 0 then r/2 else (3*r-1)/2)

/-- After excluding at most four differences, the other two projections
    both avoid the two internal differences, and neither has collisions. -/
theorem coarseDifferences (r d u : ℕ) (hr : 3 ≤ r) (hd : keep r d) (hu : keep r u) :
    (0 < second r d ∧ second r d < 2*r ∧ second r d ≠ r) ∧
    (0 < third r d ∧ third r d < 2*r ∧ third r d ≠ r) ∧
    (d + third r d = second r d ∨ d + third r d = second r d + 2*r) ∧
    (second r d = second r u ∨ third r d = third r u → d = u) := by
  unfold keep at hd hu
  unfold second third
  split_ifs at * <;> omega

end NumberCube.OddUpper
