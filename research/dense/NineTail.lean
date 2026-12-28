import Set1
import Set2
import Set3
import Set4
import Set5
import Set6
import Set9

namespace NumberCube
open Nine
set_option maxHeartbeats 5000000

/-- At and near the midpoint, the signed lower bound has a simpler form. -/
theorem dense_lower (m : ℕ) (hm : 1 ≤ m) (a : ℤ)
    (ht : 3*(9*(m:ℤ))^2 ≤ 2*endStart (9*m) a + 24)
    {s : ℕ} (hs : s ∈ fixedSupport (9*m) a) : 126*m^2 ≤ s := by
  have h1 : 1 ≤ m^2 := by simpa [pow_two] using Nat.mul_le_mul hm hm
  have h2 : (9*m)^2 = 81*m^2 := by ring
  have h3 : (9*(m:ℤ))^2 = 81*(m^2:ℕ) := by push_cast; ring
  have ha : 0 < endStart (9*m) a := by omega
  have main := staircase_lower (by omega : 3 ≤ 9*m) ha hs
  have mod3 : 9*m%3 = 0 := by omega
  unfold allowance at main
  rw [if_pos mod3,← Nat.cast_pow] at main
  omega

/-- Five starts (and their negatives after reflection) on the cube of side nine. -/
theorem nine_midpoint (a : ℤ) (j : ℤ) (hj : 0 ≤ j) (hu : j ≤ 4)
    (h : endStart 9 a = 122-3*j) : IsLeast (fixedSupport 9 a) 126 := by
  constructor
  · rw [folded 9 a,h]
    exact Nine.attain (row9 j hj hu)
  · intro s hs
    exact dense_lower 1 (by decide) a (by norm_num; omega) hs

/-- Every level from the first sum 150 at side nine, and its reflection. -/
theorem nine_tail (a : ℤ) (h : 150 ≤ endStart 9 a) :
    IsLeast (fixedSupport 9 a) (135-allowance 9 a) := by
  have ht : 0 < endStart 9 a := by omega
  apply staircase_exact (by decide : 3 ≤ 9) ht
  by_cases far : 231 ≤ endStart 9 a
  · have hu := (tail_minimum 9 (by decide) a (by norm_num; omega)).1
    exact ⟨135,hu,by norm_num [allowance];omega⟩
  rw [folded 9 a]
  norm_num [allowance]
  by_cases h6 : endStart 9 a ≤ 162
  · exact ⟨129,Nine.attain (row6 _ h h6),by omega⟩
  by_cases h5 : endStart 9 a ≤ 176
  · exact ⟨130,Nine.attain (row5 _ (by omega) h5),by omega⟩
  by_cases h4 : endStart 9 a ≤ 189
  · exact ⟨131,Nine.attain (row4 _ (by omega) h4),by omega⟩
  by_cases h3 : endStart 9 a ≤ 203
  · exact ⟨132,Nine.attain (row3 _ (by omega) h3),by omega⟩
  by_cases h2 : endStart 9 a ≤ 216
  · exact ⟨133,Nine.attain (row2 _ (by omega) h2),by omega⟩
  exact ⟨134,Nine.attain (row1 _ (by omega) (by omega)),by omega⟩

theorem nine_complete :
    (∀ a : ℤ, 150 ≤ endStart 9 a → IsLeast (fixedSupport 9 a) (135-allowance 9 a)) ∧
    (∀ a j : ℤ, 0 ≤ j → j ≤ 4 → endStart 9 a = 122-3*j → IsLeast (fixedSupport 9 a) 126) ∧
    (∀ (m : ℕ), 1 ≤ m → ∀ a : ℤ, 3*(9*(m:ℤ))^2 ≤ 2*endStart (9*m) a + 24 →
      ∀ s ∈ fixedSupport (9*m) a, 126*m^2 ≤ s) :=
  ⟨nine_tail,nine_midpoint,fun m hm a ht _ hs => dense_lower m hm a ht hs⟩

end NumberCube
