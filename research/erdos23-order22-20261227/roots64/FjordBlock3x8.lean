import Batch001
import Batch012
import Batch014
import Batch019
import Batch026
import Batch030
import Batch036
import Batch037
import Batch040
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch111
import Batch118
import Batch121
import Batch127
import Batch131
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
import Batch178
import Batch187
import Batch193
import Batch205
import Batch209
import Batch211
import Batch218
import Batch221
import Batch223
import Batch226
import Batch227
import Batch230
import Batch254
import Batch276
import Batch282
import Batch293
import Batch300
import Batch302
import Batch310
import Batch314
import Batch316
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x7
def keys : List Nat := [2019584473514935371, 592315394832220587083, 1182611205190926238795, 2363202825908337542219, 3543794446625748845643, 4724386067343160149067, 5314681877701865800779, 5904977688060571452491, 7085569308777982755915, 9446752550212805362763, 10627344170930216666187, 11807935791647627969611, 12988527412365039273035, 14169119033082450576459, 15349710653799861879883, 16530302274517273183307, 28336218481691386217547, 29516810102408797520971, 30697401723126208824395, 31877993343843620127819, 33058584964561031431243, 34239176585278442734667, 35419768205995854038091, 37780951447430676644939, 38371247257789382296651, 40142134688865499251787, 42503317930300321858635, 43093613740659027510347, 44864501171735144465483, 47225684413169967072331, 49586867654604789679179, 51948050896039612286027, 54309234137474434892875, 66115150344648547927115, 68476333586083370533963, 70837516827518193140811, 73198700068953015747659, 75559883310387838354507, 80282249793257483568203, 85004616276127128781899, 89726982758996773995595, 103894082207605709636683, 108616448690475354850379, 113338815173345000064075, 118061181656214645277771, 122783548139084290491467, 127505914621953935705163, 141673014070562871346251, 146395380553432516559947, 226675610762216485192779, 231397977245086130406475, 236120343727955775620171, 240842710210825420833867, 255009809659434356474955, 259732176142304001688651, 264454542625173646902347, 269176909108043292116043, 273899275590912937329739, 278621642073782582543435, 292788741522391518184523]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 138 (v := 2019584473514935371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 26 (v := 592315394832220587083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 33 (v := 1182611205190926238795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 114 (v := 2363202825908337542219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 121 (v := 3543794446625748845643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 9 (v := 4724386067343160149067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 70 (v := 5314681877701865800779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 68 (v := 5904977688060571452491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 140 (v := 7085569308777982755915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 105 (v := 9446752550212805362763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 178 (v := 10627344170930216666187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 128 (v := 11807935791647627969611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 165 (v := 12988527412365039273035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 152 (v := 14169119033082450576459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 166 (v := 15349710653799861879883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 56 (v := 16530302274517273183307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 161 (v := 28336218481691386217547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 41 (v := 29516810102408797520971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 191 (v := 30697401723126208824395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 117 (v := 31877993343843620127819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 163 (v := 33058584964561031431243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 134 (v := 34239176585278442734667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 124 (v := 35419768205995854038091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 1 (v := 37780951447430676644939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 190 (v := 38371247257789382296651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 151 (v := 40142134688865499251787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 10 (v := 42503317930300321858635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 120 (v := 43093613740659027510347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 23 (v := 44864501171735144465483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 68 (v := 47225684413169967072331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 39 (v := 49586867654604789679179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 10 (v := 51948050896039612286027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 8 (v := 54309234137474434892875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 24 (v := 66115150344648547927115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 153 (v := 68476333586083370533963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 38 (v := 70837516827518193140811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 120 (v := 73198700068953015747659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 54 (v := 75559883310387838354507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 72 (v := 80282249793257483568203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 15 (v := 85004616276127128781899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 5 (v := 89726982758996773995595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 173 (v := 103894082207605709636683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 99 (v := 108616448690475354850379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 109 (v := 113338815173345000064075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 5 (v := 118061181656214645277771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 6 (v := 122783548139084290491467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 124 (v := 127505914621953935705163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 98 (v := 141673014070562871346251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 182 (v := 146395380553432516559947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 159 (v := 226675610762216485192779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 186 (v := 231397977245086130406475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 18 (v := 236120343727955775620171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 39 (v := 240842710210825420833867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 138 (v := 255009809659434356474955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 157 (v := 259732176142304001688651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 123 (v := 264454542625173646902347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 121 (v := 269176909108043292116043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 95 (v := 273899275590912937329739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 34 (v := 278621642073782582543435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 3 (v := 292788741522391518184523) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (56, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (88, [(1, 3), (2, 4), (3, 5), (4, 6), (7, 10), (8, 11), (9, 12)]), (104, [(1, 3), (2, 5), (3, 4), (4, 6), (5, 6), (7, 10), (8, 11), (9, 12)]), (112, [(1, 4), (2, 5), (4, 6), (5, 6), (7, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (120, [(11, 12)]), (240, [(1, 4), (2, 5), (4, 6), (5, 6), (7, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (496, [(1, 4), (2, 5), (4, 6), (5, 6), (7, 10), (8, 11), (9, 12), (10, 12), (11, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (9, 11), (11, 12)]), (616, [(1, 3), (2, 5), (3, 4), (4, 6), (5, 6), (7, 10), (8, 11), (9, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2048, [(10, 11)]), (2112, [(10, 11)]), (2176, [(10, 11)]), (2240, [(10, 11)]), (2304, [(10, 11)]), (2368, [(10, 11)]), (2432, [(10, 11)]), (2496, [(10, 11)]), (2560, [(10, 11)]), (2624, [(10, 11)]), (2688, [(10, 11)]), (2752, [(10, 11)]), (2816, [(10, 11)]), (2880, [(10, 11)]), (2944, [(10, 11)]), (3008, [(10, 11)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2019584473514935371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2019584473514935371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2019584473514935371 keys moves eq walked)
end FjordLeaf3x7
namespace FjordLeaf3x8
def keys : List Nat := [2307814849666647115, 4724674297719311860811, 9447040780588957074507, 28336506712067537929291, 37781239677806828356683, 47225972643546118784075, 66115438575024699638859, 75560171540763990066251, 85004904506503280493643, 103894370437981861348427, 113339103403721151775819, 122783836369460442203211, 141673302300939023057995, 151118035266678313485387, 160562768232417603912779, 179452234163896184767563, 188896967129635475194955, 198341700095374765622347, 217231166026853346477131, 226675898992592636904523, 236120631958331927331915, 255010097889810508186699, 264454830855549798614091, 273899563821289089041483, 292789029752767669896267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 154 (v := 2307814849666647115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 22 (v := 4724674297719311860811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 120 (v := 9447040780588957074507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 174 (v := 28336506712067537929291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 14 (v := 37781239677806828356683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 78 (v := 47225972643546118784075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 32 (v := 66115438575024699638859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 67 (v := 75560171540763990066251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 26 (v := 85004904506503280493643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 183 (v := 103894370437981861348427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 119 (v := 113339103403721151775819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 13 (v := 122783836369460442203211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 103 (v := 141673302300939023057995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 86 (v := 151118035266678313485387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 85 (v := 160562768232417603912779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 9 (v := 179452234163896184767563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 11 (v := 188896967129635475194955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 170 (v := 198341700095374765622347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 89 (v := 217231166026853346477131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 172 (v := 226675898992592636904523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 29 (v := 236120631958331927331915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 148 (v := 255010097889810508186699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 133 (v := 264454830855549798614091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 102 (v := 273899563821289089041483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 8 (v := 292789029752767669896267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1088, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2307814849666647115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2307814849666647115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2307814849666647115 keys moves eq walked)
end FjordLeaf3x8
