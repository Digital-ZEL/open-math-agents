import SmallBands
import AllStarts
import ThreeFixed

namespace NumberCube
open Finset

theorem four_from_endpoints (no26 : 25 ∉ fixedSupport 4 26)
    (no39 : 26 ∉ fixedSupport 4 39) (a : ℤ) :
    IsLeast (fixedSupport 4 a) (fourCost a) := by
  by_cases h : endStart 4 a = 26
  · apply resolve (four_table a).1
    rw [folded 4 a,h,show fourCost a = 26 by simp [fourCost,h]]
    exact no26
  by_cases h' : endStart 4 a = 39
  · apply resolve (four_table a).1
    rw [folded 4 a,h',show fourCost a = 27 by simp [fourCost,h']]
    exact no39
  exact (four_table a).2 h h'

theorem five_from_endpoints (no26 : 38 ∉ fixedSupport 5 26)
    (no53 : 40 ∉ fixedSupport 5 53) (a : ℤ) :
    IsLeast (fixedSupport 5 a) (fiveCost a) := by
  by_cases h : endStart 5 a = 26
  · apply resolve (five_table a).1
    rw [folded 5 a,h,show fiveCost a = 39 by simp [fiveCost,h]]
    exact no26
  by_cases h' : endStart 5 a = 53
  · apply resolve (five_table a).1
    rw [folded 5 a,h',show fiveCost a = 41 by simp [fiveCost,h']]
    exact no53
  exact (five_table a).2 h h'

end NumberCube
