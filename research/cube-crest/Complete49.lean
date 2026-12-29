import Complete46
import High46
import High48
import High47

namespace NumberCube.Half

theorem complete49 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-48 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2)
    : IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases prior : 3*(k:ℤ)^2-45 ≤ endStart (k*2) a
  · exact complete46 k a hk prior hi
  by_cases small : k ≤ 4
  · apply evenMiddle k a (by omega)
    have : (k:ℤ)^2 ≤ 16 := by nlinarith [show (k:ℤ) ≤ 4 by omega]
    omega
  have size : 25 ≤ k*k := Nat.mul_le_mul (by omega : 5 ≤ k) (by omega : 5 ≤ k)
  by_cases e46 : endStart (k*2) a = 3*(k:ℤ)^2-46
  · apply scaled_High46 k (k*k) 0 a (-46) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e46
  by_cases e48 : endStart (k*2) a = 3*(k:ℤ)^2-48
  · apply scaled_High48 k (k*k) 0 a (-48) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e48
  by_cases e47 : endStart (k*2) a = 3*(k:ℤ)^2-47
  · apply scaled_High47 k (k*k) 0 a (-47) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e47
  omega

end NumberCube.Half
