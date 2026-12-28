import UniformStarts

namespace NumberCube

/-- Any positive reflected start up to thirteen units below a point
    of equality in the line-sum bound has the same lower bound. -/
theorem shifted_lower {n s u : ℕ} {a e : ℤ} (hn : 3 ≤ n)
    (ha : 0 < endStart n a) (hh : 3*(n:ℤ)^2 ≤ 2*(s:ℤ))
    (hr : 9*(s:ℤ) ≤ 15*(n:ℤ)^2) (he : e ≤ 13)
    (eq : 2*endStart n a + 2*e = 27*(s:ℤ)+1-39*(n:ℤ)^2)
    (hu : u ∈ fixedSupport n a) : s ≤ u := by
  let q : ℤ := 15*(n:ℤ)^2 - 9*(s:ℤ) + 9
  have h9 : 9 ≤ (n:ℤ)^2 := by
    have : 3 ≤ (n:ℤ) := by exact_mod_cast hn
    nlinarith
  have bot : 1 ≤ q := by unfold q; omega
  have top : q ≤ 3*(n:ℤ)^2 := by unfold q; omega
  have strict : 6*(n:ℤ)^2+1 < 2*endStart n a + 3*q := by unfold q; omega
  have h := deficit_lower hu ha bot top strict
  unfold q at h
  omega

end NumberCube
