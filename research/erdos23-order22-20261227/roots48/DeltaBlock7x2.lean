import Batch000
import Batch011
import Batch013
import Batch018
import Batch026
import Batch040
import Batch044
import Batch046
import Batch054
import Batch057
import Batch061
import Batch067
import Batch069
import Batch093
import Batch094
import Batch099
import Batch101
import Batch104
import Batch108
import Batch109
import Batch110
import Batch121
import Batch132
import Batch135
import Batch141
import Batch146
import Batch155
import Batch158
import Batch161
import Batch162
import Batch171
import Batch186
import Batch190
import Batch205
import Batch208
import Batch228
import Batch229
import Batch240
import Batch241
import Batch242
import Batch244
import Batch251
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch263
import Batch264
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch288
import Batch292
import Batch293
import Batch295
import Batch297
import Batch300
import Batch301
import Batch302
import Batch308
import Batch313
import Batch315
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x0
def keys : List Nat := [21675088822699083, 151115749126917469537355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 49 (v := 21675088822699083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 178 (v := 151115749126917469537355) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 21675088822699083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21675088822699083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21675088822699083 keys moves eq walked)
end DeltaLeaf7x0
namespace DeltaLeaf7x1
def keys : List Nat := [309905464974410827, 590605715823680062539, 1180901526182385714251, 2361493146899797017675, 3542084767617208321099, 7083859629769442231371, 8264451250486853534795, 9445042871204264838219, 10625634491921676141643, 11806226112639087445067, 12986817733356498748491, 16528592595508732658763, 17709184216226143962187, 28334508802682845693003, 29515100423400256996427, 30695692044117668299851, 31876283664835079603275, 35418058526987313513547, 36598650147704724816971, 37779241768422136120395, 40140425009856958727243, 44862791492726603940939, 47223974734161426547787, 49585157975596249154635, 54307524458465894368331, 66113440665640007402571, 68474623907074830009419, 73196990389944475223115, 75558173631379297829963, 76738765252096709133387, 85002906597118588257355, 86183498217835999560779, 103892372528597169112139, 105072964149314580415563, 151116037357293621249099, 152296628978011032552523, 153477220598728443855947, 154657812219445855159371, 158199587081598089069643, 159380178702315500373067, 160560770323032911676491, 161741361943750322979915, 162921953564467734283339, 164102545185185145586763, 167644320047337379497035, 168824911668054790800459, 179450236254511492531275, 180630827875228903834699, 181811419495946315138123, 182992011116663726441547, 186533785978815960351819, 187714377599533371655243, 188894969220250782958667, 191256152461685605565515, 195978518944555250779211, 198339702185990073386059, 200700885427424895992907, 205423251910294541206603, 217229168117468654240843, 219590351358903476847691, 224312717841773122061387, 226673901083207944668235, 227854492703925355971659, 236118634048947235095627, 237299225669664646399051, 255008099980425815950411, 256188691601143227253835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 99 (v := 309905464974410827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 166 (v := 590605715823680062539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 63 (v := 1180901526182385714251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 97 (v := 2361493146899797017675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 16 (v := 3542084767617208321099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 1 (v := 7083859629769442231371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 177 (v := 8264451250486853534795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 111 (v := 9445042871204264838219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 113 (v := 10625634491921676141643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 6 (v := 11806226112639087445067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 128 (v := 12986817733356498748491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 156 (v := 16528592595508732658763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 179 (v := 17709184216226143962187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 191 (v := 28334508802682845693003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 186 (v := 29515100423400256996427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 100 (v := 30695692044117668299851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 89 (v := 31876283664835079603275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 61 (v := 35418058526987313513547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 100 (v := 36598650147704724816971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 6 (v := 37779241768422136120395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 59 (v := 40140425009856958727243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 134 (v := 44862791492726603940939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 124 (v := 47223974734161426547787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 156 (v := 49585157975596249154635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 158 (v := 54307524458465894368331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 148 (v := 66113440665640007402571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 115 (v := 68474623907074830009419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 88 (v := 73196990389944475223115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 57 (v := 75558173631379297829963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 129 (v := 76738765252096709133387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 123 (v := 85002906597118588257355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 125 (v := 86183498217835999560779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 106 (v := 103892372528597169112139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 50 (v := 105072964149314580415563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 37 (v := 151116037357293621249099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 30 (v := 152296628978011032552523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 147 (v := 153477220598728443855947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 179 (v := 154657812219445855159371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 17 (v := 158199587081598089069643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 156 (v := 159380178702315500373067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 82 (v := 160560770323032911676491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 101 (v := 161741361943750322979915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 52 (v := 162921953564467734283339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 182 (v := 164102545185185145586763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 79 (v := 167644320047337379497035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 9 (v := 168824911668054790800459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 32 (v := 179450236254511492531275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 31 (v := 180630827875228903834699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 113 (v := 181811419495946315138123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 70 (v := 182992011116663726441547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 110 (v := 186533785978815960351819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 158 (v := 187714377599533371655243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 9 (v := 188894969220250782958667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 174 (v := 191256152461685605565515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 62 (v := 195978518944555250779211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 28 (v := 198339702185990073386059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 172 (v := 200700885427424895992907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 55 (v := 205423251910294541206603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 17 (v := 217229168117468654240843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 2 (v := 219590351358903476847691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 123 (v := 224312717841773122061387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 164 (v := 226673901083207944668235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 120 (v := 227854492703925355971659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 126 (v := 236118634048947235095627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 91 (v := 237299225669664646399051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 71 (v := 255008099980425815950411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 82 (v := 256188691601143227253835) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(11, 12)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6)]), (464, [(5, 6)]), (520, [(11, 12)]), (552, [(11, 12)]), (576, [(5, 6)]), (584, [(11, 12)]), (616, [(11, 12)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (2112, [(5, 6)]), (2128, [(5, 6)]), (2240, [(5, 6)]), (2256, [(5, 6)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2496, [(5, 6)]), (2512, [(5, 6)]), (2624, [(5, 6)]), (2752, [(5, 6)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3008, [(5, 6)]), (3328, [(7, 8)]), (3344, [(7, 8)])]
theorem walked : RowMask.check 309905464974410827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 309905464974410827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 309905464974410827 keys moves eq walked)
end DeltaLeaf7x1
namespace DeltaLeaf7x2
def keys : List Nat := [598135841126122571, 1181189756558537425995, 2361781377275948729419, 7084147860145593943115, 9445331101580416549963, 11806514343015239156811, 16528880825884884370507, 28334797033058997404747, 30695980274493820011595, 35418346757363465225291, 37779529998798287832139, 40140713240233110438987, 44863079723102755652683, 47224262964537578259531, 49585446205972400866379, 54307812688842046080075, 66113728896016159114315, 68474912137450981721163, 73197278620320626934859, 75558461861755449541707, 85003194827494739969099, 103892660758973320823883, 151116325587669772960843, 153477508829104595567691, 158199875311974240781387, 160561058553409063388235, 162922241794843885995083, 167644608277713531208779, 179450524484887644243019, 181811707726322466849867, 186534074209192112063563, 188895257450626934670411, 191256440692061757277259, 195978807174931402490955, 198339990416366225097803, 200701173657801047704651, 205423540140670692918347, 217229456347844805952587, 219590639589279628559435, 224313006072149273773131, 226674189313584096379979, 236118922279323386807371, 255008388210801967662155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 151 (v := 598135841126122571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 111 (v := 1181189756558537425995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 148 (v := 2361781377275948729419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 38 (v := 7084147860145593943115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 153 (v := 9445331101580416549963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 37 (v := 11806514343015239156811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 175 (v := 16528880825884884370507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 34 (v := 28334797033058997404747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 121 (v := 30695980274493820011595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 71 (v := 35418346757363465225291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 49 (v := 37779529998798287832139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 81 (v := 40140713240233110438987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 153 (v := 44863079723102755652683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 152 (v := 47224262964537578259531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 172 (v := 49585446205972400866379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 164 (v := 54307812688842046080075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 161 (v := 66113728896016159114315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 121 (v := 68474912137450981721163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 92 (v := 73197278620320626934859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 102 (v := 75558461861755449541707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 142 (v := 85003194827494739969099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 121 (v := 103892660758973320823883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 88 (v := 151116325587669772960843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 5 (v := 153477508829104595567691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 53 (v := 158199875311974240781387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 123 (v := 160561058553409063388235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 82 (v := 162922241794843885995083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 97 (v := 167644608277713531208779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 66 (v := 179450524484887644243019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 133 (v := 181811707726322466849867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 117 (v := 186534074209192112063563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 52 (v := 188895257450626934670411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 4 (v := 191256440692061757277259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 81 (v := 195978807174931402490955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 56 (v := 198339990416366225097803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 188 (v := 200701173657801047704651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 60 (v := 205423540140670692918347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 29 (v := 217229456347844805952587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 7 (v := 219590639589279628559435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 127 (v := 224313006072149273773131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 17 (v := 226674189313584096379979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 145 (v := 236118922279323386807371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 86 (v := 255008388210801967662155) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(5, 6)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(5, 6)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(5, 6)]), (464, [(11, 12)]), (496, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1040, [(11, 12)]), (1168, [(11, 12)]), (1280, [(7, 8)]), (1296, [(11, 12)]), (1424, [(11, 12)]), (2112, [(5, 6)]), (2240, [(5, 6)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2496, [(5, 6)]), (2624, [(5, 6)]), (2752, [(5, 6)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3008, [(5, 6)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 598135841126122571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 598135841126122571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 598135841126122571 keys moves eq walked)
end DeltaLeaf7x2
