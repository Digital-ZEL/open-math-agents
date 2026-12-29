import Complete52
import High53

namespace NumberCube.Half

theorem spur53 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (e : endStart (k*2) a = 3*(k:ℤ)^2-53)
    : IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases small : k ≤ 4
  · apply evenMiddle k a (by omega)
    have : (k:ℤ)^2 ≤ 16 := by nlinarith [show (k:ℤ) ≤ 4 by omega]
    omega
  have size : 25 ≤ k*k := Nat.mul_le_mul (by omega : 5 ≤ k) (by omega : 5 ≤ k)
  apply scaled_High53 k (k*k) 0 a (-53) (by omega) (by simp) (by omega) (by omega)
  simpa [pow_two, sub_eq_add_neg] using e

end NumberCube.Half
