import Ten1
import Ten2
import Ten3
import Ten4
import Ten5

namespace NumberCube
/-- Exact minimum support at every integer first sum on side ten. -/
theorem ten_all (a : ℤ) :
    IsLeast (fixedSupport 10 a) (max 150 (167 - allowance 10 a)) := by
  by_cases far : 292 ≤ endStart 10 a
  · have val : allowance 10 a = 0 := by norm_num [allowance]; omega
    rw [val]
    exact tail_minimum 10 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -149 ≤ endStart 10 a := by norm_num [endStart]; omega
    by_cases h : endStart 10 a ≤ -61
    · exact Ten1.attained a lo h
    by_cases i : endStart 10 a ≤ 29
    · exact Ten2.attained a (by omega) i
    by_cases j : endStart 10 a ≤ 116
    · exact Ten3.attained a (by omega) j
    by_cases k : endStart 10 a ≤ 197
    · exact Ten4.attained a (by omega) k
    exact Ten5.attained a (by omega) (by omega)
  have low : 150 ≤ u := by
    obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  by_cases pos : 0 < endStart 10 a
  · have := staircase_lower (by decide : 3 ≤ 10) pos hu
    omega
  norm_num [allowance]
  omega
end NumberCube
