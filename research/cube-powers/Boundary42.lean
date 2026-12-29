import Boundary35
import QuarterMinusFour
import MidP1AtP3Even
import MidP1Even
import Extra1AtN1Even
import SmallStart
import High35
import High36
import High37
import High38
import High39
import High40
import High41

namespace NumberCube.Half

theorem boundary42 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-41 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases prior : 3*(k:ℤ)^2-34 ≤ endStart (k*2) a
  · exact boundary35 k a hk prior hi
  by_cases small : k = 3
  · subst k
    apply evenMiddle 3 a (by decide)
    norm_num at prior ⊢
    omega
  by_cases four : k = 4
  · subst k
    norm_num at lo prior
    by_cases t13 : endStart (4*2) a = 13
    · apply scaled_QuarterLow 4 16 0 a (-3) (by decide) (by decide) (by decide) (by decide)
      norm_num at t13 ⊢
      exact t13
    by_cases t12 : endStart (4*2) a = 12
    · apply scaled_QuarterMinusFour 4 16 0 a (-4) (by decide) (by decide) (by decide) (by decide)
      norm_num at t12 ⊢
      exact t12
    by_cases t11 : endStart (4*2) a = 11
    · apply scaled_MidP1AtP3Even 4 16 0 a (3) (by decide) (by decide) (by decide) (by decide) (by decide)
      norm_num at t11 ⊢
      exact t11
    by_cases t10 : endStart (4*2) a = 10
    · apply scaled_MidP1Even 4 16 0 a (2) (by decide) (by decide) (by decide) (by decide) (by decide)
      norm_num at t10 ⊢
      exact t10
    by_cases t9 : endStart (4*2) a = 9
    · apply scaled_MidP1Even 4 16 0 a (1) (by decide) (by decide) (by decide) (by decide) (by decide)
      norm_num at t9 ⊢
      exact t9
    by_cases t8 : endStart (4*2) a = 8
    · apply scaled_MidP1Even 4 16 0 a (0) (by decide) (by decide) (by decide) (by decide) (by decide)
      norm_num at t8 ⊢
      exact t8
    by_cases t7 : endStart (4*2) a = 7
    · apply scaled_Extra1AtN1Even 4 16 0 a (-1) (by decide) (by decide) (by decide) (by decide) (by decide)
      norm_num at t7 ⊢
      exact t7
    norm_num at *
    omega
  have size : 25 ≤ k*k := Nat.mul_le_mul (by omega : 5 ≤ k) (by omega : 5 ≤ k)
  by_cases e35 : endStart (k*2) a = 3*(k:ℤ)^2-35
  · apply scaled_High35 k (k*k) 0 a (-35) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e35
  by_cases e36 : endStart (k*2) a = 3*(k:ℤ)^2-36
  · apply scaled_High36 k (k*k) 0 a (-36) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e36
  by_cases e37 : endStart (k*2) a = 3*(k:ℤ)^2-37
  · apply scaled_High37 k (k*k) 0 a (-37) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e37
  by_cases e38 : endStart (k*2) a = 3*(k:ℤ)^2-38
  · apply scaled_High38 k (k*k) 0 a (-38) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e38
  by_cases e39 : endStart (k*2) a = 3*(k:ℤ)^2-39
  · apply scaled_High39 k (k*k) 0 a (-39) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e39
  by_cases e40 : endStart (k*2) a = 3*(k:ℤ)^2-40
  · apply scaled_High40 k (k*k) 0 a (-40) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e40
  by_cases e41 : endStart (k*2) a = 3*(k:ℤ)^2-41
  · apply scaled_High41 k (k*k) 0 a (-41) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e41
  omega

end NumberCube.Half
