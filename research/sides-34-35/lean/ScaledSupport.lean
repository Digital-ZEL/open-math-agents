import UniformStarts

namespace NumberCube

/-- A lower bound for a scaled interval. The expansion itself is a separate
    construction. The half-support branch allows nonpositive starts. -/
theorem scaled_support_lower {n m s u : ℕ} {a t : ℤ}
    (hn : 3 ≤ n) (hm : 1 ≤ m)
    (ha : 2 * endStart (n*m) a = (m:ℤ)^2 * (2*t-1) + 1)
    (hh : 3*(n:ℤ)^2 ≤ 2*(s:ℤ)) (hr : 9*(s:ℤ) ≤ 15*(n:ℤ)^2)
    (h : 3*(n:ℤ)^2 = 2*(s:ℤ) ∨
      0 < t ∧ (m:ℤ)^2 * (27*(s:ℤ) + 1 - 2*t - 39*(n:ℤ)^2) < 27)
    (hu : u ∈ fixedSupport (n*m) a) :
    m^2*s ≤ u := by
  have sq : ((↑(n*m:ℕ)):ℤ)^2 = (m:ℤ)^2 * (n:ℤ)^2 := by push_cast; ring
  rw [← Nat.cast_le (α := ℤ)]
  push_cast
  rcases h with half | ⟨ht, hd⟩
  · have low : 6*((↑(n*m:ℕ)):ℤ)^2 ≤ 4*(u:ℤ)+2 := by
      obtain ⟨C,hi,_,rfl⟩ := hu
      exact_mod_cast Free.lower _ C hi
    rw [sq] at low
    have eq := congrArg (fun x : ℤ => (m:ℤ)^2 * x) half
    have : 2*((m:ℤ)^2*s) ≤ 2*(u:ℤ)+1 := by linarith only [eq,low]
    omega
  have W : 1 ≤ (m:ℤ)^2 := one_le_pow₀ (by omega)
  have n9 : 9 ≤ (n:ℤ)^2 := by
    have e : 3 ≤ (n:ℤ) := by omega
    nlinarith only [e]
  have pos : 0 < endStart (n*m) a := by
    have := mul_pos (by omega : 0 < (m:ℤ)^2) (by omega : 0 < 2*t-1)
    omega
  let r : ℤ := 15*(n:ℤ)^2 - 9*(s:ℤ)
  let q : ℤ := (m:ℤ)^2*r + 9
  have qlo : 1 ≤ q := by
    have := mul_nonneg (by omega : 0 ≤ (m:ℤ)^2) (by unfold r; omega : 0 ≤ r)
    unfold q
    omega
  have qhi : q ≤ 3*((↑(n*m:ℕ)):ℤ)^2 := by
    rw [sq]
    have gap : r+9 ≤ 3*(n:ℤ)^2 := by unfold r; omega
    have := mul_le_mul_of_nonneg_left gap (by omega : 0 ≤ (m:ℤ)^2)
    unfold q
    linarith only [this,W]
  have cut : 6*((↑(n*m:ℕ)):ℤ)^2+1 < 2*endStart (n*m) a + 3*q := by
    rw [sq,ha]
    unfold q r
    linarith only [hd]
  have lower := deficit_lower hu pos qlo qhi cut
  rw [sq] at lower
  unfold q r at lower
  have : (m:ℤ)^2*s < (u:ℤ)+1 := by linarith only [lower]
  omega

end NumberCube
