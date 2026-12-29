import Batch005
import Batch015
import Batch021
import Batch027
import Batch032
import Batch038
import Batch049
import Batch050
import Batch055
import Batch059
import Batch064
import Batch067
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch096
import Batch100
import Batch102
import Batch113
import Batch114
import Batch128
import Batch149
import Batch153
import Batch166
import Batch173
import Batch175
import Batch177
import Batch180
import Batch184
import Batch197
import Batch200
import Batch201
import Batch203
import Batch204
import Batch213
import Batch218
import Batch224
import Batch225
import Batch233
import Batch243
import Batch247
import Batch255
import Batch256
import Batch260
import Batch262
import Batch284
import Batch305
import Batch309
import Batch311
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x17
def keys : List Nat := [10957552014376502347, 1191549172731787805771, 3552732414166610412619, 4733324034884021716043, 5913915655601433019467, 9455690517753666929739, 10636282138471078233163, 14178057000623312143435, 15358648621340723446859, 18900423483492957357131, 20081015104210368660555, 22442198345645191267403, 23622789966362602570827, 24803381587080013874251, 28345156449232247784523, 29525748069949659087947, 37789889414971538211915, 42512255897841183425611, 56679355346450119066699, 61401721829319764280395, 75568821277928699921483, 76749412898646111224907, 79110596140080933831755, 80291187760798345135179, 81471779381515756438603, 94458287209407280776267, 95638878830124692079691, 99180653692276925989963, 100361245312994337293387, 113347753140885861631051, 118070119623755506844747, 132237219072364442485835, 136959585555234087699531, 151126685003843023340619, 155849051486712668554315, 160571417969582313768011, 165293784452451958981707, 226684548729757346759755, 231406915212626991973451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 15 (v := 10957552014376502347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 146 (v := 1191549172731787805771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 106 (v := 3552732414166610412619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 55 (v := 4733324034884021716043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 72 (v := 5913915655601433019467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 163 (v := 9455690517753666929739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 145 (v := 10636282138471078233163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 154 (v := 14178057000623312143435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 42 (v := 15358648621340723446859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 43 (v := 18900423483492957357131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 23 (v := 20081015104210368660555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 173 (v := 22442198345645191267403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 86 (v := 23622789966362602570827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 25 (v := 24803381587080013874251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 101 (v := 28345156449232247784523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 130 (v := 29525748069949659087947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 163 (v := 37789889414971538211915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 150 (v := 42512255897841183425611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 35 (v := 56679355346450119066699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 160 (v := 61401721829319764280395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 7 (v := 75568821277928699921483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 0 (v := 76749412898646111224907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 27 (v := 79110596140080933831755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 20 (v := 80291187760798345135179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 18 (v := 81471779381515756438603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 32 (v := 94458287209407280776267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 58 (v := 95638878830124692079691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 76 (v := 99180653692276925989963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 161 (v := 100361245312994337293387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 82 (v := 113347753140885861631051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 188 (v := 118070119623755506844747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 165 (v := 132237219072364442485835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 162 (v := 136959585555234087699531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 111 (v := 151126685003843023340619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 185 (v := 155849051486712668554315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 157 (v := 160571417969582313768011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 56 (v := 165293784452451958981707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 98 (v := 226684548729757346759755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 159 (v := 231406915212626991973451) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1312, [(4, 5)]), (1328, [(11, 12)]), (1376, [(4, 5)]), (1392, [(11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3648, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 10957552014376502347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10957552014376502347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10957552014376502347 keys moves eq walked)
end DeltaLeaf3x17
namespace DeltaLeaf3x18
def keys : List Nat := [11534012766679925835, 9456266978505970353227, 18900999944245260780619, 28345732909984551208011, 37790465875723841635403, 56679931807202422490187, 75569397738681003344971, 94458863670159584199755, 113348329601638165054539, 132237795533116745909323, 151127261464595326764107, 160571994430334617191499, 188906193327552488473675, 226685125190509650183243, 264464057053466811892811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 42 (v := 11534012766679925835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 184 (v := 9456266978505970353227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 60 (v := 18900999944245260780619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 112 (v := 28345732909984551208011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 186 (v := 37790465875723841635403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 40 (v := 56679931807202422490187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 28 (v := 75569397738681003344971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 46 (v := 94458863670159584199755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 99 (v := 113348329601638165054539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 167 (v := 132237795533116745909323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 136 (v := 151127261464595326764107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 177 (v := 160571994430334617191499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 157 (v := 188906193327552488473675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 119 (v := 226685125190509650183243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 68 (v := 264464057053466811892811) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (832, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1856, [(11, 12)])]
theorem walked : RowMask.check 11534012766679925835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11534012766679925835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11534012766679925835 keys moves eq walked)
end DeltaLeaf3x18
namespace DeltaLeaf3x19
def keys : List Nat := [12110473518983349323, 1192702094236394652747, 2373293714953805956171, 9456843439258273776715, 10637435059975685080139, 11818026680693096383563, 18901576404997564204107, 20082168025714975507531, 21262759646432386810955, 28346309370736854631499, 29526900991454265934923, 30707492612171677238347, 37791042336476145058891, 56680508267954725913675, 75569974199433306768459, 76750565820150718071883, 77931157440868129375307, 94459440130911887623243, 95640031751629298926667, 96820623372346710230091, 113348906062390468478027, 132238371993869049332811, 151127837925347630187595, 153489021166782452794443, 160572570891086920614987, 162933754132521743221835, 188906769788304791897163, 226685701651261953606731, 229046884892696776213579, 264464633514219115316299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 75 (v := 12110473518983349323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 167 (v := 1192702094236394652747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 181 (v := 2373293714953805956171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 22 (v := 9456843439258273776715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 153 (v := 10637435059975685080139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 60 (v := 11818026680693096383563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 83 (v := 18901576404997564204107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 36 (v := 20082168025714975507531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 97 (v := 21262759646432386810955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 131 (v := 28346309370736854631499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 134 (v := 29526900991454265934923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 185 (v := 30707492612171677238347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 25 (v := 37791042336476145058891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 50 (v := 56680508267954725913675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 56 (v := 75569974199433306768459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 17 (v := 76750565820150718071883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 113 (v := 77931157440868129375307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 63 (v := 94459440130911887623243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 66 (v := 95640031751629298926667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 97 (v := 96820623372346710230091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 122 (v := 113348906062390468478027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 170 (v := 132238371993869049332811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 169 (v := 151127837925347630187595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 35 (v := 153489021166782452794443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 14 (v := 160572570891086920614987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 19 (v := 162933754132521743221835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 188 (v := 188906769788304791897163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 147 (v := 226685701651261953606731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 132 (v := 229046884892696776213579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 90 (v := 264464633514219115316299) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1072, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(11, 12)]), (1376, [(4, 5), (11, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 12110473518983349323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12110473518983349323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12110473518983349323 keys moves eq walked)
end DeltaLeaf3x19
