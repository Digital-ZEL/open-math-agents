import Batch001
import Batch002
import Batch012
import Batch014
import Batch019
import Batch020
import Batch026
import Batch029
import Batch037
import Batch040
import Batch041
import Batch045
import Batch047
import Batch048
import Batch054
import Batch055
import Batch057
import Batch058
import Batch061
import Batch063
import Batch068
import Batch070
import Batch094
import Batch095
import Batch100
import Batch101
import Batch102
import Batch104
import Batch105
import Batch108
import Batch110
import Batch111
import Batch119
import Batch121
import Batch122
import Batch126
import Batch133
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch164
import Batch171
import Batch172
import Batch187
import Batch190
import Batch205
import Batch206
import Batch208
import Batch230
import Batch231
import Batch240
import Batch246
import Batch254
import Batch255
import Batch258
import Batch261
import Batch275
import Batch276
import Batch278
import Batch280
import Batch281
import Batch282
import Batch290
import Batch293
import Batch294
import Batch296
import Batch300
import Batch301
import Batch302
import Batch303
import Batch308
import Batch314
import Batch315
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x5
def keys : List Nat := [1751057345732969547, 1182342678063144272971, 2362934298780555576395, 3543525919497966879819, 4724117540215378183243, 5904709160932789486667, 7085300781650200790091, 9446484023085023396939, 10627075643802434700363, 11807667264519846003787, 14168850505954668610635, 16530033747389491217483, 28335949954563604251723, 29516541575281015555147, 30697133195998426858571, 33058316437433249465419, 35419499678868072072267, 37780682920302894679115, 40141866161737717285963, 42503049403172539892811, 44864232644607362499659, 47225415886042185106507, 49586599127477007713355, 51947782368911830320203, 54308965610346652927051, 66114881817520765961291, 68476065058955588568139, 70837248300390411174987, 73198431541825233781835, 75559614783260056388683, 76740206403977467692107, 85004347748999346816075, 86184939369716758119499, 103893813680477927670859, 105074405301195338974283, 151117478509174379807819, 155839844992044025021515, 160562211474913670235211, 165284577957783315448907, 179451677406392251089995, 184174043889261896303691, 188896410372131541517387, 193618776855001186731083, 198341143337870831944779, 203063509820740477158475, 217230609269349412799563, 221952975752219058013259, 226675342235088703226955, 236120075200827993654347, 255009541132306574509131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 120 (v := 1751057345732969547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 16 (v := 1182342678063144272971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 100 (v := 2362934298780555576395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 106 (v := 3543525919497966879819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 184 (v := 4724117540215378183243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 54 (v := 5904709160932789486667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 127 (v := 7085300781650200790091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 90 (v := 9446484023085023396939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 169 (v := 10627075643802434700363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 115 (v := 11807667264519846003787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 139 (v := 14168850505954668610635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 46 (v := 16530033747389491217483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 146 (v := 28335949954563604251723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 34 (v := 29516541575281015555147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 181 (v := 30697133195998426858571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 153 (v := 33058316437433249465419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 117 (v := 35419499678868072072267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 178 (v := 37780682920302894679115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 140 (v := 40141866161737717285963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 189 (v := 42503049403172539892811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 14 (v := 44864232644607362499659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 56 (v := 47225415886042185106507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 29 (v := 49586599127477007713355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 2 (v := 51947782368911830320203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 2 (v := 54308965610346652927051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 15 (v := 66114881817520765961291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 147 (v := 68476065058955588568139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 31 (v := 70837248300390411174987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 115 (v := 73198431541825233781835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 40 (v := 75559614783260056388683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 185 (v := 76740206403977467692107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 10 (v := 85004347748999346816075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 145 (v := 86184939369716758119499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 168 (v := 103893813680477927670859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 63 (v := 105074405301195338974283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 54 (v := 151117478509174379807819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 157 (v := 155839844992044025021515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 57 (v := 160562211474913670235211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 188 (v := 165284577957783315448907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 175 (v := 179451677406392251089995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 10 (v := 184174043889261896303691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 177 (v := 188896410372131541517387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 56 (v := 193618776855001186731083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 150 (v := 198341143337870831944779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 187 (v := 203063509820740477158475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 74 (v := 217230609269349412799563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 97 (v := 221952975752219058013259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 145 (v := 226675342235088703226955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 13 (v := 236120075200827993654347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 133 (v := 255009541132306574509131) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (208, [(5, 6), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(5, 6), (11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 1751057345732969547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1751057345732969547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1751057345732969547 keys moves eq walked)
end DeltaLeaf7x5
namespace DeltaLeaf7x6
def keys : List Nat := [3480439602643240011, 2364663681037465846859, 7087030163907111060555, 9448213405341933667403, 11809396646776756274251, 28337679336820514522187, 30698862578255337129035, 37782412302559804949579, 40143595543994627556427, 47227145268299095376971, 49588328509733917983819, 66116611199777676231755, 68477794441212498838603, 75561344165516966659147, 85006077131256257086539, 103895543062734837941323, 151119207891431290078283, 160563940857170580505675, 179453406788649161360459, 188898139754388451787851, 198342872720127742215243, 217232338651606323070027, 226677071617345613497419, 236121804583084903924811, 255011270514563484779595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 103 (v := 3480439602643240011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 23 (v := 2364663681037465846859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 38 (v := 7087030163907111060555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 54 (v := 9448213405341933667403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 24 (v := 11809396646776756274251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 81 (v := 28337679336820514522187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 56 (v := 30698862578255337129035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 124 (v := 37782412302559804949579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 14 (v := 40143595543994627556427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 160 (v := 47227145268299095376971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 85 (v := 49588328509733917983819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 72 (v := 66116611199777676231755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 181 (v := 68477794441212498838603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 182 (v := 75561344165516966659147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 80 (v := 85006077131256257086539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 31 (v := 103895543062734837941323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 29 (v := 151119207891431290078283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 14 (v := 160563940857170580505675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 105 (v := 179453406788649161360459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 117 (v := 188898139754388451787851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 57 (v := 198342872720127742215243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 126 (v := 217232338651606323070027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 94 (v := 226677071617345613497419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 83 (v := 236121804583084903924811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 188 (v := 255011270514563484779595) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (608, [(11, 12)]), (704, [(5, 6)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1280, [(7, 8)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 3480439602643240011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3480439602643240011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3480439602643240011 keys moves eq walked)
end DeltaLeaf7x6
namespace DeltaLeaf7x7
def keys : List Nat := [3768669978794951755, 594064480337500603467, 1184360290696206255179, 2364951911413617558603, 3545543532131028862027, 7087318394283262772299, 8267910015000674075723, 9448501635718085379147, 10629093256435496682571, 11809684877152907985995, 12990276497870319289419, 16532051360022553199691, 17712642980739964503115, 28337967567196666233931, 29518559187914077537355, 30699150808631488840779, 31879742429348900144203, 35421517291501134054475, 37782700532935956661323, 38372996343294662313035, 40143883774370779268171, 44866250257240424481867, 47227433498675247088715, 49588616740110069695563, 54310983222979714909259, 66116899430153827943499, 68478082671588650550347, 73200449154458295764043, 75561632395893118370891, 76742224016610529674315, 85006365361632408798283, 86186956982349820101707, 103895831293110989653067, 105076422913828400956491, 151119496121807441790027, 152300087742524853093451, 160564229087546732217419, 161744820708264143520843, 179453695019025313072203, 180634286639742724375627, 188898427984764603499595, 198343160950503893926987, 217232626881982474781771, 226677359847721765209163, 227857951468439176512587, 236122092813461055636555, 237302684434178466939979, 255011558744939636491339, 256192150365657047794763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 125 (v := 3768669978794951755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 59 (v := 594064480337500603467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 108 (v := 1184360290696206255179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 44 (v := 2364951911413617558603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 153 (v := 3545543532131028862027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 57 (v := 7087318394283262772299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 64 (v := 8267910015000674075723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 75 (v := 9448501635718085379147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 32 (v := 10629093256435496682571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 45 (v := 11809684877152907985995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 188 (v := 12990276497870319289419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 94 (v := 16532051360022553199691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 34 (v := 17712642980739964503115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 101 (v := 28337967567196666233931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 73 (v := 29518559187914077537355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 72 (v := 30699150808631488840779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 136 (v := 31879742429348900144203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 153 (v := 35421517291501134054475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 140 (v := 37782700532935956661323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 24 (v := 38372996343294662313035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 29 (v := 40143883774370779268171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 60 (v := 44866250257240424481867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 176 (v := 47227433498675247088715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 99 (v := 49588616740110069695563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 35 (v := 54310983222979714909259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 85 (v := 66116899430153827943499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 191 (v := 68478082671588650550347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 145 (v := 73200449154458295764043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 8 (v := 75561632395893118370891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 44 (v := 76742224016610529674315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 90 (v := 85006365361632408798283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 159 (v := 86186956982349820101707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 40 (v := 103895831293110989653067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 75 (v := 105076422913828400956491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 51 (v := 151119496121807441790027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 99 (v := 152300087742524853093451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 35 (v := 160564229087546732217419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 143 (v := 161744820708264143520843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 125 (v := 179453695019025313072203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 59 (v := 180634286639742724375627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 133 (v := 188898427984764603499595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 73 (v := 198343160950503893926987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 139 (v := 217232626881982474781771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 111 (v := 226677359847721765209163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 151 (v := 227857951468439176512587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 93 (v := 236122092813461055636555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 101 (v := 237302684434178466939979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 5 (v := 255011558744939636491339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 91 (v := 256192150365657047794763) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(1, 3), (2, 5), (3, 6), (4, 6), (7, 10), (8, 11), (9, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6)]), (464, [(5, 6)]), (496, [(1, 5), (2, 6), (7, 10), (8, 11), (9, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (576, [(5, 6)]), (584, [(5, 6)]), (616, [(11, 12)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3344, [(7, 8)])]
theorem walked : RowMask.check 3768669978794951755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3768669978794951755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3768669978794951755 keys moves eq walked)
end DeltaLeaf7x7
