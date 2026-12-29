import Complete52
import High52
import Spur53

namespace NumberCube.Half

theorem complete54 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-53 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2)
    : IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases prior : 3*(k:ℤ)^2-51 ≤ endStart (k*2) a
  · exact complete52 k a hk prior hi
  by_cases small : k ≤ 4
  · apply evenMiddle k a (by omega)
    have : (k:ℤ)^2 ≤ 16 := by nlinarith [show (k:ℤ) ≤ 4 by omega]
    omega
  have size : 25 ≤ k*k := Nat.mul_le_mul (by omega : 5 ≤ k) (by omega : 5 ≤ k)
  by_cases e52 : endStart (k*2) a = 3*(k:ℤ)^2-52
  · apply scaled_High52 k (k*k) 0 a (-52) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e52
  exact spur53 k a hk (by omega)

end NumberCube.Half
