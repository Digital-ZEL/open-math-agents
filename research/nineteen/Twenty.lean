import Twenty1
import Twenty2
import Twenty3
import Twenty4
import Twenty5
import Twenty6
import Twenty7
import Twenty8
import Twenty9
import Twenty10
import Twenty11
import Twenty12
import Twenty13
import Twenty14
import Twenty15
import Twenty16
import Twenty17
import Twenty18
import Twenty19
import Twenty20
import Twenty21
import Twenty22
import Twenty23
import Twenty24
import Twenty25
import Twenty26
import Twenty27
import Twenty28
import Twenty29
import Twenty30
import Twenty31
import Twenty32
import Twenty33
import Twenty34
import Twenty35
import Twenty36
import Twenty37
import Twenty38
import Twenty39
import Twenty40
import Twenty41
import Twenty42
import Twenty43
import Twenty44
import Twenty45
import Twenty46
import Twenty47
import Twenty48
import Twenty49
import Twenty50
import Twenty51
import Twenty52
import Twenty53
import Twenty54
import Twenty55
import Twenty56
import Twenty57
import Twenty58
import Twenty59
import Twenty60
import Twenty61
import Twenty62
import Twenty63
import Twenty64
import Twenty65
import Twenty66
import Twenty67
import Twenty68
import Twenty69
import Twenty70
import Twenty71
import Twenty72
import Twenty73
import Twenty74
import Twenty75
import Twenty76
import Twenty77
import Twenty78
import Twenty79
import Twenty80
import Twenty81
import Twenty82
import Twenty83
import Twenty84
import Twenty85
import Twenty86
import Twenty87
import Twenty88
import Twenty89
import Twenty90
import Twenty91
import Twenty92
import Twenty93
import Twenty94
import Twenty95
import Twenty96
import Twenty97
import Twenty98
import Twenty99
import Twenty100
import Twenty101
import Twenty102
import Twenty103
import Twenty104
import Twenty105
import Twenty106
import Twenty107
import Twenty108
import Twenty109
import Twenty110
import Twenty111
import Twenty112
import Twenty113
import Twenty114
import Twenty115
import Twenty116
import Twenty117
import Twenty118
import Twenty119
import Twenty120
import Twenty121
import Twenty122
import Twenty123
import Twenty124
import Twenty125
import Twenty126
import Twenty127
import Twenty128
import Twenty129
import Twenty130
import Twenty131
import Twenty132
import Twenty133
import Twenty134
import Twenty135
import Twenty136
import Twenty137
import Twenty138
import Twenty139
import Twenty140
import Twenty141
import Twenty142
import Twenty143
import Twenty144
import Twenty145
import Twenty146
import Twenty147
import Twenty148
import Twenty149
import Twenty150
import Twenty151
import Twenty152
import Twenty153
import Twenty154
import Twenty155
import Twenty156
import Twenty157
import Twenty158
import Twenty159
import Twenty160
import Twenty161
import Twenty162
import Twenty163

namespace NumberCube
set_option maxHeartbeats 16000000 in
/-- Exact minimum support at every integer first sum on side twenty. -/
theorem twenty_all (a : ℤ) :
    IsLeast (fixedSupport 20 a) (max 600 (667 - allowance 20 a)) := by
  by_cases far : 1192 ≤ endStart 20 a
  · have val : allowance 20 a = 0 := by norm_num [allowance]; omega
    rw [val]
    exact tail_minimum 20 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -599 ≤ endStart 20 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 20 a ≤ -590
    · exact Twenty1.attained a (by omega) h1
    by_cases h2 : endStart 20 a ≤ -579
    · exact Twenty2.attained a (by omega) h2
    by_cases h3 : endStart 20 a ≤ -568
    · exact Twenty3.attained a (by omega) h3
    by_cases h4 : endStart 20 a ≤ -557
    · exact Twenty4.attained a (by omega) h4
    by_cases h5 : endStart 20 a ≤ -546
    · exact Twenty5.attained a (by omega) h5
    by_cases h6 : endStart 20 a ≤ -535
    · exact Twenty6.attained a (by omega) h6
    by_cases h7 : endStart 20 a ≤ -524
    · exact Twenty7.attained a (by omega) h7
    by_cases h8 : endStart 20 a ≤ -513
    · exact Twenty8.attained a (by omega) h8
    by_cases h9 : endStart 20 a ≤ -502
    · exact Twenty9.attained a (by omega) h9
    by_cases h10 : endStart 20 a ≤ -491
    · exact Twenty10.attained a (by omega) h10
    by_cases h11 : endStart 20 a ≤ -480
    · exact Twenty11.attained a (by omega) h11
    by_cases h12 : endStart 20 a ≤ -469
    · exact Twenty12.attained a (by omega) h12
    by_cases h13 : endStart 20 a ≤ -458
    · exact Twenty13.attained a (by omega) h13
    by_cases h14 : endStart 20 a ≤ -447
    · exact Twenty14.attained a (by omega) h14
    by_cases h15 : endStart 20 a ≤ -436
    · exact Twenty15.attained a (by omega) h15
    by_cases h16 : endStart 20 a ≤ -425
    · exact Twenty16.attained a (by omega) h16
    by_cases h17 : endStart 20 a ≤ -414
    · exact Twenty17.attained a (by omega) h17
    by_cases h18 : endStart 20 a ≤ -403
    · exact Twenty18.attained a (by omega) h18
    by_cases h19 : endStart 20 a ≤ -392
    · exact Twenty19.attained a (by omega) h19
    by_cases h20 : endStart 20 a ≤ -381
    · exact Twenty20.attained a (by omega) h20
    by_cases h21 : endStart 20 a ≤ -370
    · exact Twenty21.attained a (by omega) h21
    by_cases h22 : endStart 20 a ≤ -359
    · exact Twenty22.attained a (by omega) h22
    by_cases h23 : endStart 20 a ≤ -348
    · exact Twenty23.attained a (by omega) h23
    by_cases h24 : endStart 20 a ≤ -337
    · exact Twenty24.attained a (by omega) h24
    by_cases h25 : endStart 20 a ≤ -326
    · exact Twenty25.attained a (by omega) h25
    by_cases h26 : endStart 20 a ≤ -315
    · exact Twenty26.attained a (by omega) h26
    by_cases h27 : endStart 20 a ≤ -304
    · exact Twenty27.attained a (by omega) h27
    by_cases h28 : endStart 20 a ≤ -293
    · exact Twenty28.attained a (by omega) h28
    by_cases h29 : endStart 20 a ≤ -282
    · exact Twenty29.attained a (by omega) h29
    by_cases h30 : endStart 20 a ≤ -271
    · exact Twenty30.attained a (by omega) h30
    by_cases h31 : endStart 20 a ≤ -260
    · exact Twenty31.attained a (by omega) h31
    by_cases h32 : endStart 20 a ≤ -249
    · exact Twenty32.attained a (by omega) h32
    by_cases h33 : endStart 20 a ≤ -238
    · exact Twenty33.attained a (by omega) h33
    by_cases h34 : endStart 20 a ≤ -227
    · exact Twenty34.attained a (by omega) h34
    by_cases h35 : endStart 20 a ≤ -216
    · exact Twenty35.attained a (by omega) h35
    by_cases h36 : endStart 20 a ≤ -205
    · exact Twenty36.attained a (by omega) h36
    by_cases h37 : endStart 20 a ≤ -194
    · exact Twenty37.attained a (by omega) h37
    by_cases h38 : endStart 20 a ≤ -183
    · exact Twenty38.attained a (by omega) h38
    by_cases h39 : endStart 20 a ≤ -172
    · exact Twenty39.attained a (by omega) h39
    by_cases h40 : endStart 20 a ≤ -161
    · exact Twenty40.attained a (by omega) h40
    by_cases h41 : endStart 20 a ≤ -150
    · exact Twenty41.attained a (by omega) h41
    by_cases h42 : endStart 20 a ≤ -139
    · exact Twenty42.attained a (by omega) h42
    by_cases h43 : endStart 20 a ≤ -128
    · exact Twenty43.attained a (by omega) h43
    by_cases h44 : endStart 20 a ≤ -117
    · exact Twenty44.attained a (by omega) h44
    by_cases h45 : endStart 20 a ≤ -106
    · exact Twenty45.attained a (by omega) h45
    by_cases h46 : endStart 20 a ≤ -95
    · exact Twenty46.attained a (by omega) h46
    by_cases h47 : endStart 20 a ≤ -84
    · exact Twenty47.attained a (by omega) h47
    by_cases h48 : endStart 20 a ≤ -73
    · exact Twenty48.attained a (by omega) h48
    by_cases h49 : endStart 20 a ≤ -62
    · exact Twenty49.attained a (by omega) h49
    by_cases h50 : endStart 20 a ≤ -51
    · exact Twenty50.attained a (by omega) h50
    by_cases h51 : endStart 20 a ≤ -40
    · exact Twenty51.attained a (by omega) h51
    by_cases h52 : endStart 20 a ≤ -29
    · exact Twenty52.attained a (by omega) h52
    by_cases h53 : endStart 20 a ≤ -18
    · exact Twenty53.attained a (by omega) h53
    by_cases h54 : endStart 20 a ≤ -7
    · exact Twenty54.attained a (by omega) h54
    by_cases h55 : endStart 20 a ≤ 4
    · exact Twenty55.attained a (by omega) h55
    by_cases h56 : endStart 20 a ≤ 15
    · exact Twenty56.attained a (by omega) h56
    by_cases h57 : endStart 20 a ≤ 26
    · exact Twenty57.attained a (by omega) h57
    by_cases h58 : endStart 20 a ≤ 37
    · exact Twenty58.attained a (by omega) h58
    by_cases h59 : endStart 20 a ≤ 48
    · exact Twenty59.attained a (by omega) h59
    by_cases h60 : endStart 20 a ≤ 59
    · exact Twenty60.attained a (by omega) h60
    by_cases h61 : endStart 20 a ≤ 70
    · exact Twenty61.attained a (by omega) h61
    by_cases h62 : endStart 20 a ≤ 81
    · exact Twenty62.attained a (by omega) h62
    by_cases h63 : endStart 20 a ≤ 92
    · exact Twenty63.attained a (by omega) h63
    by_cases h64 : endStart 20 a ≤ 103
    · exact Twenty64.attained a (by omega) h64
    by_cases h65 : endStart 20 a ≤ 114
    · exact Twenty65.attained a (by omega) h65
    by_cases h66 : endStart 20 a ≤ 125
    · exact Twenty66.attained a (by omega) h66
    by_cases h67 : endStart 20 a ≤ 136
    · exact Twenty67.attained a (by omega) h67
    by_cases h68 : endStart 20 a ≤ 147
    · exact Twenty68.attained a (by omega) h68
    by_cases h69 : endStart 20 a ≤ 158
    · exact Twenty69.attained a (by omega) h69
    by_cases h70 : endStart 20 a ≤ 169
    · exact Twenty70.attained a (by omega) h70
    by_cases h71 : endStart 20 a ≤ 180
    · exact Twenty71.attained a (by omega) h71
    by_cases h72 : endStart 20 a ≤ 191
    · exact Twenty72.attained a (by omega) h72
    by_cases h73 : endStart 20 a ≤ 202
    · exact Twenty73.attained a (by omega) h73
    by_cases h74 : endStart 20 a ≤ 213
    · exact Twenty74.attained a (by omega) h74
    by_cases h75 : endStart 20 a ≤ 224
    · exact Twenty75.attained a (by omega) h75
    by_cases h76 : endStart 20 a ≤ 235
    · exact Twenty76.attained a (by omega) h76
    by_cases h77 : endStart 20 a ≤ 246
    · exact Twenty77.attained a (by omega) h77
    by_cases h78 : endStart 20 a ≤ 257
    · exact Twenty78.attained a (by omega) h78
    by_cases h79 : endStart 20 a ≤ 268
    · exact Twenty79.attained a (by omega) h79
    by_cases h80 : endStart 20 a ≤ 279
    · exact Twenty80.attained a (by omega) h80
    by_cases h81 : endStart 20 a ≤ 290
    · exact Twenty81.attained a (by omega) h81
    by_cases h82 : endStart 20 a ≤ 300
    · exact Twenty82.attained a (by omega) h82
    by_cases h83 : endStart 20 a ≤ 311
    · exact Twenty83.attained a (by omega) h83
    by_cases h84 : endStart 20 a ≤ 322
    · exact Twenty84.attained a (by omega) h84
    by_cases h85 : endStart 20 a ≤ 333
    · exact Twenty85.attained a (by omega) h85
    by_cases h86 : endStart 20 a ≤ 344
    · exact Twenty86.attained a (by omega) h86
    by_cases h87 : endStart 20 a ≤ 355
    · exact Twenty87.attained a (by omega) h87
    by_cases h88 : endStart 20 a ≤ 366
    · exact Twenty88.attained a (by omega) h88
    by_cases h89 : endStart 20 a ≤ 377
    · exact Twenty89.attained a (by omega) h89
    by_cases h90 : endStart 20 a ≤ 388
    · exact Twenty90.attained a (by omega) h90
    by_cases h91 : endStart 20 a ≤ 399
    · exact Twenty91.attained a (by omega) h91
    by_cases h92 : endStart 20 a ≤ 410
    · exact Twenty92.attained a (by omega) h92
    by_cases h93 : endStart 20 a ≤ 421
    · exact Twenty93.attained a (by omega) h93
    by_cases h94 : endStart 20 a ≤ 432
    · exact Twenty94.attained a (by omega) h94
    by_cases h95 : endStart 20 a ≤ 443
    · exact Twenty95.attained a (by omega) h95
    by_cases h96 : endStart 20 a ≤ 454
    · exact Twenty96.attained a (by omega) h96
    by_cases h97 : endStart 20 a ≤ 465
    · exact Twenty97.attained a (by omega) h97
    by_cases h98 : endStart 20 a ≤ 476
    · exact Twenty98.attained a (by omega) h98
    by_cases h99 : endStart 20 a ≤ 487
    · exact Twenty99.attained a (by omega) h99
    by_cases h100 : endStart 20 a ≤ 498
    · exact Twenty100.attained a (by omega) h100
    by_cases h101 : endStart 20 a ≤ 509
    · exact Twenty101.attained a (by omega) h101
    by_cases h102 : endStart 20 a ≤ 520
    · exact Twenty102.attained a (by omega) h102
    by_cases h103 : endStart 20 a ≤ 531
    · exact Twenty103.attained a (by omega) h103
    by_cases h104 : endStart 20 a ≤ 542
    · exact Twenty104.attained a (by omega) h104
    by_cases h105 : endStart 20 a ≤ 553
    · exact Twenty105.attained a (by omega) h105
    by_cases h106 : endStart 20 a ≤ 564
    · exact Twenty106.attained a (by omega) h106
    by_cases h107 : endStart 20 a ≤ 575
    · exact Twenty107.attained a (by omega) h107
    by_cases h108 : endStart 20 a ≤ 586
    · exact Twenty108.attained a (by omega) h108
    by_cases h109 : endStart 20 a ≤ 597
    · exact Twenty109.attained a (by omega) h109
    by_cases h110 : endStart 20 a ≤ 608
    · exact Twenty110.attained a (by omega) h110
    by_cases h111 : endStart 20 a ≤ 619
    · exact Twenty111.attained a (by omega) h111
    by_cases h112 : endStart 20 a ≤ 630
    · exact Twenty112.attained a (by omega) h112
    by_cases h113 : endStart 20 a ≤ 641
    · exact Twenty113.attained a (by omega) h113
    by_cases h114 : endStart 20 a ≤ 652
    · exact Twenty114.attained a (by omega) h114
    by_cases h115 : endStart 20 a ≤ 663
    · exact Twenty115.attained a (by omega) h115
    by_cases h116 : endStart 20 a ≤ 674
    · exact Twenty116.attained a (by omega) h116
    by_cases h117 : endStart 20 a ≤ 685
    · exact Twenty117.attained a (by omega) h117
    by_cases h118 : endStart 20 a ≤ 696
    · exact Twenty118.attained a (by omega) h118
    by_cases h119 : endStart 20 a ≤ 707
    · exact Twenty119.attained a (by omega) h119
    by_cases h120 : endStart 20 a ≤ 718
    · exact Twenty120.attained a (by omega) h120
    by_cases h121 : endStart 20 a ≤ 729
    · exact Twenty121.attained a (by omega) h121
    by_cases h122 : endStart 20 a ≤ 740
    · exact Twenty122.attained a (by omega) h122
    by_cases h123 : endStart 20 a ≤ 751
    · exact Twenty123.attained a (by omega) h123
    by_cases h124 : endStart 20 a ≤ 762
    · exact Twenty124.attained a (by omega) h124
    by_cases h125 : endStart 20 a ≤ 773
    · exact Twenty125.attained a (by omega) h125
    by_cases h126 : endStart 20 a ≤ 784
    · exact Twenty126.attained a (by omega) h126
    by_cases h127 : endStart 20 a ≤ 795
    · exact Twenty127.attained a (by omega) h127
    by_cases h128 : endStart 20 a ≤ 806
    · exact Twenty128.attained a (by omega) h128
    by_cases h129 : endStart 20 a ≤ 817
    · exact Twenty129.attained a (by omega) h129
    by_cases h130 : endStart 20 a ≤ 828
    · exact Twenty130.attained a (by omega) h130
    by_cases h131 : endStart 20 a ≤ 839
    · exact Twenty131.attained a (by omega) h131
    by_cases h132 : endStart 20 a ≤ 850
    · exact Twenty132.attained a (by omega) h132
    by_cases h133 : endStart 20 a ≤ 861
    · exact Twenty133.attained a (by omega) h133
    by_cases h134 : endStart 20 a ≤ 872
    · exact Twenty134.attained a (by omega) h134
    by_cases h135 : endStart 20 a ≤ 883
    · exact Twenty135.attained a (by omega) h135
    by_cases h136 : endStart 20 a ≤ 894
    · exact Twenty136.attained a (by omega) h136
    by_cases h137 : endStart 20 a ≤ 905
    · exact Twenty137.attained a (by omega) h137
    by_cases h138 : endStart 20 a ≤ 916
    · exact Twenty138.attained a (by omega) h138
    by_cases h139 : endStart 20 a ≤ 927
    · exact Twenty139.attained a (by omega) h139
    by_cases h140 : endStart 20 a ≤ 938
    · exact Twenty140.attained a (by omega) h140
    by_cases h141 : endStart 20 a ≤ 949
    · exact Twenty141.attained a (by omega) h141
    by_cases h142 : endStart 20 a ≤ 960
    · exact Twenty142.attained a (by omega) h142
    by_cases h143 : endStart 20 a ≤ 971
    · exact Twenty143.attained a (by omega) h143
    by_cases h144 : endStart 20 a ≤ 982
    · exact Twenty144.attained a (by omega) h144
    by_cases h145 : endStart 20 a ≤ 993
    · exact Twenty145.attained a (by omega) h145
    by_cases h146 : endStart 20 a ≤ 1004
    · exact Twenty146.attained a (by omega) h146
    by_cases h147 : endStart 20 a ≤ 1015
    · exact Twenty147.attained a (by omega) h147
    by_cases h148 : endStart 20 a ≤ 1026
    · exact Twenty148.attained a (by omega) h148
    by_cases h149 : endStart 20 a ≤ 1037
    · exact Twenty149.attained a (by omega) h149
    by_cases h150 : endStart 20 a ≤ 1048
    · exact Twenty150.attained a (by omega) h150
    by_cases h151 : endStart 20 a ≤ 1059
    · exact Twenty151.attained a (by omega) h151
    by_cases h152 : endStart 20 a ≤ 1070
    · exact Twenty152.attained a (by omega) h152
    by_cases h153 : endStart 20 a ≤ 1081
    · exact Twenty153.attained a (by omega) h153
    by_cases h154 : endStart 20 a ≤ 1092
    · exact Twenty154.attained a (by omega) h154
    by_cases h155 : endStart 20 a ≤ 1103
    · exact Twenty155.attained a (by omega) h155
    by_cases h156 : endStart 20 a ≤ 1114
    · exact Twenty156.attained a (by omega) h156
    by_cases h157 : endStart 20 a ≤ 1125
    · exact Twenty157.attained a (by omega) h157
    by_cases h158 : endStart 20 a ≤ 1136
    · exact Twenty158.attained a (by omega) h158
    by_cases h159 : endStart 20 a ≤ 1147
    · exact Twenty159.attained a (by omega) h159
    by_cases h160 : endStart 20 a ≤ 1158
    · exact Twenty160.attained a (by omega) h160
    by_cases h161 : endStart 20 a ≤ 1169
    · exact Twenty161.attained a (by omega) h161
    by_cases h162 : endStart 20 a ≤ 1180
    · exact Twenty162.attained a (by omega) h162
    exact Twenty163.attained a (by omega) (by omega)
  have low : 600 ≤ u := by
    obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  by_cases pos : 0 < endStart 20 a
  · have := staircase_lower (by decide : 3 ≤ 20) pos hu
    omega
  norm_num [allowance]
  omega
end NumberCube
