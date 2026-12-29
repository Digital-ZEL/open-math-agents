import Center
import CenterMore
import FiveDown
import FiveLow
import FiveHigh
import FiveUp
import FourDown
import FourLow
import FourHigh
import FourUp
import ThreeFar
import ThreeDown
import ThreeLow
import ThreeHigh
import TwoFar
import TwoDown
import TwoLow
import TwoHigh
import TwoUp
import MinusEven
import MinusOddLow
import MinusOdd
import NegativeFar
import NegativeNear
import SmallStart
import SevenStart
import QuarterLow
import QuarterHigh
import DoubleEven
import DoubleOddLow
import DoubleOdd
import DoubleOddHigh

namespace NumberCube.Half

/-- Common ranges independent of the parity of the seed. -/
def inBands (c b : ℤ) : Prop :=
  (c = -6 ∧ 1 ≤ b ∧ b ≤ 12) ∨
  (c = -5 ∧ -8 ≤ b ∧ b ≤ 9) ∨
  (c = -4 ∧ -10 ≤ b ∧ b ≤ 10) ∨
  (c = -3 ∧ -11 ≤ b ∧ b ≤ 6) ∨
  (c = -2 ∧ -11 ≤ b ∧ b ≤ 7) ∨
  (c = -1 ∧ -3 ≤ b ∧ b ≤ 1) ∨
  (c = 0 ∧ -12 ≤ b ∧ b ≤ 7 ∧ b ≠ 0) ∨
  (c = 1 ∧ -3 ≤ b ∧ b ≤ 8) ∨
  (c = 2 ∧ -2 ≤ b ∧ b ≤ 2)

theorem scaled_bands (k q h : ℕ) (a c b : ℤ) (hq : 4 ≤ q)
    (size : k*k = q*(2*h+1)) (hc : inBands c b)
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*(c*(q:ℤ)+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  unfold inBands at hc
  rcases hc with hc | hc | hc | hc | hc | hc | hc | hc | hc
  · rcases hc with ⟨rfl, hb⟩
    by_cases h0 : b ≤ 6
    · exact scaled_Center k q h a b (by omega) size (by omega) h0 start
    by_cases h1 : b ≤ 12
    · exact scaled_CenterMore k q h a b (by omega) size (by omega) h1 start
    omega
  · rcases hc with ⟨rfl, hb⟩
    by_cases h0 : b ≤ -6
    · exact scaled_FiveDown k q h a b (by omega) size (by omega) h0 start
    by_cases h1 : b ≤ 0
    · exact scaled_FiveLow k q h a b (by omega) size (by omega) h1 start
    by_cases h2 : b ≤ 6
    · exact scaled_FiveHigh k q h a b (by omega) size (by omega) h2 start
    by_cases h3 : b ≤ 9
    · exact scaled_FiveUp k q h a b (by omega) size (by omega) h3 start
    omega
  · rcases hc with ⟨rfl, hb⟩
    by_cases h0 : b ≤ -6
    · exact scaled_FourDown k q h a b (by omega) size (by omega) h0 start
    by_cases h1 : b ≤ 0
    · exact scaled_FourLow k q h a b (by omega) size (by omega) h1 start
    by_cases h2 : b ≤ 6
    · exact scaled_FourHigh k q h a b (by omega) size (by omega) h2 start
    by_cases h3 : b ≤ 10
    · exact scaled_FourUp k q h a b (by omega) size (by omega) h3 start
    omega
  · rcases hc with ⟨rfl, hb⟩
    by_cases h0 : b ≤ -11
    · exact scaled_ThreeFar k q h a b (by omega) size (by omega) h0 start
    by_cases h1 : b ≤ -7
    · exact scaled_ThreeDown k q h a b (by omega) size (by omega) h1 start
    by_cases h2 : b ≤ 0
    · exact scaled_ThreeLow k q h a b (by omega) size (by omega) h2 start
    by_cases h3 : b ≤ 6
    · exact scaled_ThreeHigh k q h a b (by omega) size (by omega) h3 start
    omega
  · rcases hc with ⟨rfl, hb⟩
    by_cases h0 : b ≤ -11
    · exact scaled_TwoFar k q h a b (by omega) size (by omega) h0 start
    by_cases h1 : b ≤ -6
    · exact scaled_TwoDown k q h a b (by omega) size (by omega) h1 start
    by_cases h2 : b ≤ 0
    · exact scaled_TwoLow k q h a b (by omega) size (by omega) h2 start
    by_cases h3 : b ≤ 5
    · exact scaled_TwoHigh k q h a b (by omega) size (by omega) h3 start
    by_cases h4 : b ≤ 7
    · exact scaled_TwoUp k q h a b (by omega) size (by omega) h4 start
    omega
  · rcases hc with ⟨rfl, hb⟩
    by_cases par : q % 2 = 0
    · by_cases h0 : b ≤ 1
      · exact scaled_MinusEven k q h a b (by omega) (by omega) size (by omega) h0 start
      omega
    · by_cases h0 : b ≤ -2
      · exact scaled_MinusOddLow k q h a b (by omega) (by omega) size (by omega) h0 start
      by_cases h1 : b ≤ 2
      · exact scaled_MinusOdd k q h a b (by omega) (by omega) size (by omega) h1 start
      omega
  · rcases hc with ⟨rfl, hb⟩
    by_cases h0 : b ≤ -7
    · exact scaled_NegativeFar k q h a b (by omega) size (by omega) h0 start
    by_cases h1 : b ≤ -1
    · exact scaled_NegativeNear k q h a b (by omega) size (by omega) h1 start
    by_cases h2 : b ≤ 6
    · exact scaled_SmallStart k q h a b (by omega) size (by omega) h2 start
    by_cases h3 : b ≤ 7
    · exact scaled_SevenStart k q h a b (by omega) size (by omega) h3 start
    omega
  · rcases hc with ⟨rfl, hb⟩
    by_cases h0 : b ≤ 2
    · exact scaled_QuarterLow k q h a b (by omega) size (by omega) h0 start
    by_cases h1 : b ≤ 8
    · exact scaled_QuarterHigh k q h a b (by omega) size (by omega) h1 start
    omega
  · rcases hc with ⟨rfl, hb⟩
    by_cases par : q % 2 = 0
    · by_cases h0 : b ≤ 2
      · exact scaled_DoubleEven k q h a b (by omega) (by omega) size (by omega) h0 start
      omega
    · by_cases h0 : b ≤ -2
      · exact scaled_DoubleOddLow k q h a b (by omega) (by omega) size (by omega) h0 start
      by_cases h1 : b ≤ 1
      · exact scaled_DoubleOdd k q h a b (by omega) (by omega) size (by omega) h1 start
      by_cases h2 : b ≤ 3
      · exact scaled_DoubleOddHigh k q h a b (by omega) (by omega) size (by omega) h2 start
      omega

theorem bands (k : ℕ) (a c b : ℤ) (hk : 2 ≤ k) (hc : inBands c b)
    (start : endStart (k*2) a = c*(k:ℤ)^2+b) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  apply scaled_bands k (k*k) 0 a c b (Nat.mul_le_mul hk hk) (by simp) hc
  simpa [pow_two] using start

end NumberCube.Half
