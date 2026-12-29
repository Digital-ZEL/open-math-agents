import Boundary32
import High32
import High33
import High34
import QuarterLow

namespace NumberCube.Half

theorem boundary35 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-34 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases prior : 3*(k:ℤ)^2-31 ≤ endStart (k*2) a
  · exact boundary32 k a hk prior hi
  by_cases small : k = 3
  · subst k
    apply evenMiddle 3 a (by decide)
    norm_num at prior ⊢
    omega
  by_cases four : k = 4
  · subst k
    norm_num at lo prior
    apply scaled_QuarterLow 4 16 0 a (endStart (4*2) a-16) (by decide) (by decide)
    all_goals norm_num <;> omega
  have size : 25 ≤ k*k := Nat.mul_le_mul (by omega : 5 ≤ k) (by omega : 5 ≤ k)
  by_cases e32 : endStart (k*2) a = 3*(k:ℤ)^2-32
  · apply scaled_High32 k (k*k) 0 a (-32) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e32
  by_cases e33 : endStart (k*2) a = 3*(k:ℤ)^2-33
  · apply scaled_High33 k (k*k) 0 a (-33) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e33
  by_cases e34 : endStart (k*2) a = 3*(k:ℤ)^2-34
  · apply scaled_High34 k (k*k) 0 a (-34) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e34
  omega

end NumberCube.Half
