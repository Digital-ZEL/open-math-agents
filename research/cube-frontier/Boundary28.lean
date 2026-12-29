import Boundary27
import EvenMiddle
import High27

namespace NumberCube.Half

theorem boundary28 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-27 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases prior : 3*(k:ℤ)^2-26 ≤ endStart (k*2) a
  · exact boundary27 k a hk prior hi
  by_cases small : k = 3
  · subst k
    apply evenMiddle 3 a (by decide)
    norm_num at prior ⊢
    omega
  have size : 16 ≤ k*k := Nat.mul_le_mul (by omega : 4 ≤ k) (by omega : 4 ≤ k)
  by_cases e27 : endStart (k*2) a = 3*(k:ℤ)^2-27
  · apply scaled_High27 k (k*k) 0 a (-27) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e27
  omega

end NumberCube.Half
