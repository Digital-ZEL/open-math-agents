import Offset15
import Offset16
import Offset17
import Offset18
import BandP3AtN19
import HighTwenty
import BandP3AtN21
import QuarterLow
import SmallStart

namespace NumberCube.Half

theorem scaled_boundary22 (k q h : ℕ) (a T : ℤ) (hq : 9 ≤ q)
    (size : k*k = q*(2*h+1)) (lo : 3*(q:ℤ)-21 ≤ T) (hi : T ≤ 3*(q:ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*T-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases high : 3*(q:ℤ)-14 ≤ T
  · exact scaled_minimum15 k q h a T (by omega) size high hi start
  by_cases nine : q = 9
  · by_cases cut : T ≤ 6
    · exact scaled_SmallStart k q h a T (by omega) size (by omega) cut (by simpa using start)
    by_cases upper : T ≤ 11
    · exact scaled_QuarterLow k q h a (T-q) (by omega) size (by omega) (by omega) (by simpa using start)
    exact scaled_offset15 k q h a (by omega) size (by rw [show 3*(q:ℤ)-15 = T by omega]; exact start)
  by_cases e15 : T = 3*(q:ℤ)-15
  · exact scaled_offset15 k q h a (by omega) size (by rw [← e15]; exact start)
  by_cases e16 : T = 3*(q:ℤ)-16
  · exact scaled_offset16 k q h a (by omega) size (by rw [← e16]; exact start)
  by_cases e17 : T = 3*(q:ℤ)-17
  · exact scaled_offset17 k q h a (by omega) size (by rw [← e17]; exact start)
  by_cases e18 : T = 3*(q:ℤ)-18
  · exact scaled_offset18 k q h a (by omega) size (by rw [← e18]; exact start)
  by_cases e19 : T = 3*(q:ℤ)-19
  · exact scaled_BandP3AtN19 k q h a (-19) (by omega) size (by omega) (by omega) (by rw [show 3*(q:ℤ)+(-19) = T by omega]; exact start)
  by_cases e20 : T = 3*(q:ℤ)-20
  · exact scaled_HighTwenty k q h a (-20) (by omega) size (by omega) (by omega) (by rw [show 3*(q:ℤ)+(-20) = T by omega]; exact start)
  by_cases e21 : T = 3*(q:ℤ)-21
  · exact scaled_BandP3AtN21 k q h a (-21) (by omega) size (by omega) (by omega) (by rw [show 3*(q:ℤ)+(-21) = T by omega]; exact start)
  omega

theorem boundary22 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-21 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  apply scaled_boundary22 k (k*k) 0 a (endStart (k*2) a) (Nat.mul_le_mul hk hk) (by simp)
  · simpa [pow_two] using lo
  · simpa [pow_two] using hi
  · simp

end NumberCube.Half
