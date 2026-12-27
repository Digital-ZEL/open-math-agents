import Prescribed

namespace NumberCube.FixedTests
open Finset
example : IsLeast (fixedSupport 2 (-14)) 7 := two_minimum (-14)
example : IsLeast (fixedSupport 2 (-13)) 6 := two_minimum (-13)
example : IsLeast (fixedSupport 2 2) 6 := two_minimum 2
example : IsLeast (fixedSupport 2 3) 7 := two_minimum 3
example : 6 ∉ fixedSupport 2 3 := by
  intro h
  have e : IsLeast (fixedSupport 2 3) 7 := two_minimum 3
  exact (by decide : ¬ 7 ≤ 6) (e.2 h)
example : 24 ∉ fixedSupport 4 13 := by
  rintro ⟨C,hi,hr,hs⟩
  have e := start_limit (s := 24) (a := 13) hi hr hs (by decide) (by decide)
  exact (by decide : ¬ (2:ℤ)*13 ≤ (24:ℕ)+1) e
example : 24 ∉ fixedSupport 4 (-60) := by
  rintro ⟨C,hi,hr,hs⟩
  have e := endpoint_limits (s := 24) (a := -60) hi hr hs (by decide) (by decide)
  exact (by decide : ¬ (2:ℤ)*(-(-60+2*(24:ℕ)-1)) ≤ (24:ℕ)+1) e.2

example : ∃ C : Free.Array3 ℤ 3, Free.Distinct C ∧
    univ.image (Free.line C) = Icc (-4) 22 ∧ Free.support C ≤ 18 := by
  obtain ⟨C,hi,hr,h,_⟩ := overlap_start 3 (by decide) (-4)
  refine ⟨C,hi,hr,?_⟩
  norm_num at h
  omega

example : ∃ C : Free.Array3 ℤ 2, Free.Distinct C ∧
    univ.image (Free.line C) = Icc 1 12 ∧ Free.support C ≤ 7 ∧
    (∀ i j k, 0 ≤ C i j k) := by
  obtain ⟨C,hi,hr,h,hp⟩ := overlap_start 2 (by decide) 1
  refine ⟨C,hi,hr,?_,hp (by decide)⟩
  norm_num at h
  omega

private def delta0 : Free.Array3 ℤ 2 := fun x y z =>
  if x = 0 ∧ y = 0 ∧ z = 0 then 1 else 0

-- A fixed offset need not save the average overlap.
example : 2 * (Free.support delta0 + 2^2) <
    2 * Free.support (offset delta0 1 1) + Free.support delta0 := by
  decide +kernel
example : (∑ x ∈ Icc (-3:ℤ) 0, x) = -6 := by
  exact interval_sum (-3) 2
example : 2 * (∑ x ∈ Icc (-3:ℤ) 0, max (-1 - x) 0) = 6 := by
  exact ramp_sum (-3) 2
example : 2 * (∑ x ∈ Icc (-3:ℤ) (-4), max (-3 - x) 0) = 0 := by
  exact ramp_sum (-3) 0
example : (∑ x ∈ Icc (-3:ℤ) (-4), x) = 0 := by
  exact interval_sum (-3) 0
-- Removing the positive-part operation gives a different identity.
example : 2 * (∑ x ∈ Icc (-3:ℤ) 0, (-1 - x)) ≠ 6 := by
  decide +kernel
end NumberCube.FixedTests
