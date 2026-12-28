import FarStarts

namespace NumberCube

/-- The number of cells that the signed deficit inequality allows one to
    save from the uniform budget. The lower bound holds at every side from
    three onwards whenever zero is not a target. -/
def allowance (n : ℕ) (a : ℤ) : ℕ :=
  ((2*(3*(n:ℤ)^2-endStart n a) + (if n%3 = 0 then 1 else 10))/27).toNat

theorem staircase_lower {n s : ℕ} {a : ℤ} (hn : 3 ≤ n)
    (ha : 0 < endStart n a) (hs : s ∈ fixedSupport n a) :
    (5*n^2+2)/3 ≤ s + allowance n a := by
  have h9 : 9 ≤ n^2 := by simpa [pow_two] using Nat.mul_le_mul hn hn
  have hmod : n^2 % 3 = if n%3 = 0 then 0 else 1 := by
    rw [pow_two,Nat.mul_mod]
    rcases (show n%3 = 0 ∨ n%3 = 1 ∨ n%3 = 2 by omega) with h|h|h <;> simp [h]
  let q : ℤ := 9*(allowance n a : ℤ) + (if n%3 = 0 then 9 else 6)
  have hq : 1 ≤ q ∧ q ≤ 3*(n:ℤ)^2 ∧
      6*(n:ℤ)^2 + 1 < 2*endStart n a + 3*q := by
    unfold q allowance
    rw [← Nat.cast_pow]
    split <;> omega
  have h := deficit_lower hs ha hq.1 hq.2.1 hq.2.2
  rw [← Nat.cast_pow] at h
  unfold q at h
  split at hmod <;> split at h <;> omega

/-- Any witness that reaches this bound is minimal, including for signed
    competitors. Existence of the witness is an explicit premise. -/
theorem staircase_exact {n : ℕ} {a : ℤ} (hn : 3 ≤ n)
    (ha : 0 < endStart n a)
    (w : ∃ s ∈ fixedSupport n a, s + allowance n a ≤ (5*n^2+2)/3) :
    IsLeast (fixedSupport n a) ((5*n^2+2)/3 - allowance n a) := by
  obtain ⟨s,hs,h⟩ := w
  have lo := staircase_lower hn ha hs
  refine ⟨(show s = (5*n^2+2)/3 - allowance n a by omega) ▸ hs, ?_⟩
  intro t ht
  have := staircase_lower hn ha ht
  omega

end NumberCube
