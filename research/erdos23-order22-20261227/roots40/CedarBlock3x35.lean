import Batch010
import Batch017
import Batch024
import Batch028
import Batch035
import Batch039
import Batch044
import Batch053
import Batch061
import Batch077
import Batch085
import Batch117
import Batch118
import Batch125
import Batch131
import Batch134
import Batch170
import Batch174
import Batch176
import Batch177
import Batch182
import Batch184
import Batch186
import Batch199
import Batch201
import Batch215
import Batch217
import Batch220
import Batch238
import Batch244
import Batch249
import Batch252
import Batch286
import Batch287
import Batch289
import Batch291
import Batch292
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x32
def keys : List Nat := [46121673298048123979, 18935587604776628978763, 37825053536255209833547, 75603985399212371543115, 94493451330690952397899, 113382917262169533252683, 151161849125126694962251, 188940780988083856671819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 70 (v := 46121673298048123979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 110 (v := 18935587604776628978763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 172 (v := 37825053536255209833547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 71 (v := 75603985399212371543115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 51 (v := 94493451330690952397899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 139 (v := 113382917262169533252683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 108 (v := 151161849125126694962251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 171 (v := 188940780988083856671819) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46121673298048123979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46121673298048123979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46121673298048123979 keys moves eq walked)
end CedarLeaf3x32
namespace CedarLeaf3x33
def keys : List Nat := [46698134050351547467, 1227289754767762850891, 2407881375485174154315, 4769064616919996761163, 7130247858354819368011, 18936164065528932402251, 21297347306963755009099, 37825629997007513257035, 40186813238442335863883, 42547996479877158470731, 44909179721311981077579, 75604561859964674966603, 76785153480682086270027, 77965745101399497573451, 80326928342834320180299, 82688111584269142787147, 94494027791443255821387, 96855211032878078428235, 113383493722921836676171, 115744676964356659283019, 118105860205791481889867, 120467043447226304496715, 151162425585878998385739, 153523608827313820992587, 155884792068748643599435, 158245975310183466206283, 188941357448836160095307, 191302540690270982702155, 193663723931705805309003, 196024907173140627915851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 92 (v := 46698134050351547467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 141 (v := 1227289754767762850891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 160 (v := 2407881375485174154315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 113 (v := 4769064616919996761163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 38 (v := 7130247858354819368011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 130 (v := 18936164065528932402251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 1 (v := 21297347306963755009099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 190 (v := 37825629997007513257035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 1 (v := 40186813238442335863883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 31 (v := 42547996479877158470731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 183 (v := 44909179721311981077579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 83 (v := 75604561859964674966603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 31 (v := 76785153480682086270027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 130 (v := 77965745101399497573451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 149 (v := 80326928342834320180299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 39 (v := 82688111584269142787147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 63 (v := 94494027791443255821387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 177 (v := 96855211032878078428235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 149 (v := 113383493722921836676171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 64 (v := 115744676964356659283019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 21 (v := 118105860205791481889867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 127 (v := 120467043447226304496715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 130 (v := 151162425585878998385739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 87 (v := 153523608827313820992587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 108 (v := 155884792068748643599435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 99 (v := 158245975310183466206283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 188 (v := 188941357448836160095307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 32 (v := 191302540690270982702155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 171 (v := 193663723931705805309003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 175 (v := 196024907173140627915851) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (144, [(11, 12)]), (160, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(11, 12)]), (272, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (304, [(11, 12)]), (320, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (336, [(11, 12)]), (352, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1296, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1360, [(11, 12)]), (1376, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1392, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2272, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)])]
theorem walked : RowMask.check 46698134050351547467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46698134050351547467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46698134050351547467 keys moves eq walked)
end CedarLeaf3x33
namespace CedarLeaf3x34
def keys : List Nat := [47274594802654970955, 2408457836237477577803, 4769641077672300184651, 18936740526281235825739, 21297923767716058432587, 37826206457759816680523, 40187389699194639287371, 42548572940629461894219, 75605138320716978390091, 77966321562151800996939, 80327504803586623603787, 94494604252195559244875, 96855787493630381851723, 113384070183674140099659, 115745253425108962706507, 118106436666543785313355, 151163002046631301809227, 155885368529500947022923, 188941933909588463518795, 193664300392458108732491]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 103 (v := 47274594802654970955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 171 (v := 2408457836237477577803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 122 (v := 4769641077672300184651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 139 (v := 18936740526281235825739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 8 (v := 21297923767716058432587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 7 (v := 37826206457759816680523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 7 (v := 40187389699194639287371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 38 (v := 42548572940629461894219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 89 (v := 75605138320716978390091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 134 (v := 77966321562151800996939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 154 (v := 80327504803586623603787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 68 (v := 94494604252195559244875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 181 (v := 96855787493630381851723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 155 (v := 113384070183674140099659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 66 (v := 115745253425108962706507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 25 (v := 118106436666543785313355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 140 (v := 151163002046631301809227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 117 (v := 155885368529500947022923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 5 (v := 188941933909588463518795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 178 (v := 193664300392458108732491) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (160, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(11, 12)]), (320, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1344, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1376, [(11, 12)]), (1632, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)])]
theorem walked : RowMask.check 47274594802654970955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47274594802654970955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47274594802654970955 keys moves eq walked)
end CedarLeaf3x34
namespace CedarLeaf3x35
def keys : List Nat := [47851055554958394443, 1228442676272369697867, 2409034296989781001291, 3589625917707192304715, 4770217538424603608139, 5950809159142014911563, 7131400779859426214987, 9492584021294248821835, 11853767262729071428683, 18937316987033539249227, 21298500228468361856075, 37826782918512120104011, 40187966159946942710859, 42549149401381765317707, 44910332642816587924555, 75605714781469281813579, 76786306402186693117003, 77966898022904104420427, 79147489643621515723851, 80328081264338927027275, 81508672885056338330699, 82689264505773749634123, 94495180712947862668363, 96856363954382685275211, 113384646644426443523147, 115745829885861266129995, 118107013127296088736843, 120468196368730911343691, 151163578507383605232715, 155885944990253250446411, 188942510370340766942283, 193664876853210412155979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 114 (v := 47851055554958394443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 152 (v := 1228442676272369697867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 180 (v := 2409034296989781001291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 104 (v := 3589625917707192304715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 131 (v := 4770217538424603608139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 103 (v := 5950809159142014911563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 46 (v := 7131400779859426214987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 88 (v := 9492584021294248821835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 56 (v := 11853767262729071428683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 149 (v := 18937316987033539249227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 16 (v := 21298500228468361856075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 13 (v := 37826782918512120104011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 11 (v := 40187966159946942710859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 43 (v := 42549149401381765317707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 186 (v := 44910332642816587924555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 94 (v := 75605714781469281813579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 37 (v := 76786306402186693117003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 138 (v := 77966898022904104420427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 67 (v := 79147489643621515723851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 158 (v := 80328081264338927027275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 139 (v := 81508672885056338330699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 41 (v := 82689264505773749634123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 74 (v := 94495180712947862668363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 186 (v := 96856363954382685275211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 159 (v := 113384646644426443523147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 68 (v := 115745829885861266129995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 27 (v := 118107013127296088736843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 128 (v := 120468196368730911343691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 150 (v := 151163578507383605232715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 126 (v := 155885944990253250446411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 10 (v := 188942510370340766942283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 182 (v := 193664876853210412155979) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(11, 12)]), (272, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (304, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (320, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (336, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (352, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(11, 12)]), (1136, [(11, 12)]), (1296, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (1328, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (1344, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1360, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1376, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1392, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)])]
theorem walked : RowMask.check 47851055554958394443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47851055554958394443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47851055554958394443 keys moves eq walked)
end CedarLeaf3x35
