import Batch008
import Batch009
import Batch012
import Batch017
import Batch023
import Batch024
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch076
import Batch084
import Batch116
import Batch120
import Batch121
import Batch124
import Batch126
import Batch130
import Batch132
import Batch134
import Batch135
import Batch150
import Batch152
import Batch168
import Batch173
import Batch181
import Batch184
import Batch236
import Batch237
import Batch241
import Batch243
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch268
import Batch271
import Batch285
import Batch287
import Batch288
import Batch289
import Batch291
import Batch292
import Batch293
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x30
def keys : List Nat := [28851325992631206987, 2390034567427453813835, 4751217808862276420683, 18918317257471212061771, 21279500498906034668619, 37807783188949792916555, 40168966430384615523403, 42530149671819438130251, 75586715051906954626123, 80309081534776599839819, 151144578777821278045259, 155866945260690923258955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 93 (v := 28851325992631206987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 154 (v := 2390034567427453813835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 65 (v := 4751217808862276420683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 68 (v := 18918317257471212061771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 93 (v := 21279500498906034668619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 111 (v := 37807783188949792916555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 90 (v := 40168966430384615523403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 69 (v := 42530149671819438130251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 175 (v := 75586715051906954626123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 163 (v := 80309081534776599839819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 143 (v := 151144578777821278045259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 1 (v := 155866945260690923258955) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(6, 7)]), (160, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (384, [(6, 7)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(6, 7)]), (672, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (768, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (800, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (896, [(6, 7)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (1152, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3072, [(0, 10), (1, 5), (2, 8), (3, 9), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (10, 12)]), (3136, [(0, 10), (1, 5), (2, 8), (3, 9), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (10, 12)]), (3200, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 28851325992631206987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28851325992631206987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28851325992631206987 keys moves eq walked)
end CedarLeaf1x30
namespace CedarLeaf1x31
def keys : List Nat := [29139556368782918731, 1209731177086194222155, 2390322797803605525579, 3570914418521016829003, 4751506039238428132427, 5932097659955839435851, 7112689280673250739275, 8293280901390662042699, 18918605487847363773515, 21279788729282186380363, 37808071419325944628299, 38988663040043355931723, 40169254660760767235147, 41349846281478178538571, 42530437902195589841995, 43711029522913001145419, 44891621143630412448843, 46072212764347823752267, 75587003282283106337867, 76767594903000517641291, 80309369765152751551563, 81489961385870162854987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 96 (v := 29139556368782918731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 3 (v := 1209731177086194222155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 157 (v := 2390322797803605525579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 52 (v := 3570914418521016829003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 67 (v := 4751506039238428132427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 21 (v := 5932097659955839435851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 96 (v := 7112689280673250739275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 35 (v := 8293280901390662042699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 71 (v := 18918605487847363773515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 96 (v := 21279788729282186380363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 114 (v := 37808071419325944628299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 187 (v := 38988663040043355931723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 93 (v := 40169254660760767235147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 5 (v := 41349846281478178538571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 71 (v := 42530437902195589841995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 99 (v := 43711029522913001145419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 120 (v := 44891621143630412448843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 98 (v := 46072212764347823752267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 177 (v := 75587003282283106337867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 130 (v := 76767594903000517641291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 165 (v := 80309369765152751551563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 91 (v := 81489961385870162854987) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(8, [(2, 3), (10, 11)]), (24, [(11, 12)]), (40, [(2, 3), (10, 11)]), (56, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (264, [(2, 3), (10, 11)]), (296, [(2, 3), (10, 11)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (520, [(2, 3), (10, 11)]), (536, [(11, 12)]), (552, [(2, 3), (10, 11)]), (568, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (768, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (776, [(2, 3), (10, 11)]), (800, [(0, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (808, [(2, 3), (10, 11)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1032, [(2, 3), (10, 11)]), (1048, [(11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2048, [(2, 3), (10, 11)]), (2064, [(2, 3), (10, 11)]), (2112, [(2, 3), (10, 11)]), (2128, [(2, 3), (10, 11)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2240, [(2, 3), (10, 11)]), (2256, [(2, 3), (10, 11)]), (3072, [(0, 10), (1, 5), (2, 8), (3, 9), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (10, 12)]), (3088, [(0, 10), (1, 5), (2, 8), (3, 9), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (10, 12)]), (3136, [(0, 10), (1, 5), (2, 8), (3, 9), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (10, 12)]), (3152, [(0, 10), (1, 5), (2, 8), (3, 9), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (10, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 29139556368782918731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29139556368782918731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29139556368782918731 keys moves eq walked)
end CedarLeaf1x31
namespace CedarLeaf1x32
def keys : List Nat := [36921776524879135819, 151152649228353525974091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 11 (v := 36921776524879135819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 56 (v := 151152649228353525974091) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36921776524879135819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36921776524879135819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36921776524879135819 keys moves eq walked)
end CedarLeaf1x32
namespace CedarLeaf1x33
def keys : List Nat := [37210006901030847563, 627505817259736499275, 1217801627618442150987, 2398393248335853454411, 3578984869053264757835, 4759576489770676061259, 5940168110488087364683, 7120759731205498668107, 8301351351922909971531, 18926675938379611702347, 21287859179814434309195, 37816141869858192557131, 38996733490575603860555, 40177325111293015163979, 41357916732010426467403, 42538508352727837770827, 43719099973445249074251, 44899691594162660377675, 46080283214880071681099, 56705607801336773411915, 59066791042771596018763, 151152937458729677685835, 152333529079447088989259, 153514120700164500292683, 154694712320881911596107, 155875303941599322899531, 157055895562316734202955, 158236487183034145506379, 159417078803751556809803, 170042403390208258540619, 172403586631643081147467, 188931869321686839395403, 190112460942404250698827, 191293052563121662002251, 192473644183839073305675, 193654235804556484609099, 194834827425273895912523, 196015419045991307215947, 197196010666708718519371, 207821335253165420250187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 19 (v := 37210006901030847563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 181 (v := 627505817259736499275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 23 (v := 1217801627618442150987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 2 (v := 2398393248335853454411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 67 (v := 3578984869053264757835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 114 (v := 4759576489770676061259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 37 (v := 5940168110488087364683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 122 (v := 7120759731205498668107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 45 (v := 8301351351922909971531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 107 (v := 18926675938379611702347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 110 (v := 21287859179814434309195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 173 (v := 37816141869858192557131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 6 (v := 38996733490575603860555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 123 (v := 40177325111293015163979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 10 (v := 41357916732010426467403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 105 (v := 42538508352727837770827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 106 (v := 43719099973445249074251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 136 (v := 44899691594162660377675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 100 (v := 46080283214880071681099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 50 (v := 56705607801336773411915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 148 (v := 59066791042771596018763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 64 (v := 151152937458729677685835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 71 (v := 152333529079447088989259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 186 (v := 153514120700164500292683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 99 (v := 154694712320881911596107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 19 (v := 155875303941599322899531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 160 (v := 157055895562316734202955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 58 (v := 158236487183034145506379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 40 (v := 159417078803751556809803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 82 (v := 170042403390208258540619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 70 (v := 172403586631643081147467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 181 (v := 188931869321686839395403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 151 (v := 190112460942404250698827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 170 (v := 191293052563121662002251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 74 (v := 192473644183839073305675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 109 (v := 193654235804556484609099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 43 (v := 194834827425273895912523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 153 (v := 196015419045991307215947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 4 (v := 197196010666708718519371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 100 (v := 207821335253165420250187) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (520, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (776, [(11, 12)]), (808, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2288, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2704, [(6, 7)]), (2720, [(6, 7)]), (2736, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2768, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2848, [(0, 10), (1, 5), (2, 8), (3, 9), (4, 8), (5, 11), (6, 12), (7, 10), (8, 11), (10, 11), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2912, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2944, [(6, 7)]), (2976, [(6, 7)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37210006901030847563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37210006901030847563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37210006901030847563 keys moves eq walked)
end CedarLeaf1x33
