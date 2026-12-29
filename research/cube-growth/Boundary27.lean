import Boundary22
import SevenStart
import High22
import High23
import High24
import High25
import High26

namespace NumberCube.Half

theorem scaled_boundary27 (k q h : ℕ) (a T : ℤ) (hq : 9 ≤ q)
    (size : k*k = q*(2*h+1)) (lo : 3*(q:ℤ)-26 ≤ T) (hi : T ≤ 3*(q:ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*T-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases old : 3*(q:ℤ)-21 ≤ T
  · exact scaled_boundary22 k q h a T hq size old hi start
  by_cases tiny : T ≤ 6
  · exact scaled_SmallStart k q h a T (by omega) size (by omega) tiny (by simpa using start)
  by_cases seven : T = 7
  · exact scaled_SevenStart k q h a T (by omega) size (by omega) (by omega) (by simpa using start)
  by_cases small : q ≤ 12
  · exact scaled_QuarterLow k q h a (T-q) (by omega) size (by omega) (by omega) (by simpa using start)
  by_cases e22 : T = 3*(q:ℤ)-22
  · exact scaled_High22 k q h a (-22) (by omega) size (by omega) (by omega) (by rw [e22] at start; exact start)
  by_cases e23 : T = 3*(q:ℤ)-23
  · exact scaled_High23 k q h a (-23) (by omega) size (by omega) (by omega) (by rw [e23] at start; exact start)
  by_cases e24 : T = 3*(q:ℤ)-24
  · exact scaled_High24 k q h a (-24) (by omega) size (by omega) (by omega) (by rw [e24] at start; exact start)
  by_cases e25 : T = 3*(q:ℤ)-25
  · exact scaled_High25 k q h a (-25) (by omega) size (by omega) (by omega) (by rw [e25] at start; exact start)
  by_cases e26 : T = 3*(q:ℤ)-26
  · exact scaled_High26 k q h a (-26) (by omega) size (by omega) (by omega) (by rw [e26] at start; exact start)
  omega

theorem boundary27 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-26 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  apply scaled_boundary27 k (k*k) 0 a (endStart (k*2) a) (Nat.mul_le_mul hk hk) (by simp)
  · simpa [pow_two] using lo
  · simpa [pow_two] using hi
  · simp

end NumberCube.Half
