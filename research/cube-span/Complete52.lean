import Complete50
import High50
import Spur51

namespace NumberCube.Half

theorem complete52 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-51 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2)
    : IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases prior : 3*(k:ℤ)^2-49 ≤ endStart (k*2) a
  · exact complete50 k a hk prior hi
  by_cases small : k ≤ 4
  · apply evenMiddle k a (by omega)
    have : (k:ℤ)^2 ≤ 16 := by nlinarith [show (k:ℤ) ≤ 4 by omega]
    omega
  have size : 25 ≤ k*k := Nat.mul_le_mul (by omega : 5 ≤ k) (by omega : 5 ≤ k)
  by_cases e50 : endStart (k*2) a = 3*(k:ℤ)^2-50
  · apply scaled_High50 k (k*k) 0 a (-50) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e50
  exact spur51 k a hk (by omega)

end NumberCube.Half
