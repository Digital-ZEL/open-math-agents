import Twelve1
import Twelve2
import Twelve3
import Twelve4
import Twelve5
import Twelve6
import Twelve7
import Twelve8
import Twelve9
import Twelve10
import Twelve11
import Twelve12

namespace NumberCube
/-- Exact minimum support at every integer first sum on side twelve. -/
theorem twelve_all (a : ℤ) :
    IsLeast (fixedSupport 12 a) (max 216 (240 - allowance 12 a)) := by
  by_cases far : 420 ≤ endStart 12 a
  · have val : allowance 12 a = 0 := by norm_num [allowance]; omega
    rw [val]
    exact tail_minimum 12 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -215 ≤ endStart 12 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 12 a ≤ -163
    · exact Twelve1.attained a (by omega) h1
    by_cases h2 : endStart 12 a ≤ -110
    · exact Twelve2.attained a (by omega) h2
    by_cases h3 : endStart 12 a ≤ -57
    · exact Twelve3.attained a (by omega) h3
    by_cases h4 : endStart 12 a ≤ -4
    · exact Twelve4.attained a (by omega) h4
    by_cases h5 : endStart 12 a ≤ 49
    · exact Twelve5.attained a (by omega) h5
    by_cases h6 : endStart 12 a ≤ 102
    · exact Twelve6.attained a (by omega) h6
    by_cases h7 : endStart 12 a ≤ 155
    · exact Twelve7.attained a (by omega) h7
    by_cases h8 : endStart 12 a ≤ 208
    · exact Twelve8.attained a (by omega) h8
    by_cases h9 : endStart 12 a ≤ 261
    · exact Twelve9.attained a (by omega) h9
    by_cases h10 : endStart 12 a ≤ 314
    · exact Twelve10.attained a (by omega) h10
    by_cases h11 : endStart 12 a ≤ 367
    · exact Twelve11.attained a (by omega) h11
    exact Twelve12.attained a (by omega) (by omega)
  have low : 216 ≤ u := by
    obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  by_cases pos : 0 < endStart 12 a
  · have := staircase_lower (by decide : 3 ≤ 12) pos hu
    omega
  norm_num [allowance]
  omega
end NumberCube
