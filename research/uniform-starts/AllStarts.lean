import FrameAll
import FarStarts

namespace NumberCube
open Finset

/-- Any run of 3n² consecutive integers is attainable using at most
ceil(5n²/3) occupied cells. Entries may be taken nonnegative for a ≥ 0. -/
theorem uniform_construction (n : ℕ) (hn : 2 ≤ n) (a : ℤ) :
    ∃ C : Free.Array3 ℤ n, Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) ∧
      Free.support C ≤ (5*n^2+2)/3 ∧ (0 ≤ a → ∀ i j k, 0 ≤ C i j k) :=
  Frame.all n hn a

/-- The worst-case bound is attained in both tails. The thresholds
are sufficient, and are not asserted to be the best possible. -/
theorem tail_minimum (n : ℕ) (hn : 2 ≤ n) (a : ℤ)
    (ha : 3*(n:ℤ)^2 - (if n%3 = 0 then 12 else 8) ≤ endStart n a) :
    IsLeast (fixedSupport n a) ((5*n^2+2)/3) := by
  split at ha
  · next h =>
    obtain ⟨k,rfl⟩ := Nat.dvd_of_mod_eq_zero h
    rw [show (5*(3*k)^2+2)/3 = 15*k^2 by
      rw [show 5*(3*k)^2 = 3*(15*k^2) by ring]; omega]
    exact thirds_minimum k (by omega) a ha
  · next h =>
    apply close_gap (uniform_construction n hn a)
    intro s hs
    have bound : 4 ≤ n^2 := by simpa [pow_two] using Nat.mul_le_mul hn hn
    have b : (4:ℤ) ≤ (n:ℤ)^2 := by exact_mod_cast bound
    have h₁ := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 6)
      (by omega) (by omega)
    have h₂ : n^2%3 = 1 := by
      rw [pow_two,Nat.mul_mod]
      rcases (show n%3 = 1 ∨ n%3 = 2 by omega) with e|e <;> rw [e]
    rw [← Nat.cast_pow] at h₁
    omega

/-- The least bound that works simultaneously for every integer interval. -/
theorem minimax (n : ℕ) (hn : 2 ≤ n) :
    IsLeast {b : ℕ | ∀ a : ℤ, ∃ s ∈ fixedSupport n a, s ≤ b} ((5*n^2+2)/3) := by
  constructor
  · intro a
    obtain ⟨C,hi,hr,hs,_⟩ := uniform_construction n hn a
    exact ⟨_,⟨C,hi,hr,rfl⟩,hs⟩
  intro b hb
  obtain ⟨s,hs,hle⟩ := hb (3*(n:ℤ)^2)
  have hm := tail_minimum n hn (3*(n:ℤ)^2) (by unfold endStart; split <;> omega)
  exact (hm.2 hs).trans hle

end NumberCube
