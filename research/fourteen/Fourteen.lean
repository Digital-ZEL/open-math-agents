import Fourteen1
import Fourteen2
import Fourteen3
import Fourteen4
import Fourteen5
import Fourteen6
import Fourteen7
import Fourteen8
import Fourteen9
import Fourteen10
import Fourteen11
import Fourteen12
import Fourteen13
import Fourteen14
import Fourteen15
import Fourteen16
import Fourteen17
import Fourteen18
import Fourteen19
import Fourteen20
import Fourteen21
import Fourteen22
import Fourteen23
import Fourteen24
import Fourteen25
import Fourteen26
import Fourteen27
import Fourteen28
import Fourteen29
import Fourteen30
import Fourteen31
import Fourteen32

namespace NumberCube
/-- Exact minimum support at every integer first sum on side fourteen. -/
theorem fourteen_all (a : ℤ) :
    IsLeast (fixedSupport 14 a) (max 294 (327 - allowance 14 a)) := by
  by_cases far : 580 ≤ endStart 14 a
  · have val : allowance 14 a = 0 := by norm_num [allowance]; omega
    rw [val]
    exact tail_minimum 14 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -293 ≤ endStart 14 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 14 a ≤ -267
    · exact Fourteen1.attained a (by omega) h1
    by_cases h2 : endStart 14 a ≤ -240
    · exact Fourteen2.attained a (by omega) h2
    by_cases h3 : endStart 14 a ≤ -213
    · exact Fourteen3.attained a (by omega) h3
    by_cases h4 : endStart 14 a ≤ -185
    · exact Fourteen4.attained a (by omega) h4
    by_cases h5 : endStart 14 a ≤ -158
    · exact Fourteen5.attained a (by omega) h5
    by_cases h6 : endStart 14 a ≤ -131
    · exact Fourteen6.attained a (by omega) h6
    by_cases h7 : endStart 14 a ≤ -104
    · exact Fourteen7.attained a (by omega) h7
    by_cases h8 : endStart 14 a ≤ -76
    · exact Fourteen8.attained a (by omega) h8
    by_cases h9 : endStart 14 a ≤ -49
    · exact Fourteen9.attained a (by omega) h9
    by_cases h10 : endStart 14 a ≤ -22
    · exact Fourteen10.attained a (by omega) h10
    by_cases h11 : endStart 14 a ≤ 6
    · exact Fourteen11.attained a (by omega) h11
    by_cases h12 : endStart 14 a ≤ 33
    · exact Fourteen12.attained a (by omega) h12
    by_cases h13 : endStart 14 a ≤ 60
    · exact Fourteen13.attained a (by omega) h13
    by_cases h14 : endStart 14 a ≤ 87
    · exact Fourteen14.attained a (by omega) h14
    by_cases h15 : endStart 14 a ≤ 115
    · exact Fourteen15.attained a (by omega) h15
    by_cases h16 : endStart 14 a ≤ 142
    · exact Fourteen16.attained a (by omega) h16
    by_cases h17 : endStart 14 a ≤ 169
    · exact Fourteen17.attained a (by omega) h17
    by_cases h18 : endStart 14 a ≤ 197
    · exact Fourteen18.attained a (by omega) h18
    by_cases h19 : endStart 14 a ≤ 224
    · exact Fourteen19.attained a (by omega) h19
    by_cases h20 : endStart 14 a ≤ 251
    · exact Fourteen20.attained a (by omega) h20
    by_cases h21 : endStart 14 a ≤ 278
    · exact Fourteen21.attained a (by omega) h21
    by_cases h22 : endStart 14 a ≤ 306
    · exact Fourteen22.attained a (by omega) h22
    by_cases h23 : endStart 14 a ≤ 333
    · exact Fourteen23.attained a (by omega) h23
    by_cases h24 : endStart 14 a ≤ 360
    · exact Fourteen24.attained a (by omega) h24
    by_cases h25 : endStart 14 a ≤ 388
    · exact Fourteen25.attained a (by omega) h25
    by_cases h26 : endStart 14 a ≤ 415
    · exact Fourteen26.attained a (by omega) h26
    by_cases h27 : endStart 14 a ≤ 442
    · exact Fourteen27.attained a (by omega) h27
    by_cases h28 : endStart 14 a ≤ 469
    · exact Fourteen28.attained a (by omega) h28
    by_cases h29 : endStart 14 a ≤ 497
    · exact Fourteen29.attained a (by omega) h29
    by_cases h30 : endStart 14 a ≤ 524
    · exact Fourteen30.attained a (by omega) h30
    by_cases h31 : endStart 14 a ≤ 551
    · exact Fourteen31.attained a (by omega) h31
    exact Fourteen32.attained a (by omega) (by omega)
  have low : 294 ≤ u := by
    obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  by_cases pos : 0 < endStart 14 a
  · have := staircase_lower (by decide : 3 ≤ 14) pos hu
    omega
  norm_num [allowance]
  omega
end NumberCube
