import MidN11AtN3Even
import MidN11Even
import MidN11Odd
import MidN9AtN3Even
import MidN9Even
import MidN9Odd
import MidN7AtN3Even
import MidN7Even
import MidN7Odd
import MidN5AtN4Even
import MidN5Even
import MidN5AtN2Odd
import MidN5Odd
import MidN5AtP2Odd
import MidN3AtN4Even
import MidN3Even
import MidN3Odd
import MidN3AtP1Odd
import MidP1Even
import MidP1Odd
import MidP1AtP2Odd
import MidP3Even
import MidP3AtN2Odd
import MidP3Odd
import MidP3AtP1Odd
import MidP5AtN3Even
import MidP5Even
import MidP5AtN3Odd
import MidP5AtN2Odd

namespace NumberCube.Half

def inMid (c b : ℤ) : Prop :=
  (c = -11 ∧ -2 ≤ b ∧ b ≤ 2) ∨
  (c = -9 ∧ -2 ≤ b ∧ b ≤ 2) ∨
  (c = -7 ∧ -2 ≤ b ∧ b ≤ 2) ∨
  (c = -5 ∧ -2 ≤ b ∧ b ≤ 2) ∨
  (c = -3 ∧ -2 ≤ b ∧ b ≤ 2) ∨
  (c = 1 ∧ 0 ≤ b ∧ b ≤ 2) ∨
  (c = 3 ∧ -2 ≤ b ∧ b ≤ 2) ∨
  (c = 5 ∧ -3 ≤ b ∧ b ≤ 1)

theorem scaled_mid (k q h : ℕ) (a c b : ℤ) (hq : 4 ≤ q)
    (size : k*k = q*(2*h+1)) (hc : inMid c b)
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*((c*(q:ℤ)+↑(q%2))/2+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  unfold inMid at hc
  rcases hc with hc | hc | hc | hc | hc | hc | hc | hc
  · rcases hc with ⟨rfl, hb⟩
    have par : q % 2 = 0 ∨ q % 2 = 1 := by omega
    rcases par with par | par
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ -2
      · exact scaled_MidN11AtN3Even k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 2
      · exact scaled_MidN11Even k q h a b (by omega) par size (by omega) h1 start
      omega
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ 2
      · exact scaled_MidN11Odd k q h a b (by omega) par size (by omega) h0 start
      omega
  · rcases hc with ⟨rfl, hb⟩
    have par : q % 2 = 0 ∨ q % 2 = 1 := by omega
    rcases par with par | par
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ -2
      · exact scaled_MidN9AtN3Even k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 2
      · exact scaled_MidN9Even k q h a b (by omega) par size (by omega) h1 start
      omega
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ 2
      · exact scaled_MidN9Odd k q h a b (by omega) par size (by omega) h0 start
      omega
  · rcases hc with ⟨rfl, hb⟩
    have par : q % 2 = 0 ∨ q % 2 = 1 := by omega
    rcases par with par | par
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ -2
      · exact scaled_MidN7AtN3Even k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 2
      · exact scaled_MidN7Even k q h a b (by omega) par size (by omega) h1 start
      omega
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ 2
      · exact scaled_MidN7Odd k q h a b (by omega) par size (by omega) h0 start
      omega
  · rcases hc with ⟨rfl, hb⟩
    have par : q % 2 = 0 ∨ q % 2 = 1 := by omega
    rcases par with par | par
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ -2
      · exact scaled_MidN5AtN4Even k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 2
      · exact scaled_MidN5Even k q h a b (by omega) par size (by omega) h1 start
      omega
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ -2
      · exact scaled_MidN5AtN2Odd k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 1
      · exact scaled_MidN5Odd k q h a b (by omega) par size (by omega) h1 start
      by_cases h2 : b ≤ 2
      · exact scaled_MidN5AtP2Odd k q h a b (by omega) par size (by omega) h2 start
      omega
  · rcases hc with ⟨rfl, hb⟩
    have par : q % 2 = 0 ∨ q % 2 = 1 := by omega
    rcases par with par | par
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ -2
      · exact scaled_MidN3AtN4Even k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 2
      · exact scaled_MidN3Even k q h a b (by omega) par size (by omega) h1 start
      omega
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ 0
      · exact scaled_MidN3Odd k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 2
      · exact scaled_MidN3AtP1Odd k q h a b (by omega) par size (by omega) h1 start
      omega
  · rcases hc with ⟨rfl, hb⟩
    have par : q % 2 = 0 ∨ q % 2 = 1 := by omega
    rcases par with par | par
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ 2
      · exact scaled_MidP1Even k q h a b (by omega) par size (by omega) h0 start
      omega
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ 1
      · exact scaled_MidP1Odd k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 2
      · exact scaled_MidP1AtP2Odd k q h a b (by omega) par size (by omega) h1 start
      omega
  · rcases hc with ⟨rfl, hb⟩
    have par : q % 2 = 0 ∨ q % 2 = 1 := by omega
    rcases par with par | par
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ 2
      · exact scaled_MidP3Even k q h a b (by omega) par size (by omega) h0 start
      omega
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ -2
      · exact scaled_MidP3AtN2Odd k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 0
      · exact scaled_MidP3Odd k q h a b (by omega) par size (by omega) h1 start
      by_cases h2 : b ≤ 2
      · exact scaled_MidP3AtP1Odd k q h a b (by omega) par size (by omega) h2 start
      omega
  · rcases hc with ⟨rfl, hb⟩
    have par : q % 2 = 0 ∨ q % 2 = 1 := by omega
    rcases par with par | par
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ -3
      · exact scaled_MidP5AtN3Even k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 1
      · exact scaled_MidP5Even k q h a b (by omega) par size (by omega) h1 start
      omega
    · rw [par] at start
      push_cast at start
      by_cases h0 : b ≤ -3
      · exact scaled_MidP5AtN3Odd k q h a b (by omega) par size (by omega) h0 start
      by_cases h1 : b ≤ 1
      · exact scaled_MidP5AtN2Odd k q h a b (by omega) par size (by omega) h1 start
      omega

theorem midpoint (k : ℕ) (a c b : ℤ) (hk : 2 ≤ k) (hc : inMid c b)
    (start : endStart (k*2) a = (c*(k:ℤ)^2+↑((k*k)%2))/2+b) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  apply scaled_mid k (k*k) 0 a c b (Nat.mul_le_mul hk hk) (by simp) hc
  simpa [pow_two] using start

end NumberCube.Half
