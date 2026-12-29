import Batch000
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch036
import Batch044
import Batch046
import Batch054
import Batch061
import Batch062
import Batch063
import Batch066
import Batch069
import Batch070
import Batch078
import Batch085
import Batch086
import Batch090
import Batch093
import Batch094
import Batch099
import Batch104
import Batch109
import Batch110
import Batch126
import Batch147
import Batch153
import Batch162
import Batch171
import Batch176
import Batch177
import Batch183
import Batch186
import Batch195
import Batch199
import Batch202
import Batch204
import Batch205
import Batch210
import Batch211
import Batch217
import Batch224
import Batch225
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch249
import Batch252
import Batch253
import Batch258
import Batch260
import Batch261
import Batch263
import Batch264
import Batch269
import Batch271
import Batch272
import Batch273
import Batch274
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch289
import Batch297
import Batch299
import Batch301
import Batch308
import Batch309
import Batch310
import Batch312
import Batch313
import Batch316
import Batch318
import Batch319
import Batch320
import Batch322
import Batch325
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x0
def keys : List Nat := [4797720611456075, 151115732249549258294347]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 17 (v := 4797720611456075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 144 (v := 151115732249549258294347) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4797720611456075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4797720611456075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4797720611456075 keys moves eq walked)
end DeltaLeaf3x0
namespace DeltaLeaf3x1
def keys : List Nat := [293028096763167819, 1180884648814174471243, 3542067890248997078091, 4722659510966408381515, 5903251131683819684939, 8264434373118642291787, 9445025993836053595211, 10625617614553464898635, 12986800855988287505483, 14167392476705698808907, 15347984097423110112331, 17709167338857932719179, 18889758959575344022603, 20070350580292755326027, 22431533821727577932875, 23612125442444989236299, 24792717063162400539723, 27153900304597223146571, 28334491925314634449995, 29515083546032045753419, 31876266787466868360267, 37779224891053924877387, 42501591373923570091083, 56668690822532505732171, 61391057305402150945867, 75558156754011086586955, 76738748374728497890379, 79099931616163320497227, 80280523236880731800651, 81461114857598143104075, 83822298099032965710923, 94447622685489667441739, 95628214306207078745163, 97989397547641901352011, 99169989168359312655435, 100350580789076723958859, 102711764030511546565707, 113337088616968248296523, 118059455099837893510219, 132226554548446829151307, 136948921031316474365003, 151116020479925410006091, 152296612100642821309515, 154657795342077643916363, 155838386962795055219787, 157018978583512466523211, 159380161824947289130059, 160560753445664700433483, 161741345066382111736907, 164102528307816934343755, 165283119928534345647179, 166463711549251756950603, 168824894790686579557451, 170005486411403990860875, 171186078032121402164299, 173547261273556224771147, 174727852894273636074571, 175908444514991047377995, 178269627756425869984843, 179450219377143281288267, 180630810997860692591691, 182991994239295515198539, 188894952342882571715659, 193617318825752216929355, 207784418274361152570443, 212506784757230797784139, 226673884205839733425227, 227854475826557144728651, 230215659067991967335499, 231396250688709378638923, 232576842309426789942347, 234938025550861612549195, 245563350137318314280011, 246743941758035725583435, 249105124999470548190283, 250285716620187959493707, 251466308240905370797131, 264452816068796895134795, 283342282000275475989579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 78 (v := 293028096763167819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 42 (v := 1180884648814174471243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 1 (v := 3542067890248997078091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 161 (v := 4722659510966408381515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 151 (v := 5903251131683819684939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 164 (v := 8264434373118642291787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 92 (v := 9445025993836053595211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 105 (v := 10625617614553464898635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 121 (v := 12986800855988287505483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 190 (v := 14167392476705698808907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 111 (v := 15347984097423110112331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 173 (v := 17709167338857932719179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 110 (v := 18889758959575344022603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 158 (v := 20070350580292755326027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 67 (v := 22431533821727577932875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 59 (v := 23612125442444989236299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 83 (v := 24792717063162400539723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 92 (v := 27153900304597223146571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 175 (v := 28334491925314634449995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 180 (v := 29515083546032045753419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 84 (v := 31876266787466868360267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 178 (v := 37779224891053924877387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 22 (v := 42501591373923570091083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 172 (v := 56668690822532505732171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 12 (v := 61391057305402150945867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 42 (v := 75558156754011086586955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 117 (v := 76738748374728497890379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 178 (v := 79099931616163320497227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 82 (v := 80280523236880731800651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 52 (v := 81461114857598143104075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 57 (v := 83822298099032965710923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 29 (v := 94447622685489667441739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 145 (v := 95628214306207078745163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 4 (v := 97989397547641901352011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 31 (v := 99169989168359312655435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 99 (v := 100350580789076723958859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 89 (v := 102711764030511546565707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 174 (v := 113337088616968248296523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 91 (v := 118059455099837893510219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 92 (v := 132226554548446829151307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 111 (v := 136948921031316474365003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 16 (v := 151116020479925410006091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 9 (v := 152296612100642821309515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 164 (v := 154657795342077643916363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 137 (v := 155838386962795055219787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 187 (v := 157018978583512466523211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 143 (v := 159380161824947289130059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 63 (v := 160560753445664700433483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 93 (v := 161741345066382111736907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 175 (v := 164102528307816934343755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 51 (v := 165283119928534345647179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 1 (v := 166463711549251756950603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 3 (v := 168824894790686579557451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 42 (v := 170005486411403990860875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 139 (v := 171186078032121402164299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 129 (v := 173547261273556224771147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 177 (v := 174727852894273636074571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 183 (v := 175908444514991047377995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 178 (v := 178269627756425869984843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 16 (v := 179450219377143281288267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 25 (v := 180630810997860692591691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 65 (v := 182991994239295515198539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 181 (v := 188894952342882571715659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 86 (v := 193617318825752216929355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 86 (v := 207784418274361152570443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 66 (v := 212506784757230797784139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 149 (v := 226673884205839733425227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 108 (v := 227854475826557144728651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 174 (v := 230215659067991967335499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 12 (v := 231396250688709378638923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 137 (v := 232576842309426789942347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 97 (v := 234938025550861612549195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 125 (v := 245563350137318314280011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 176 (v := 246743941758035725583435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 52 (v := 249105124999470548190283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 61 (v := 250285716620187959493707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 24 (v := 251466308240905370797131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 4 (v := 264452816068796895134795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 44 (v := 283342282000275475989579) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (160, [(4, 5)]), (224, [(4, 5)]), (288, [(4, 5)]), (352, [(4, 5)]), (416, [(4, 5)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(4, 5)]), (496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1312, [(4, 5)]), (1376, [(4, 5)]), (2080, [(4, 5)]), (2144, [(4, 5)]), (2208, [(4, 5)]), (2272, [(4, 5)]), (2336, [(4, 5)]), (2400, [(4, 5)]), (2464, [(4, 5)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2512, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(4, 5)]), (3104, [(4, 5)]), (3168, [(4, 5)]), (3360, [(4, 5)]), (3424, [(4, 5)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3904, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 293028096763167819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 293028096763167819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 293028096763167819 keys moves eq walked)
end DeltaLeaf3x1
namespace DeltaLeaf3x2
def keys : List Nat := [581258472914879563, 1181172879190326182987, 2361764499907737486411, 4722947741342560093259, 9445314224212205306955, 14167680707081850520651, 18890047189951495734347, 23612413672821140948043, 28334780155690786161739, 37779513121430076589131, 42501879604299721802827, 56668979052908657443915, 61391345535778302657611, 75558444984387238298699, 80280811467256883512395, 94447910915865819153483, 99170277398735464367179, 113337376847344400008267, 118059743330214045221963, 132226842778822980863051, 136949209261692626076747, 151116308710301561717835, 153477491951736384324683, 155838675193171206931531, 160561041676040852145227, 165283408158910497358923, 170005774641780142572619, 174728141124649787786315, 179450507607519433000011, 188895240573258723427403, 193617607056128368641099, 207784706504737304282187, 212507072987606949495883, 226674172436215885136971, 231396538919085530350667, 245563638367694465991755, 250286004850564111205451, 264453104299173046846539, 269175470782042692060235, 283342570230651627701323, 288064936713521272915019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 125 (v := 581258472914879563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 88 (v := 1181172879190326182987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 122 (v := 2361764499907737486411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 12 (v := 4722947741342560093259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 134 (v := 9445314224212205306955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 26 (v := 14167680707081850520651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 145 (v := 18890047189951495734347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 87 (v := 23612413672821140948043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 20 (v := 28334780155690786161739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 28 (v := 37779513121430076589131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 57 (v := 42501879604299721802827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 185 (v := 56668979052908657443915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 20 (v := 61391345535778302657611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 81 (v := 75558444984387238298699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 117 (v := 80280811467256883512395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 52 (v := 94447910915865819153483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 48 (v := 99170277398735464367179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 8 (v := 113337376847344400008267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 113 (v := 118059743330214045221963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 95 (v := 132226842778822980863051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 114 (v := 136949209261692626076747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 62 (v := 151116308710301561717835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 171 (v := 153477491951736384324683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 179 (v := 155838675193171206931531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 104 (v := 160561041676040852145227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 78 (v := 165283408158910497358923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 76 (v := 170005774641780142572619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 12 (v := 174728141124649787786315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 52 (v := 179450507607519433000011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 31 (v := 188895240573258723427403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 120 (v := 193617607056128368641099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 98 (v := 207784706504737304282187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 73 (v := 212507072987606949495883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 188 (v := 226674172436215885136971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 46 (v := 231396538919085530350667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 148 (v := 245563638367694465991755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 77 (v := 250286004850564111205451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 29 (v := 264453104299173046846539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 49 (v := 269175470782042692060235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 47 (v := 283342570230651627701323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 122 (v := 288064936713521272915019) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (288, [(4, 5), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (1040, [(11, 12)]), (1056, [(4, 5), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1296, [(11, 12)]), (1312, [(4, 5), (11, 12)]), (1328, [(11, 12)]), (1360, [(11, 12)]), (1376, [(4, 5), (11, 12)]), (1392, [(11, 12)]), (2144, [(4, 5), (11, 12)]), (2208, [(4, 5), (11, 12)]), (2272, [(4, 5), (11, 12)]), (2336, [(4, 5), (11, 12)]), (2400, [(4, 5), (11, 12)]), (2464, [(4, 5), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(4, 5), (11, 12)]), (3104, [(4, 5), (11, 12)]), (3168, [(4, 5), (11, 12)]), (3360, [(4, 5), (11, 12)]), (3424, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 581258472914879563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 581258472914879563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 581258472914879563 keys moves eq walked)
end DeltaLeaf3x2
