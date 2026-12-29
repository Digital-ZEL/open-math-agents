import QuarterHigh
import PeriodicBoundary
import High44

namespace NumberCube.Half

theorem segment46 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-45 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2)
    (gap : endStart (k*2) a ≠ 3*(k:ℤ)^2-42 ∨ 5 ∣ k ∨ 17 ∣ k)
    : IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases prior : 3*(k:ℤ)^2-41 ≤ endStart (k*2) a
  · exact boundary42 k a hk prior hi
  by_cases small : k=3
  · subst k
    apply evenMiddle 3 a (by decide)
    norm_num at prior ⊢
    omega
  by_cases four : k=4
  · subst k
    norm_num at lo prior
    apply scaled_SmallStart 4 16 0 a (endStart (4*2) a) (by decide) (by decide)
    all_goals norm_num <;> omega
  have size : 25 ≤ k*k := Nat.mul_le_mul (by omega : 5 ≤ k) (by omega : 5 ≤ k)
  by_cases e43 : endStart (k*2) a = 3*(k:ℤ)^2-43
  · apply scaled_High43 k (k*k) 0 a (-43) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e43
  by_cases e44 : endStart (k*2) a = 3*(k:ℤ)^2-44
  · apply scaled_High44 k (k*k) 0 a (-44) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e44
  by_cases e45 : endStart (k*2) a = 3*(k:ℤ)^2-45
  · apply scaled_High45 k (k*k) 0 a (-45) (by omega) (by simp) (by omega) (by omega)
    simpa [pow_two, sub_eq_add_neg] using e45
  have e : endStart (k*2) a = 3*(k:ℤ)^2-42 := by omega
  have d := gap.resolve_left (by exact fun hn => hn e)
  by_cases h : k=5
  · subst k
    apply scaled_QuarterHigh 5 25 0 a 8 (by decide) (by decide) (by decide) (by decide)
    norm_num at e ⊢
    exact e
  exact offset42 k a (by omega) d e

end NumberCube.Half
