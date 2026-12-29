import Complete46
import High46
import High48

namespace NumberCube.Half

private theorem oddStep (k h : ℕ) (a b : ℤ) (hk : 6 ≤ k)
    (div : (2*h+1) ∣ k) (l : 0 ≤ b) (u : b ≤ 14)
    (e : endStart (k*2) a = 3*(k:ℤ)^2 - ((2*(h:ℤ)+1)*b+h)) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  obtain ⟨x,hx⟩ := div
  have pos : 0 < x := by
    by_contra bad
    rw [show x=0 by omega,Nat.mul_zero] at hx
    omega
  have size : k*k = k*x*(2*h+1) := by rw [Nat.mul_assoc,Nat.mul_comm x,← hx]
  apply scaled_minimum15 k (k*x) h a (3*((↑(k*x:ℕ)):ℤ)-b)
    (hk.trans (Nat.le_mul_of_pos_right k pos)) size (by omega) (by omega)
  rw [e,pow_two,← Nat.cast_mul,size]
  push_cast
  ring

theorem segment49 (k : ℕ) (a : ℤ) (hk : 3 ≤ k)
    (lo : 3*(k:ℤ)^2-48 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2)
    (gap : endStart (k*2) a ≠ 3*(k:ℤ)^2-47 ∨ 5 ∣ k ∨ 19 ∣ k)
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
  have e : endStart (k*2) a = 3*(k:ℤ)^2-47 := by omega
  have div := gap.resolve_left (fun neg => neg e)
  by_cases five : k=5
  · subst k
    apply scaled_QuarterHigh 5 25 0 a 3 (by decide) (by decide) (by decide) (by decide)
    norm_num at e ⊢
    exact e
  rcases div with f|g
  · apply oddStep k 2 a 9 (by omega) f (by decide) (by decide)
    norm_num
    exact e
  · apply oddStep k 9 a 2 (by omega) g (by decide) (by decide)
    norm_num
    exact e

end NumberCube.Half
