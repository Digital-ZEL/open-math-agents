import Sixteen1
import Sixteen2
import Sixteen3
import Sixteen4
import Sixteen5
import Sixteen6
import Sixteen7
import Sixteen8
import Sixteen9
import Sixteen10
import Sixteen11
import Sixteen12
import Sixteen13
import Sixteen14
import Sixteen15
import Sixteen16
import Sixteen17
import Sixteen18
import Sixteen19
import Sixteen20
import Sixteen21
import Sixteen22
import Sixteen23
import Sixteen24
import Sixteen25
import Sixteen26
import Sixteen27
import Sixteen28
import Sixteen29
import Sixteen30
import Sixteen31
import Sixteen32
import Sixteen33
import Sixteen34
import Sixteen35
import Sixteen36
import Sixteen37
import Sixteen38
import Sixteen39
import Sixteen40
import Sixteen41
import Sixteen42
import Sixteen43
import Sixteen44
import Sixteen45
import Sixteen46
import Sixteen47
import Sixteen48
import Sixteen49
import Sixteen50
import Sixteen51
import Sixteen52
import Sixteen53
import Sixteen54
import Sixteen55
import Sixteen56
import Sixteen57
import Sixteen58
import Sixteen59
import Sixteen60
import Sixteen61
import Sixteen62
import Sixteen63
import Sixteen64

namespace NumberCube
/-- Exact minimum support at every integer first sum on side sixteen. -/
theorem sixteen_all (a : ℤ) :
    IsLeast (fixedSupport 16 a) (max 384 (427 - allowance 16 a)) := by
  by_cases far : 760 ≤ endStart 16 a
  · have val : allowance 16 a = 0 := by norm_num [allowance]; omega
    rw [val]
    exact tail_minimum 16 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -383 ≤ endStart 16 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 16 a ≤ -367
    · exact Sixteen1.attained a (by omega) h1
    by_cases h2 : endStart 16 a ≤ -349
    · exact Sixteen2.attained a (by omega) h2
    by_cases h3 : endStart 16 a ≤ -331
    · exact Sixteen3.attained a (by omega) h3
    by_cases h4 : endStart 16 a ≤ -313
    · exact Sixteen4.attained a (by omega) h4
    by_cases h5 : endStart 16 a ≤ -295
    · exact Sixteen5.attained a (by omega) h5
    by_cases h6 : endStart 16 a ≤ -277
    · exact Sixteen6.attained a (by omega) h6
    by_cases h7 : endStart 16 a ≤ -259
    · exact Sixteen7.attained a (by omega) h7
    by_cases h8 : endStart 16 a ≤ -242
    · exact Sixteen8.attained a (by omega) h8
    by_cases h9 : endStart 16 a ≤ -224
    · exact Sixteen9.attained a (by omega) h9
    by_cases h10 : endStart 16 a ≤ -206
    · exact Sixteen10.attained a (by omega) h10
    by_cases h11 : endStart 16 a ≤ -188
    · exact Sixteen11.attained a (by omega) h11
    by_cases h12 : endStart 16 a ≤ -170
    · exact Sixteen12.attained a (by omega) h12
    by_cases h13 : endStart 16 a ≤ -152
    · exact Sixteen13.attained a (by omega) h13
    by_cases h14 : endStart 16 a ≤ -134
    · exact Sixteen14.attained a (by omega) h14
    by_cases h15 : endStart 16 a ≤ -117
    · exact Sixteen15.attained a (by omega) h15
    by_cases h16 : endStart 16 a ≤ -99
    · exact Sixteen16.attained a (by omega) h16
    by_cases h17 : endStart 16 a ≤ -81
    · exact Sixteen17.attained a (by omega) h17
    by_cases h18 : endStart 16 a ≤ -63
    · exact Sixteen18.attained a (by omega) h18
    by_cases h19 : endStart 16 a ≤ -45
    · exact Sixteen19.attained a (by omega) h19
    by_cases h20 : endStart 16 a ≤ -27
    · exact Sixteen20.attained a (by omega) h20
    by_cases h21 : endStart 16 a ≤ -9
    · exact Sixteen21.attained a (by omega) h21
    by_cases h22 : endStart 16 a ≤ 8
    · exact Sixteen22.attained a (by omega) h22
    by_cases h23 : endStart 16 a ≤ 26
    · exact Sixteen23.attained a (by omega) h23
    by_cases h24 : endStart 16 a ≤ 44
    · exact Sixteen24.attained a (by omega) h24
    by_cases h25 : endStart 16 a ≤ 62
    · exact Sixteen25.attained a (by omega) h25
    by_cases h26 : endStart 16 a ≤ 80
    · exact Sixteen26.attained a (by omega) h26
    by_cases h27 : endStart 16 a ≤ 98
    · exact Sixteen27.attained a (by omega) h27
    by_cases h28 : endStart 16 a ≤ 116
    · exact Sixteen28.attained a (by omega) h28
    by_cases h29 : endStart 16 a ≤ 133
    · exact Sixteen29.attained a (by omega) h29
    by_cases h30 : endStart 16 a ≤ 151
    · exact Sixteen30.attained a (by omega) h30
    by_cases h31 : endStart 16 a ≤ 169
    · exact Sixteen31.attained a (by omega) h31
    by_cases h32 : endStart 16 a ≤ 187
    · exact Sixteen32.attained a (by omega) h32
    by_cases h33 : endStart 16 a ≤ 205
    · exact Sixteen33.attained a (by omega) h33
    by_cases h34 : endStart 16 a ≤ 223
    · exact Sixteen34.attained a (by omega) h34
    by_cases h35 : endStart 16 a ≤ 241
    · exact Sixteen35.attained a (by omega) h35
    by_cases h36 : endStart 16 a ≤ 258
    · exact Sixteen36.attained a (by omega) h36
    by_cases h37 : endStart 16 a ≤ 276
    · exact Sixteen37.attained a (by omega) h37
    by_cases h38 : endStart 16 a ≤ 294
    · exact Sixteen38.attained a (by omega) h38
    by_cases h39 : endStart 16 a ≤ 312
    · exact Sixteen39.attained a (by omega) h39
    by_cases h40 : endStart 16 a ≤ 330
    · exact Sixteen40.attained a (by omega) h40
    by_cases h41 : endStart 16 a ≤ 348
    · exact Sixteen41.attained a (by omega) h41
    by_cases h42 : endStart 16 a ≤ 366
    · exact Sixteen42.attained a (by omega) h42
    by_cases h43 : endStart 16 a ≤ 383
    · exact Sixteen43.attained a (by omega) h43
    by_cases h44 : endStart 16 a ≤ 401
    · exact Sixteen44.attained a (by omega) h44
    by_cases h45 : endStart 16 a ≤ 419
    · exact Sixteen45.attained a (by omega) h45
    by_cases h46 : endStart 16 a ≤ 437
    · exact Sixteen46.attained a (by omega) h46
    by_cases h47 : endStart 16 a ≤ 455
    · exact Sixteen47.attained a (by omega) h47
    by_cases h48 : endStart 16 a ≤ 473
    · exact Sixteen48.attained a (by omega) h48
    by_cases h49 : endStart 16 a ≤ 491
    · exact Sixteen49.attained a (by omega) h49
    by_cases h50 : endStart 16 a ≤ 508
    · exact Sixteen50.attained a (by omega) h50
    by_cases h51 : endStart 16 a ≤ 526
    · exact Sixteen51.attained a (by omega) h51
    by_cases h52 : endStart 16 a ≤ 544
    · exact Sixteen52.attained a (by omega) h52
    by_cases h53 : endStart 16 a ≤ 562
    · exact Sixteen53.attained a (by omega) h53
    by_cases h54 : endStart 16 a ≤ 580
    · exact Sixteen54.attained a (by omega) h54
    by_cases h55 : endStart 16 a ≤ 598
    · exact Sixteen55.attained a (by omega) h55
    by_cases h56 : endStart 16 a ≤ 616
    · exact Sixteen56.attained a (by omega) h56
    by_cases h57 : endStart 16 a ≤ 633
    · exact Sixteen57.attained a (by omega) h57
    by_cases h58 : endStart 16 a ≤ 651
    · exact Sixteen58.attained a (by omega) h58
    by_cases h59 : endStart 16 a ≤ 669
    · exact Sixteen59.attained a (by omega) h59
    by_cases h60 : endStart 16 a ≤ 687
    · exact Sixteen60.attained a (by omega) h60
    by_cases h61 : endStart 16 a ≤ 705
    · exact Sixteen61.attained a (by omega) h61
    by_cases h62 : endStart 16 a ≤ 723
    · exact Sixteen62.attained a (by omega) h62
    by_cases h63 : endStart 16 a ≤ 741
    · exact Sixteen63.attained a (by omega) h63
    exact Sixteen64.attained a (by omega) (by omega)
  have low : 384 ≤ u := by
    obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  by_cases pos : 0 < endStart 16 a
  · have := staircase_lower (by decide : 3 ≤ 16) pos hu
    omega
  norm_num [allowance]
  omega
end NumberCube
