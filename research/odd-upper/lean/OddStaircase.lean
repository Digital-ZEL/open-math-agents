import SharpFloor

namespace NumberCube

/-- The closed lower bound from the exceptional odd start onwards.
    It is attained on the tails without any extra premise. On the finite
    part, an array meeting the displayed budget proves optimality. -/
theorem oddStaircase {n i : ℕ} {a : ℤ} (hn : 51 ≤ n) (ho : n % 2 = 1)
    (hi : 4*endStart n a = 3*(n:ℤ)^2 + 29 + 4*i) :
    let cap := (5*n^2+2)/3
    let s := (3*n^2+3)/2 + (2*i-1)/27
    (∀ w ∈ fixedSupport n a, min cap s ≤ w) ∧
    (s < cap → (∃ w ∈ fixedSupport n a, w ≤ s) → IsLeast (fixedSupport n a) s) ∧
    (cap ≤ s → IsLeast (fixedSupport n a) cap) := by
  have h4 : n^2 % 4 = 1 := by
    rw [pow_two, Nat.mul_mod]
    rcases (show n%4 = 1 ∨ n%4 = 3 by omega) with h|h <;> rw [h]
  have h3 : n^2 % 3 = if n%3 = 0 then 0 else 1 := by
    rw [pow_two, Nat.mul_mod]
    rcases (show n%3 = 0 ∨ n%3 = 1 ∨ n%3 = 2 by omega) with h|h|h <;> simp [h]
  have large : 2601 ≤ n^2 := by simpa using Nat.pow_le_pow_left hn 2
  rw [← Nat.cast_pow] at hi
  dsimp only
  have val : correctedFloor n a = min ((5*n^2+2)/3) ((3*n^2+3)/2 + (2*i-1)/27) := by
    unfold correctedFloor allowance
    simp only [← Nat.cast_pow]
    split at h3 <;> split_ifs <;> omega
  have lb (w : ℕ) (hw : w ∈ fixedSupport n a) := corrected_floor_lower (by omega) hw
  constructor
  · intro w hw
    rw [← val]
    exact lb w hw
  constructor
  · intro hlt h
    obtain ⟨w,hw,hle⟩ := h
    rw [min_eq_right hlt.le] at val
    have e : w = (3*n^2+3)/2 + (2*i-1)/27 := by have := lb w hw; omega
    refine ⟨e ▸ hw, ?_⟩
    intro v hv
    rw [← val]
    exact lb v hv
  · intro hge
    apply tail_minimum n (by omega) a
    rw [← Nat.cast_pow]
    split at h3 <;> split <;> omega

end NumberCube
