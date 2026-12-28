import Eighteen1
import Eighteen2
import Eighteen3
import Eighteen4
import Eighteen5
import Eighteen6
import Eighteen7
import Eighteen8
import Eighteen9
import Eighteen10
import Eighteen11
import Eighteen12
import Eighteen13
import Eighteen14
import Eighteen15
import Eighteen16
import Eighteen17
import Eighteen18
import Eighteen19
import Eighteen20
import Eighteen21
import Eighteen22
import Eighteen23
import Eighteen24
import Eighteen25
import Eighteen26
import Eighteen27
import Eighteen28
import Eighteen29
import Eighteen30
import Eighteen31
import Eighteen32
import Eighteen33
import Eighteen34
import Eighteen35
import Eighteen36
import Eighteen37
import Eighteen38
import Eighteen39
import Eighteen40
import Eighteen41
import Eighteen42
import Eighteen43
import Eighteen44
import Eighteen45
import Eighteen46
import Eighteen47
import Eighteen48
import Eighteen49
import Eighteen50
import Eighteen51
import Eighteen52
import Eighteen53
import Eighteen54
import Eighteen55
import Eighteen56
import Eighteen57
import Eighteen58
import Eighteen59
import Eighteen60
import Eighteen61
import Eighteen62
import Eighteen63
import Eighteen64
import Eighteen65
import Eighteen66
import Eighteen67
import Eighteen68
import Eighteen69
import Eighteen70
import Eighteen71
import Eighteen72
import Eighteen73
import Eighteen74
import Eighteen75
import Eighteen76
import Eighteen77
import Eighteen78
import Eighteen79
import Eighteen80
import Eighteen81
import Eighteen82
import Eighteen83
import Eighteen84
import Eighteen85
import Eighteen86
import Eighteen87
import Eighteen88
import Eighteen89
import Eighteen90
import Eighteen91
import Eighteen92
import Eighteen93
import Eighteen94
import Eighteen95
import Eighteen96
import Eighteen97
import Eighteen98
import Eighteen99
import Eighteen100

namespace NumberCube
set_option maxHeartbeats 4000000 in
/-- Exact minimum support at every integer first sum on side eighteen. -/
theorem eighteen_all (a : ℤ) :
    IsLeast (fixedSupport 18 a) (max 486 (540 - allowance 18 a)) := by
  by_cases far : 960 ≤ endStart 18 a
  · have val : allowance 18 a = 0 := by norm_num [allowance]; omega
    rw [val]
    exact tail_minimum 18 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -485 ≤ endStart 18 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 18 a ≤ -472
    · exact Eighteen1.attained a (by omega) h1
    by_cases h2 : endStart 18 a ≤ -458
    · exact Eighteen2.attained a (by omega) h2
    by_cases h3 : endStart 18 a ≤ -443
    · exact Eighteen3.attained a (by omega) h3
    by_cases h4 : endStart 18 a ≤ -429
    · exact Eighteen4.attained a (by omega) h4
    by_cases h5 : endStart 18 a ≤ -414
    · exact Eighteen5.attained a (by omega) h5
    by_cases h6 : endStart 18 a ≤ -400
    · exact Eighteen6.attained a (by omega) h6
    by_cases h7 : endStart 18 a ≤ -385
    · exact Eighteen7.attained a (by omega) h7
    by_cases h8 : endStart 18 a ≤ -371
    · exact Eighteen8.attained a (by omega) h8
    by_cases h9 : endStart 18 a ≤ -356
    · exact Eighteen9.attained a (by omega) h9
    by_cases h10 : endStart 18 a ≤ -342
    · exact Eighteen10.attained a (by omega) h10
    by_cases h11 : endStart 18 a ≤ -328
    · exact Eighteen11.attained a (by omega) h11
    by_cases h12 : endStart 18 a ≤ -313
    · exact Eighteen12.attained a (by omega) h12
    by_cases h13 : endStart 18 a ≤ -299
    · exact Eighteen13.attained a (by omega) h13
    by_cases h14 : endStart 18 a ≤ -284
    · exact Eighteen14.attained a (by omega) h14
    by_cases h15 : endStart 18 a ≤ -270
    · exact Eighteen15.attained a (by omega) h15
    by_cases h16 : endStart 18 a ≤ -255
    · exact Eighteen16.attained a (by omega) h16
    by_cases h17 : endStart 18 a ≤ -241
    · exact Eighteen17.attained a (by omega) h17
    by_cases h18 : endStart 18 a ≤ -226
    · exact Eighteen18.attained a (by omega) h18
    by_cases h19 : endStart 18 a ≤ -212
    · exact Eighteen19.attained a (by omega) h19
    by_cases h20 : endStart 18 a ≤ -197
    · exact Eighteen20.attained a (by omega) h20
    by_cases h21 : endStart 18 a ≤ -183
    · exact Eighteen21.attained a (by omega) h21
    by_cases h22 : endStart 18 a ≤ -169
    · exact Eighteen22.attained a (by omega) h22
    by_cases h23 : endStart 18 a ≤ -154
    · exact Eighteen23.attained a (by omega) h23
    by_cases h24 : endStart 18 a ≤ -140
    · exact Eighteen24.attained a (by omega) h24
    by_cases h25 : endStart 18 a ≤ -125
    · exact Eighteen25.attained a (by omega) h25
    by_cases h26 : endStart 18 a ≤ -111
    · exact Eighteen26.attained a (by omega) h26
    by_cases h27 : endStart 18 a ≤ -96
    · exact Eighteen27.attained a (by omega) h27
    by_cases h28 : endStart 18 a ≤ -82
    · exact Eighteen28.attained a (by omega) h28
    by_cases h29 : endStart 18 a ≤ -67
    · exact Eighteen29.attained a (by omega) h29
    by_cases h30 : endStart 18 a ≤ -53
    · exact Eighteen30.attained a (by omega) h30
    by_cases h31 : endStart 18 a ≤ -39
    · exact Eighteen31.attained a (by omega) h31
    by_cases h32 : endStart 18 a ≤ -24
    · exact Eighteen32.attained a (by omega) h32
    by_cases h33 : endStart 18 a ≤ -10
    · exact Eighteen33.attained a (by omega) h33
    by_cases h34 : endStart 18 a ≤ 5
    · exact Eighteen34.attained a (by omega) h34
    by_cases h35 : endStart 18 a ≤ 19
    · exact Eighteen35.attained a (by omega) h35
    by_cases h36 : endStart 18 a ≤ 34
    · exact Eighteen36.attained a (by omega) h36
    by_cases h37 : endStart 18 a ≤ 48
    · exact Eighteen37.attained a (by omega) h37
    by_cases h38 : endStart 18 a ≤ 63
    · exact Eighteen38.attained a (by omega) h38
    by_cases h39 : endStart 18 a ≤ 77
    · exact Eighteen39.attained a (by omega) h39
    by_cases h40 : endStart 18 a ≤ 92
    · exact Eighteen40.attained a (by omega) h40
    by_cases h41 : endStart 18 a ≤ 106
    · exact Eighteen41.attained a (by omega) h41
    by_cases h42 : endStart 18 a ≤ 120
    · exact Eighteen42.attained a (by omega) h42
    by_cases h43 : endStart 18 a ≤ 135
    · exact Eighteen43.attained a (by omega) h43
    by_cases h44 : endStart 18 a ≤ 149
    · exact Eighteen44.attained a (by omega) h44
    by_cases h45 : endStart 18 a ≤ 164
    · exact Eighteen45.attained a (by omega) h45
    by_cases h46 : endStart 18 a ≤ 178
    · exact Eighteen46.attained a (by omega) h46
    by_cases h47 : endStart 18 a ≤ 193
    · exact Eighteen47.attained a (by omega) h47
    by_cases h48 : endStart 18 a ≤ 207
    · exact Eighteen48.attained a (by omega) h48
    by_cases h49 : endStart 18 a ≤ 222
    · exact Eighteen49.attained a (by omega) h49
    by_cases h50 : endStart 18 a ≤ 236
    · exact Eighteen50.attained a (by omega) h50
    by_cases h51 : endStart 18 a ≤ 250
    · exact Eighteen51.attained a (by omega) h51
    by_cases h52 : endStart 18 a ≤ 265
    · exact Eighteen52.attained a (by omega) h52
    by_cases h53 : endStart 18 a ≤ 279
    · exact Eighteen53.attained a (by omega) h53
    by_cases h54 : endStart 18 a ≤ 294
    · exact Eighteen54.attained a (by omega) h54
    by_cases h55 : endStart 18 a ≤ 308
    · exact Eighteen55.attained a (by omega) h55
    by_cases h56 : endStart 18 a ≤ 323
    · exact Eighteen56.attained a (by omega) h56
    by_cases h57 : endStart 18 a ≤ 337
    · exact Eighteen57.attained a (by omega) h57
    by_cases h58 : endStart 18 a ≤ 352
    · exact Eighteen58.attained a (by omega) h58
    by_cases h59 : endStart 18 a ≤ 366
    · exact Eighteen59.attained a (by omega) h59
    by_cases h60 : endStart 18 a ≤ 381
    · exact Eighteen60.attained a (by omega) h60
    by_cases h61 : endStart 18 a ≤ 395
    · exact Eighteen61.attained a (by omega) h61
    by_cases h62 : endStart 18 a ≤ 409
    · exact Eighteen62.attained a (by omega) h62
    by_cases h63 : endStart 18 a ≤ 424
    · exact Eighteen63.attained a (by omega) h63
    by_cases h64 : endStart 18 a ≤ 438
    · exact Eighteen64.attained a (by omega) h64
    by_cases h65 : endStart 18 a ≤ 453
    · exact Eighteen65.attained a (by omega) h65
    by_cases h66 : endStart 18 a ≤ 467
    · exact Eighteen66.attained a (by omega) h66
    by_cases h67 : endStart 18 a ≤ 482
    · exact Eighteen67.attained a (by omega) h67
    by_cases h68 : endStart 18 a ≤ 496
    · exact Eighteen68.attained a (by omega) h68
    by_cases h69 : endStart 18 a ≤ 511
    · exact Eighteen69.attained a (by omega) h69
    by_cases h70 : endStart 18 a ≤ 525
    · exact Eighteen70.attained a (by omega) h70
    by_cases h71 : endStart 18 a ≤ 539
    · exact Eighteen71.attained a (by omega) h71
    by_cases h72 : endStart 18 a ≤ 554
    · exact Eighteen72.attained a (by omega) h72
    by_cases h73 : endStart 18 a ≤ 568
    · exact Eighteen73.attained a (by omega) h73
    by_cases h74 : endStart 18 a ≤ 583
    · exact Eighteen74.attained a (by omega) h74
    by_cases h75 : endStart 18 a ≤ 597
    · exact Eighteen75.attained a (by omega) h75
    by_cases h76 : endStart 18 a ≤ 612
    · exact Eighteen76.attained a (by omega) h76
    by_cases h77 : endStart 18 a ≤ 626
    · exact Eighteen77.attained a (by omega) h77
    by_cases h78 : endStart 18 a ≤ 641
    · exact Eighteen78.attained a (by omega) h78
    by_cases h79 : endStart 18 a ≤ 655
    · exact Eighteen79.attained a (by omega) h79
    by_cases h80 : endStart 18 a ≤ 670
    · exact Eighteen80.attained a (by omega) h80
    by_cases h81 : endStart 18 a ≤ 684
    · exact Eighteen81.attained a (by omega) h81
    by_cases h82 : endStart 18 a ≤ 698
    · exact Eighteen82.attained a (by omega) h82
    by_cases h83 : endStart 18 a ≤ 713
    · exact Eighteen83.attained a (by omega) h83
    by_cases h84 : endStart 18 a ≤ 727
    · exact Eighteen84.attained a (by omega) h84
    by_cases h85 : endStart 18 a ≤ 742
    · exact Eighteen85.attained a (by omega) h85
    by_cases h86 : endStart 18 a ≤ 756
    · exact Eighteen86.attained a (by omega) h86
    by_cases h87 : endStart 18 a ≤ 771
    · exact Eighteen87.attained a (by omega) h87
    by_cases h88 : endStart 18 a ≤ 785
    · exact Eighteen88.attained a (by omega) h88
    by_cases h89 : endStart 18 a ≤ 800
    · exact Eighteen89.attained a (by omega) h89
    by_cases h90 : endStart 18 a ≤ 814
    · exact Eighteen90.attained a (by omega) h90
    by_cases h91 : endStart 18 a ≤ 828
    · exact Eighteen91.attained a (by omega) h91
    by_cases h92 : endStart 18 a ≤ 843
    · exact Eighteen92.attained a (by omega) h92
    by_cases h93 : endStart 18 a ≤ 857
    · exact Eighteen93.attained a (by omega) h93
    by_cases h94 : endStart 18 a ≤ 872
    · exact Eighteen94.attained a (by omega) h94
    by_cases h95 : endStart 18 a ≤ 886
    · exact Eighteen95.attained a (by omega) h95
    by_cases h96 : endStart 18 a ≤ 901
    · exact Eighteen96.attained a (by omega) h96
    by_cases h97 : endStart 18 a ≤ 915
    · exact Eighteen97.attained a (by omega) h97
    by_cases h98 : endStart 18 a ≤ 930
    · exact Eighteen98.attained a (by omega) h98
    by_cases h99 : endStart 18 a ≤ 944
    · exact Eighteen99.attained a (by omega) h99
    exact Eighteen100.attained a (by omega) (by omega)
  have low : 486 ≤ u := by
    obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  by_cases pos : 0 < endStart 18 a
  · have := staircase_lower (by decide : 3 ≤ 18) pos hu
    omega
  norm_num [allowance]
  omega
end NumberCube
