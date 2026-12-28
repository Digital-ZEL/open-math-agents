import Shifted

namespace NumberCube

/-- An unconditional lower bound on all four bands, including their reflections. -/
theorem large_band_lower {n s u : ℕ} {a : ℤ}
    (band :
      (n = 96 ∧ s = 13833 ∧ 7021 ≤ endStart n a ∧ endStart n a ≤ 7034) ∨
      (n = 99 ∧ s = 14724 ∧ 7642 ≤ endStart n a ∧ endStart n a ≤ 7655) ∨
      (n = 102 ∧ s = 15615 ∧ 7912 ≤ endStart n a ∧ endStart n a ≤ 7925) ∨
      (n = 105 ∧ s = 16560 ∧ 8560 ≤ endStart n a ∧ endStart n a ≤ 8573))
    (hu : u ∈ fixedSupport n a) : s ≤ u := by
  rcases band with ⟨rfl, rfl, lo, hi⟩ | ⟨rfl, rfl, lo, hi⟩ | ⟨rfl, rfl, lo, hi⟩ | ⟨rfl, rfl, lo, hi⟩
  · refine shifted_lower (e := 7034 - endStart 96 a) (by decide) (by omega)
      (by decide) (by decide) (by omega) ?_ hu
    norm_num
    omega
  · refine shifted_lower (e := 7655 - endStart 99 a) (by decide) (by omega)
      (by decide) (by decide) (by omega) ?_ hu
    norm_num
    omega
  · refine shifted_lower (e := 7925 - endStart 102 a) (by decide) (by omega)
      (by decide) (by decide) (by omega) ?_ hu
    norm_num
    omega
  · refine shifted_lower (e := 8573 - endStart 105 a) (by decide) (by omega)
      (by decide) (by decide) (by omega) ?_ hu
    norm_num
    omega

end NumberCube
