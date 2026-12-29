import UniformStarts

namespace NumberCube.OddUpper

/-- Form any required loss except one by using boxes losing two or three
    units each. The exceptional one-unit loss is taken in a separate tile. -/
theorem boxAllocation (M j Q : ℕ) (hM : 6 ≤ M) (hj : j ≤ 7*M+23)
    (hQ : M*(M+1) ≤ Q) (one : j ≠ 1) :
    ∃ x y : ℕ, 2*x + 3*y = j ∧ x + y ≤ Q ∧ x ≤ 2 := by
  have h : 7*M+23 ≤ 2*Q := by nlinarith
  refine ⟨(3-j%3)%3, (j-2*((3-j%3)%3))/3, ?_⟩
  omega

end NumberCube.OddUpper
