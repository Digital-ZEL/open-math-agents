import Boundary42
import High43
import High45

namespace NumberCube.Half

private theorem fromDivisor (k h : ℕ) (a b : ℤ) (hk : 6 ≤ k)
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

theorem offset42 (k : ℕ) (a : ℤ) (hk : 6 ≤ k)
    (d : 5 ∣ k ∨ 17 ∣ k) (e : endStart (k*2) a = 3*(k:ℤ)^2-42) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rcases d with f|g
  · apply fromDivisor k 2 a 8 hk f (by decide) (by decide)
    norm_num
    exact e
  · apply fromDivisor k 8 a 2 hk g (by decide) (by decide)
    norm_num
    exact e

theorem offset44 (k : ℕ) (a : ℤ) (hk : 6 ≤ k)
    (d : 89 ∣ k) (e : endStart (k*2) a = 3*(k:ℤ)^2-44) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  apply fromDivisor k 44 a 0 hk d (by decide) (by decide)
  norm_num
  exact e

theorem boundary46 (k : ℕ) (a : ℤ) (hk : 6 ≤ k)
    (d : 5 ∣ k ∨ 17 ∣ k) (f : 89 ∣ k)
    (lo : 3*(k:ℤ)^2-45 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases prior : 3*(k:ℤ)^2-41 ≤ endStart (k*2) a
  · exact boundary42 k a (by omega) prior hi
  by_cases e : endStart (k*2) a = 3*(k:ℤ)^2-42
  · exact offset42 k a hk d e
  by_cases g : endStart (k*2) a = 3*(k:ℤ)^2-44
  · exact offset44 k a hk f g
  have size : 22 ≤ k*k := by nlinarith
  by_cases c : endStart (k*2) a = 3*(k:ℤ)^2-43
  · apply scaled_High43 k (k*k) 0 a (-43) (by omega) (by simp) (by decide) (by decide)
    rw [c]
    push_cast
    ring
  apply scaled_High45 k (k*k) 0 a (-45) size (by simp) (by decide) (by decide)
  rw [show endStart (k*2) a = 3*(k:ℤ)^2-45 by omega]
  push_cast
  ring

end NumberCube.Half
