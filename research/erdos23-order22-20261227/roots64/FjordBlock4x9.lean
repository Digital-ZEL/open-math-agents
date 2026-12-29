import Batch001
import Batch002
import Batch014
import Batch019
import Batch030
import Batch037
import Batch040
import Batch041
import Batch047
import Batch048
import Batch055
import Batch057
import Batch058
import Batch071
import Batch079
import Batch081
import Batch082
import Batch094
import Batch095
import Batch100
import Batch102
import Batch111
import Batch121
import Batch127
import Batch133
import Batch136
import Batch142
import Batch163
import Batch172
import Batch178
import Batch187
import Batch190
import Batch195
import Batch199
import Batch205
import Batch206
import Batch208
import Batch211
import Batch221
import Batch230
import Batch231
import Batch242
import Batch254
import Batch259
import Batch265
import Batch270
import Batch276
import Batch278
import Batch282
import Batch288
import Batch293
import Batch294
import Batch296
import Batch302
import Batch303
import Batch314
import Batch317
import Batch320
import Batch322
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x7
def keys : List Nat := [2307128615881868363, 4724673611485527082059, 9447040094355172295755, 18891773060094462723147, 28336506025833753150539, 37781238991573043577931, 47225971957312334005323, 75560170854530205287499, 85004903820269495714891, 94449636786008786142283, 103894369751748076569675, 113339102717487366997067, 122783835683226657424459, 151118034580444528706635, 160562767546183819134027, 170007500511923109561419, 179452233477662399988811, 188896966443401690416203, 198341699409140980843595, 226675898306358852125771, 236120631272098142553163, 245565364237837432980555, 255010097203576723407947, 264454830169316013835339, 273899563135055304262731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 148 (v := 2307128615881868363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 17 (v := 4724673611485527082059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 114 (v := 9447040094355172295755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 107 (v := 18891773060094462723147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 169 (v := 28336506025833753150539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 8 (v := 37781238991573043577931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 73 (v := 47225971957312334005323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 63 (v := 75560170854530205287499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 22 (v := 85004903820269495714891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 137 (v := 94449636786008786142283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 180 (v := 103894369751748076569675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 113 (v := 113339102717487366997067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 8 (v := 122783835683226657424459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 80 (v := 151118034580444528706635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 79 (v := 160562767546183819134027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 36 (v := 170007500511923109561419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 4 (v := 179452233477662399988811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 5 (v := 188896966443401690416203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 165 (v := 198341699409140980843595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 168 (v := 226675898306358852125771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 25 (v := 236120631272098142553163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 36 (v := 245565364237837432980555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 145 (v := 255010097203576723407947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 127 (v := 264454830169316013835339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 97 (v := 273899563135055304262731) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 2307128615881868363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2307128615881868363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2307128615881868363 keys moves eq walked)
end FjordLeaf4x7
namespace FjordLeaf4x8
def keys : List Nat := [2883589368185291851, 1183475210085596595275, 2364066830803007898699, 4725250072237830505547, 5905841692955241808971, 7086433313672653112395, 9447616555107475719243, 10628208175824887022667, 11808799796542298326091, 18892349520846766146635, 20072941141564177450059, 21253532762281588753483, 28337082486586056574027, 29517674107303467877451, 30698265728020879180875, 37781815452325347001419, 40142998693760169608267, 42504181935194992215115, 44865365176629814821963, 47226548418064637428811, 49587731659499460035659, 75560747315282508710987, 76741338935999920014411, 80283113798152153924683, 85005480281021799138379, 86186071901739210441803, 94450213246761089565771, 95630804867478500869195, 103894946212500379993163, 105075537833217791296587, 113339679178239670420555, 122784412143978960847947, 151118611041196832130123, 153479794282631654736971, 160563344006936122557515, 162924527248370945164363, 170008076972675412984907, 172369260214110235591755, 179452809938414703412299, 181813993179849526019147, 188897542904153993839691, 191258726145588816446539, 198342275869893284267083, 200703459111328106873931, 226676474767111155549259, 236121207732850445976651, 245565940698589736404043, 255010673664329026831435, 264455406630068317258827, 273900139595807607686219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 18 (v := 2883589368185291851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 53 (v := 1183475210085596595275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 130 (v := 2364066830803007898699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 70 (v := 4725250072237830505547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 85 (v := 5905841692955241808971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 154 (v := 7086433313672653112395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 171 (v := 9447616555107475719243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 0 (v := 10628208175824887022667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 143 (v := 11808799796542298326091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 148 (v := 18892349520846766146635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 45 (v := 20072941141564177450059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 167 (v := 21253532762281588753483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 21 (v := 28337082486586056574027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 52 (v := 29517674107303467877451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 11 (v := 30698265728020879180875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 57 (v := 37781815452325347001419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 161 (v := 40142998693760169608267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 21 (v := 42504181935194992215115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 31 (v := 44865365176629814821963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 108 (v := 47226548418064637428811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 49 (v := 49587731659499460035659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 109 (v := 75560747315282508710987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 11 (v := 76741338935999920014411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 87 (v := 80283113798152153924683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 43 (v := 85005480281021799138379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 151 (v := 86186071901739210441803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 161 (v := 94450213246761089565771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 183 (v := 95630804867478500869195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 5 (v := 103894946212500379993163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 69 (v := 105075537833217791296587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 148 (v := 113339679178239670420555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 23 (v := 122784412143978960847947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 141 (v := 151118611041196832130123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 49 (v := 153479794282631654736971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 134 (v := 160563344006936122557515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 119 (v := 162924527248370945164363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 77 (v := 170008076972675412984907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 131 (v := 172369260214110235591755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 47 (v := 179452809938414703412299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 163 (v := 181813993179849526019147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 53 (v := 188897542904153993839691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 31 (v := 191258726145588816446539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 7 (v := 198342275869893284267083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 22 (v := 200703459111328106873931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 21 (v := 226676474767111155549259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 46 (v := 236121207732850445976651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 59 (v := 245565940698589736404043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 162 (v := 255010673664329026831435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 161 (v := 264455406630068317258827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 112 (v := 273900139595807607686219) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (464, [(11, 12)]), (480, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1104, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(11, 12)]), (1600, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 2883589368185291851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2883589368185291851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2883589368185291851 keys moves eq walked)
end FjordLeaf4x8
namespace FjordLeaf4x9
def keys : List Nat := [3460050120488715339, 2364643291555311322187, 4725826532990133929035, 7087009774424956535883, 9448193015859779142731, 11809376257294601749579, 18892925981599069570123, 21254109223033892176971, 28337658947338359997515, 30698842188773182604363, 37782391913077650424907, 40143575154512473031755, 42504758395947295638603, 47227124878816940852299, 49588308120251763459147, 75561323776034812134475, 80283690258904457348171, 85006056741774102561867, 94450789707513392989259, 103895522673252683416651, 113340255638991973844043, 122784988604731264271435, 151119187501949135553611, 160563920467688425981003, 170008653433427716408395, 179453386399167006835787, 188898119364906297263179, 198342852330645587690571, 226677051227863458972747, 236121784193602749400139, 245566517159342039827531, 255011250125081330254923, 264455983090820620682315, 273900716056559911109707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 73 (v := 3460050120488715339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 185 (v := 2364643291555311322187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 117 (v := 4725826532990133929035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 13 (v := 7087009774424956535883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 27 (v := 9448193015859779142731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 0 (v := 11809376257294601749579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 184 (v := 18892925981599069570123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 3 (v := 21254109223033892176971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 61 (v := 28337658947338359997515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 42 (v := 30698842188773182604363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 99 (v := 37782391913077650424907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 191 (v := 40143575154512473031755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 60 (v := 42504758395947295638603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 141 (v := 47227124878816940852299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 74 (v := 49588308120251763459147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 158 (v := 75561323776034812134475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 132 (v := 80283690258904457348171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 69 (v := 85006056741774102561867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 182 (v := 94450789707513392989259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 25 (v := 103895522673252683416651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 178 (v := 113340255638991973844043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 39 (v := 122784988604731264271435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 0 (v := 151119187501949135553611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 180 (v := 160563920467688425981003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 112 (v := 170008653433427716408395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 85 (v := 179453386399167006835787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 93 (v := 188898119364906297263179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 38 (v := 198342852330645587690571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 70 (v := 226677051227863458972747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 72 (v := 236121784193602749400139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 80 (v := 245566517159342039827531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 182 (v := 255011250125081330254923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 191 (v := 264455983090820620682315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 128 (v := 273900716056559911109707) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(11, 12)]), (448, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1600, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 3460050120488715339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3460050120488715339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3460050120488715339 keys moves eq walked)
end FjordLeaf4x9
