import Batch000
import Batch011
import Batch013
import Batch018
import Batch039
import Batch046
import Batch056
import Batch067
import Batch093
import Batch101
import Batch108
import Batch109
import Batch121
import Batch132
import Batch135
import Batch141
import Batch146
import Batch155
import Batch158
import Batch161
import Batch210
import Batch216
import Batch220
import Batch223
import Batch224
import Batch226
import Batch227
import Batch228
import Batch229
import Batch240
import Batch241
import Batch250
import Batch253
import Batch259
import Batch263
import Batch275
import Batch278
import Batch280
import Batch287
import Batch292
import Batch293
import Batch295
import Batch297
import Batch300
import Batch301
import Batch321
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x0
def keys : List Nat := [775571801932875, 151115728227400448771147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 4 (v := 775571801932875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 130 (v := 151115728227400448771147) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 775571801932875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 775571801932875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 775571801932875 keys moves eq walked)
end CedarLeaf5x0
namespace CedarLeaf5x1
def keys : List Nat := [289005947953644619, 590584816306659296331, 1180880626665364948043, 2361472247382776251467, 7083838730252421465163, 9445021971687244072011, 11806205213122066678859, 16528571695991711892555, 28334487903165824926795, 30695671144600647533643, 35418037627470292747339, 37779220868905115354187, 40140404110339937961035, 44862770593209583174731, 47223953834644405781579, 49585137076079228388427, 54307503558948873602123, 66113419766122986636363, 68474603007557809243211, 73196969490427454456907, 113337084594819438773323, 115698267836254261380171, 120420634319123906593867, 122781817560558729200715, 125143000801993551807563, 129865367284863197021259, 141671283492037310055499, 144032466733472132662347, 151116016457776600482891, 152296608078494011786315, 153477199699211423089739, 158199566182081068303435, 160560749423515890910283, 162921932664950713517131, 167644299147820358730827, 179450215354994471765067, 181811398596429294371915, 186533765079298939585611, 188894948320733762192459, 191256131562168584799307, 195978498045038230013003, 198339681286473052619851, 200700864527907875226699, 205423231010777520440395, 217229147217951633474635, 219590330459386456081483, 224312696942256101295179, 264452812046648085611595, 266813995288082908218443, 271536361770952553432139, 273897545012387376038987, 276258728253822198645835, 280981094736691843859531, 292787010943865956893771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 69 (v := 289005947953644619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 153 (v := 590584816306659296331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 33 (v := 1180880626665364948043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 73 (v := 2361472247382776251467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 170 (v := 7083838730252421465163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 83 (v := 9445021971687244072011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 177 (v := 11806205213122066678859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 140 (v := 16528571695991711892555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 167 (v := 28334487903165824926795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 83 (v := 30695671144600647533643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 49 (v := 35418037627470292747339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 170 (v := 37779220868905115354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 44 (v := 40140404110339937961035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 119 (v := 44862770593209583174731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 104 (v := 47223953834644405781579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 145 (v := 49585137076079228388427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 149 (v := 54307503558948873602123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 140 (v := 66113419766122986636363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 109 (v := 68474603007557809243211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 83 (v := 73196969490427454456907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 166 (v := 113337084594819438773323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 161 (v := 115698267836254261380171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 95 (v := 120420634319123906593867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 135 (v := 122781817560558729200715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 50 (v := 125143000801993551807563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 79 (v := 129865367284863197021259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 57 (v := 141671283492037310055499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 124 (v := 144032466733472132662347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 7 (v := 151116016457776600482891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 0 (v := 152296608078494011786315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 123 (v := 153477199699211423089739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 186 (v := 158199566182081068303435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 54 (v := 160560749423515890910283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 31 (v := 162921932664950713517131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 63 (v := 167644299147820358730827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 8 (v := 179450215354994471765067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 97 (v := 181811398596429294371915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 105 (v := 186533765079298939585611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 173 (v := 188894948320733762192459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 159 (v := 191256131562168584799307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 47 (v := 195978498045038230013003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 8 (v := 198339681286473052619851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 161 (v := 200700864527907875226699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 48 (v := 205423231010777520440395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 9 (v := 217229147217951633474635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 189 (v := 219590330459386456081483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 119 (v := 224312696942256101295179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 189 (v := 264452812046648085611595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 13 (v := 266813995288082908218443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 28 (v := 271536361770952553432139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 33 (v := 273897545012387376038987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 190 (v := 276258728253822198645835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 39 (v := 280981094736691843859531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 154 (v := 292787010943865956893771) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 9), (8, 10), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(11, 12)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 9), (8, 10), (11, 12)]), (120, [(11, 12)]), (144, [(3, 4), (7, 9), (8, 10), (11, 12)]), (176, [(3, 4), (7, 9), (8, 10), (11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 9), (8, 10), (11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (400, [(3, 4), (7, 9), (8, 10), (11, 12)]), (432, [(3, 4), (7, 9), (8, 10), (11, 12)]), (448, [(5, 6)]), (464, [(5, 6)]), (496, [(3, 4), (7, 9), (8, 10), (11, 12)]), (520, [(11, 12)]), (552, [(11, 12)]), (576, [(5, 6)]), (584, [(11, 12)]), (616, [(11, 12)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1032, [(11, 12)]), (1056, [(9, 10)]), (1064, [(11, 12)]), (1088, [(9, 10)]), (1096, [(11, 12)]), (1120, [(9, 10)]), (1128, [(11, 12)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1544, [(11, 12)]), (1576, [(11, 12)]), (1600, [(5, 6)]), (1608, [(11, 12)]), (1640, [(11, 12)]), (1728, [(5, 6)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (1984, [(5, 6)]), (2016, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 10), (8, 12), (9, 12), (10, 12), (11, 12)]), (2096, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2160, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2192, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2224, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2288, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2448, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2480, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2496, [(5, 6)]), (2512, [(5, 6)]), (2544, [(3, 4), (7, 9), (8, 10), (11, 12)]), (2624, [(5, 6)]), (2752, [(5, 6)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3008, [(5, 6)]), (3072, [(9, 10)]), (3104, [(9, 10)]), (3136, [(9, 10)]), (3168, [(9, 10)]), (3200, [(9, 10)]), (3232, [(9, 10)]), (3264, [(9, 10)]), (3296, [(9, 10)]), (3328, [(9, 10)]), (3360, [(9, 10)]), (3392, [(9, 10)]), (3424, [(9, 10)]), (3456, [(9, 10)]), (3488, [(9, 10)]), (3520, [(9, 10)]), (3552, [(9, 10)]), (3648, [(5, 6)]), (3776, [(5, 6)]), (3840, [(7, 8)]), (3872, [(7, 8)]), (3904, [(7, 8)]), (3936, [(7, 8)]), (4000, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12), (11, 12)]), (4032, [(5, 6)])]
theorem walked : RowMask.check 289005947953644619 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 289005947953644619) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 289005947953644619 keys moves eq walked)
end CedarLeaf5x1
