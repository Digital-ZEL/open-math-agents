import Odd
import Nineteen1
import Nineteen2
import Nineteen3
import Nineteen4
import Nineteen5
import Nineteen6
import Nineteen7
import Nineteen8
import Nineteen9
import Nineteen10
import Nineteen11
import Nineteen12
import Nineteen13
import Nineteen14
import Nineteen15
import Nineteen16
import Nineteen17
import Nineteen18
import Nineteen19
import Nineteen20
import Nineteen21
import Nineteen22
import Nineteen23
import Nineteen24
import Nineteen25
import Nineteen26
import Nineteen27
import Nineteen28
import Nineteen29
import Nineteen30
import Nineteen31
import Nineteen32
import Nineteen33
import Nineteen34
import Nineteen35
import Nineteen36
import Nineteen37
import Nineteen38
import Nineteen39
import Nineteen40
import Nineteen41
import Nineteen42
import Nineteen43
import Nineteen44
import Nineteen45
import Nineteen46
import Nineteen47
import Nineteen48
import Nineteen49
import Nineteen50
import Nineteen51
import Nineteen52
import Nineteen53
import Nineteen54
import Nineteen55
import Nineteen56
import Nineteen57
import Nineteen58
import Nineteen59
import Nineteen60
import Nineteen61
import Nineteen62
import Nineteen63
import Nineteen64
import Nineteen65
import Nineteen66
import Nineteen67
import Nineteen68
import Nineteen69
import Nineteen70
import Nineteen71
import Nineteen72
import Nineteen73
import Nineteen74
import Nineteen75
import Nineteen76
import Nineteen77
import Nineteen78
import Nineteen79
import Nineteen80
import Nineteen81
import Nineteen82
import Nineteen83
import Nineteen84
import Nineteen85
import Nineteen86
import Nineteen87
import Nineteen88
import Nineteen89
import Nineteen90
import Nineteen91
import Nineteen92
import Nineteen93
import Nineteen94
import Nineteen95
import Nineteen96
import Nineteen97
import Nineteen98
import Nineteen99
import Nineteen100
import Nineteen101
import Nineteen102
import Nineteen103
import Nineteen104
import Nineteen105
import Nineteen106
import Nineteen107
import Nineteen108
import Nineteen109
import Nineteen110
import Nineteen111
import Nineteen112
import Nineteen113
import Nineteen114
import Nineteen115
import Nineteen116
import Nineteen117
import Nineteen118
import Nineteen119
import Nineteen120
import Nineteen121
import Nineteen122
import Nineteen123
import Nineteen124
import Nineteen125
import Nineteen126
import Nineteen127
import Nineteen128
import Nineteen129
import Nineteen130
import Nineteen131
import Nineteen132
import Nineteen133
import Nineteen134
import Nineteen135

namespace NumberCube
def nineteenCost (a : ℤ) : ℕ :=
  if endStart 19 a ≤ 0 then 541 else if endStart 19 a = 278 then 543
  else max 542 (602 - allowance 19 a)

set_option maxHeartbeats 12000000 in
/-- Exact minimum support at every integer first sum on side nineteen. -/
theorem nineteen_all (a : ℤ) : IsLeast (fixedSupport 19 a) (nineteenCost a) := by
  by_cases far : 1075 ≤ endStart 19 a
  · have val : allowance 19 a = 0 := by norm_num [allowance]; omega
    have eq : nineteenCost a = 602 := by unfold nineteenCost; split_ifs <;> omega
    rw [eq]
    exact tail_minimum 19 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -541 ≤ endStart 19 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 19 a ≤ -531
    · exact Nineteen1.attained a (by omega) h1
    by_cases h2 : endStart 19 a ≤ -519
    · exact Nineteen2.attained a (by omega) h2
    by_cases h3 : endStart 19 a ≤ -507
    · exact Nineteen3.attained a (by omega) h3
    by_cases h4 : endStart 19 a ≤ -495
    · exact Nineteen4.attained a (by omega) h4
    by_cases h5 : endStart 19 a ≤ -483
    · exact Nineteen5.attained a (by omega) h5
    by_cases h6 : endStart 19 a ≤ -471
    · exact Nineteen6.attained a (by omega) h6
    by_cases h7 : endStart 19 a ≤ -459
    · exact Nineteen7.attained a (by omega) h7
    by_cases h8 : endStart 19 a ≤ -447
    · exact Nineteen8.attained a (by omega) h8
    by_cases h9 : endStart 19 a ≤ -435
    · exact Nineteen9.attained a (by omega) h9
    by_cases h10 : endStart 19 a ≤ -423
    · exact Nineteen10.attained a (by omega) h10
    by_cases h11 : endStart 19 a ≤ -411
    · exact Nineteen11.attained a (by omega) h11
    by_cases h12 : endStart 19 a ≤ -399
    · exact Nineteen12.attained a (by omega) h12
    by_cases h13 : endStart 19 a ≤ -387
    · exact Nineteen13.attained a (by omega) h13
    by_cases h14 : endStart 19 a ≤ -375
    · exact Nineteen14.attained a (by omega) h14
    by_cases h15 : endStart 19 a ≤ -363
    · exact Nineteen15.attained a (by omega) h15
    by_cases h16 : endStart 19 a ≤ -351
    · exact Nineteen16.attained a (by omega) h16
    by_cases h17 : endStart 19 a ≤ -339
    · exact Nineteen17.attained a (by omega) h17
    by_cases h18 : endStart 19 a ≤ -327
    · exact Nineteen18.attained a (by omega) h18
    by_cases h19 : endStart 19 a ≤ -315
    · exact Nineteen19.attained a (by omega) h19
    by_cases h20 : endStart 19 a ≤ -303
    · exact Nineteen20.attained a (by omega) h20
    by_cases h21 : endStart 19 a ≤ -291
    · exact Nineteen21.attained a (by omega) h21
    by_cases h22 : endStart 19 a ≤ -279
    · exact Nineteen22.attained a (by omega) h22
    by_cases h23 : endStart 19 a ≤ -267
    · exact Nineteen23.attained a (by omega) h23
    by_cases h24 : endStart 19 a ≤ -255
    · exact Nineteen24.attained a (by omega) h24
    by_cases h25 : endStart 19 a ≤ -243
    · exact Nineteen25.attained a (by omega) h25
    by_cases h26 : endStart 19 a ≤ -231
    · exact Nineteen26.attained a (by omega) h26
    by_cases h27 : endStart 19 a ≤ -219
    · exact Nineteen27.attained a (by omega) h27
    by_cases h28 : endStart 19 a ≤ -207
    · exact Nineteen28.attained a (by omega) h28
    by_cases h29 : endStart 19 a ≤ -195
    · exact Nineteen29.attained a (by omega) h29
    by_cases h30 : endStart 19 a ≤ -183
    · exact Nineteen30.attained a (by omega) h30
    by_cases h31 : endStart 19 a ≤ -171
    · exact Nineteen31.attained a (by omega) h31
    by_cases h32 : endStart 19 a ≤ -159
    · exact Nineteen32.attained a (by omega) h32
    by_cases h33 : endStart 19 a ≤ -147
    · exact Nineteen33.attained a (by omega) h33
    by_cases h34 : endStart 19 a ≤ -136
    · exact Nineteen34.attained a (by omega) h34
    by_cases h35 : endStart 19 a ≤ -124
    · exact Nineteen35.attained a (by omega) h35
    by_cases h36 : endStart 19 a ≤ -112
    · exact Nineteen36.attained a (by omega) h36
    by_cases h37 : endStart 19 a ≤ -100
    · exact Nineteen37.attained a (by omega) h37
    by_cases h38 : endStart 19 a ≤ -88
    · exact Nineteen38.attained a (by omega) h38
    by_cases h39 : endStart 19 a ≤ -76
    · exact Nineteen39.attained a (by omega) h39
    by_cases h40 : endStart 19 a ≤ -64
    · exact Nineteen40.attained a (by omega) h40
    by_cases h41 : endStart 19 a ≤ -52
    · exact Nineteen41.attained a (by omega) h41
    by_cases h42 : endStart 19 a ≤ -40
    · exact Nineteen42.attained a (by omega) h42
    by_cases h43 : endStart 19 a ≤ -28
    · exact Nineteen43.attained a (by omega) h43
    by_cases h44 : endStart 19 a ≤ -16
    · exact Nineteen44.attained a (by omega) h44
    by_cases h45 : endStart 19 a ≤ -4
    · exact Nineteen45.attained a (by omega) h45
    by_cases h46 : endStart 19 a ≤ 8
    · exact Nineteen46.attained a (by omega) h46
    by_cases h47 : endStart 19 a ≤ 20
    · exact Nineteen47.attained a (by omega) h47
    by_cases h48 : endStart 19 a ≤ 32
    · exact Nineteen48.attained a (by omega) h48
    by_cases h49 : endStart 19 a ≤ 44
    · exact Nineteen49.attained a (by omega) h49
    by_cases h50 : endStart 19 a ≤ 56
    · exact Nineteen50.attained a (by omega) h50
    by_cases h51 : endStart 19 a ≤ 68
    · exact Nineteen51.attained a (by omega) h51
    by_cases h52 : endStart 19 a ≤ 80
    · exact Nineteen52.attained a (by omega) h52
    by_cases h53 : endStart 19 a ≤ 92
    · exact Nineteen53.attained a (by omega) h53
    by_cases h54 : endStart 19 a ≤ 104
    · exact Nineteen54.attained a (by omega) h54
    by_cases h55 : endStart 19 a ≤ 116
    · exact Nineteen55.attained a (by omega) h55
    by_cases h56 : endStart 19 a ≤ 128
    · exact Nineteen56.attained a (by omega) h56
    by_cases h57 : endStart 19 a ≤ 140
    · exact Nineteen57.attained a (by omega) h57
    by_cases h58 : endStart 19 a ≤ 152
    · exact Nineteen58.attained a (by omega) h58
    by_cases h59 : endStart 19 a ≤ 164
    · exact Nineteen59.attained a (by omega) h59
    by_cases h60 : endStart 19 a ≤ 176
    · exact Nineteen60.attained a (by omega) h60
    by_cases h61 : endStart 19 a ≤ 188
    · exact Nineteen61.attained a (by omega) h61
    by_cases h62 : endStart 19 a ≤ 200
    · exact Nineteen62.attained a (by omega) h62
    by_cases h63 : endStart 19 a ≤ 212
    · exact Nineteen63.attained a (by omega) h63
    by_cases h64 : endStart 19 a ≤ 224
    · exact Nineteen64.attained a (by omega) h64
    by_cases h65 : endStart 19 a ≤ 236
    · exact Nineteen65.attained a (by omega) h65
    by_cases h66 : endStart 19 a ≤ 248
    · exact Nineteen66.attained a (by omega) h66
    by_cases h67 : endStart 19 a ≤ 260
    · exact Nineteen67.attained a (by omega) h67
    by_cases h68 : endStart 19 a ≤ 271
    · exact Nineteen68.attained a (by omega) h68
    by_cases h69 : endStart 19 a ≤ 283
    · exact Nineteen69.attained a (by omega) h69
    by_cases h70 : endStart 19 a ≤ 295
    · exact Nineteen70.attained a (by omega) h70
    by_cases h71 : endStart 19 a ≤ 307
    · exact Nineteen71.attained a (by omega) h71
    by_cases h72 : endStart 19 a ≤ 319
    · exact Nineteen72.attained a (by omega) h72
    by_cases h73 : endStart 19 a ≤ 331
    · exact Nineteen73.attained a (by omega) h73
    by_cases h74 : endStart 19 a ≤ 343
    · exact Nineteen74.attained a (by omega) h74
    by_cases h75 : endStart 19 a ≤ 355
    · exact Nineteen75.attained a (by omega) h75
    by_cases h76 : endStart 19 a ≤ 367
    · exact Nineteen76.attained a (by omega) h76
    by_cases h77 : endStart 19 a ≤ 379
    · exact Nineteen77.attained a (by omega) h77
    by_cases h78 : endStart 19 a ≤ 391
    · exact Nineteen78.attained a (by omega) h78
    by_cases h79 : endStart 19 a ≤ 403
    · exact Nineteen79.attained a (by omega) h79
    by_cases h80 : endStart 19 a ≤ 415
    · exact Nineteen80.attained a (by omega) h80
    by_cases h81 : endStart 19 a ≤ 427
    · exact Nineteen81.attained a (by omega) h81
    by_cases h82 : endStart 19 a ≤ 439
    · exact Nineteen82.attained a (by omega) h82
    by_cases h83 : endStart 19 a ≤ 451
    · exact Nineteen83.attained a (by omega) h83
    by_cases h84 : endStart 19 a ≤ 463
    · exact Nineteen84.attained a (by omega) h84
    by_cases h85 : endStart 19 a ≤ 475
    · exact Nineteen85.attained a (by omega) h85
    by_cases h86 : endStart 19 a ≤ 487
    · exact Nineteen86.attained a (by omega) h86
    by_cases h87 : endStart 19 a ≤ 499
    · exact Nineteen87.attained a (by omega) h87
    by_cases h88 : endStart 19 a ≤ 511
    · exact Nineteen88.attained a (by omega) h88
    by_cases h89 : endStart 19 a ≤ 523
    · exact Nineteen89.attained a (by omega) h89
    by_cases h90 : endStart 19 a ≤ 535
    · exact Nineteen90.attained a (by omega) h90
    by_cases h91 : endStart 19 a ≤ 547
    · exact Nineteen91.attained a (by omega) h91
    by_cases h92 : endStart 19 a ≤ 559
    · exact Nineteen92.attained a (by omega) h92
    by_cases h93 : endStart 19 a ≤ 571
    · exact Nineteen93.attained a (by omega) h93
    by_cases h94 : endStart 19 a ≤ 583
    · exact Nineteen94.attained a (by omega) h94
    by_cases h95 : endStart 19 a ≤ 595
    · exact Nineteen95.attained a (by omega) h95
    by_cases h96 : endStart 19 a ≤ 607
    · exact Nineteen96.attained a (by omega) h96
    by_cases h97 : endStart 19 a ≤ 619
    · exact Nineteen97.attained a (by omega) h97
    by_cases h98 : endStart 19 a ≤ 631
    · exact Nineteen98.attained a (by omega) h98
    by_cases h99 : endStart 19 a ≤ 643
    · exact Nineteen99.attained a (by omega) h99
    by_cases h100 : endStart 19 a ≤ 655
    · exact Nineteen100.attained a (by omega) h100
    by_cases h101 : endStart 19 a ≤ 667
    · exact Nineteen101.attained a (by omega) h101
    by_cases h102 : endStart 19 a ≤ 678
    · exact Nineteen102.attained a (by omega) h102
    by_cases h103 : endStart 19 a ≤ 690
    · exact Nineteen103.attained a (by omega) h103
    by_cases h104 : endStart 19 a ≤ 702
    · exact Nineteen104.attained a (by omega) h104
    by_cases h105 : endStart 19 a ≤ 714
    · exact Nineteen105.attained a (by omega) h105
    by_cases h106 : endStart 19 a ≤ 726
    · exact Nineteen106.attained a (by omega) h106
    by_cases h107 : endStart 19 a ≤ 738
    · exact Nineteen107.attained a (by omega) h107
    by_cases h108 : endStart 19 a ≤ 750
    · exact Nineteen108.attained a (by omega) h108
    by_cases h109 : endStart 19 a ≤ 762
    · exact Nineteen109.attained a (by omega) h109
    by_cases h110 : endStart 19 a ≤ 774
    · exact Nineteen110.attained a (by omega) h110
    by_cases h111 : endStart 19 a ≤ 786
    · exact Nineteen111.attained a (by omega) h111
    by_cases h112 : endStart 19 a ≤ 798
    · exact Nineteen112.attained a (by omega) h112
    by_cases h113 : endStart 19 a ≤ 810
    · exact Nineteen113.attained a (by omega) h113
    by_cases h114 : endStart 19 a ≤ 822
    · exact Nineteen114.attained a (by omega) h114
    by_cases h115 : endStart 19 a ≤ 834
    · exact Nineteen115.attained a (by omega) h115
    by_cases h116 : endStart 19 a ≤ 846
    · exact Nineteen116.attained a (by omega) h116
    by_cases h117 : endStart 19 a ≤ 858
    · exact Nineteen117.attained a (by omega) h117
    by_cases h118 : endStart 19 a ≤ 870
    · exact Nineteen118.attained a (by omega) h118
    by_cases h119 : endStart 19 a ≤ 882
    · exact Nineteen119.attained a (by omega) h119
    by_cases h120 : endStart 19 a ≤ 894
    · exact Nineteen120.attained a (by omega) h120
    by_cases h121 : endStart 19 a ≤ 906
    · exact Nineteen121.attained a (by omega) h121
    by_cases h122 : endStart 19 a ≤ 918
    · exact Nineteen122.attained a (by omega) h122
    by_cases h123 : endStart 19 a ≤ 930
    · exact Nineteen123.attained a (by omega) h123
    by_cases h124 : endStart 19 a ≤ 942
    · exact Nineteen124.attained a (by omega) h124
    by_cases h125 : endStart 19 a ≤ 954
    · exact Nineteen125.attained a (by omega) h125
    by_cases h126 : endStart 19 a ≤ 966
    · exact Nineteen126.attained a (by omega) h126
    by_cases h127 : endStart 19 a ≤ 978
    · exact Nineteen127.attained a (by omega) h127
    by_cases h128 : endStart 19 a ≤ 990
    · exact Nineteen128.attained a (by omega) h128
    by_cases h129 : endStart 19 a ≤ 1002
    · exact Nineteen129.attained a (by omega) h129
    by_cases h130 : endStart 19 a ≤ 1014
    · exact Nineteen130.attained a (by omega) h130
    by_cases h131 : endStart 19 a ≤ 1026
    · exact Nineteen131.attained a (by omega) h131
    by_cases h132 : endStart 19 a ≤ 1038
    · exact Nineteen132.attained a (by omega) h132
    by_cases h133 : endStart 19 a ≤ 1050
    · exact Nineteen133.attained a (by omega) h133
    by_cases h134 : endStart 19 a ≤ 1062
    · exact Nineteen134.attained a (by omega) h134
    exact Nineteen135.attained a (by omega) (by omega)
  unfold nineteenCost
  split
  · obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  have pos : 0 < endStart 19 a := by omega
  have lower := staircase_lower (by decide : 3 ≤ 19) pos hu
  rw [folded 19 a] at hu
  have low : 542 ≤ u := by
    obtain ⟨C,hi,hr,rfl⟩ := hu
    have z : ¬ ∃ l, Free.line C l = 0 := by
      rintro ⟨l,hl⟩
      have h := Finset.mem_image_of_mem (Free.line C) (Finset.mem_univ l)
      rw [hr,Finset.mem_Icc] at h
      omega
    have e := Free.charged C hi
    rw [Free.nozero z] at e
    omega
  split
  · rename_i eq
    have ne : u ≠ 542 := by
      rintro rfl
      rw [eq] at hu
      exact OddEdge.exclusion 19 537 278 (by decide) (by decide) (by decide) hu
    omega
  omega
end NumberCube
