import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch026
import Batch028
import Batch029
import Batch036
import Batch040
import Batch044
import Batch046
import Batch047
import Batch057
import Batch070
import Batch071
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch094
import Batch101
import Batch110
import Batch121
import Batch126
import Batch132
import Batch162
import Batch171
import Batch177
import Batch178
import Batch183
import Batch195
import Batch199
import Batch202
import Batch228
import Batch229
import Batch240
import Batch241
import Batch242
import Batch244
import Batch245
import Batch246
import Batch250
import Batch251
import Batch252
import Batch253
import Batch259
import Batch264
import Batch269
import Batch270
import Batch271
import Batch272
import Batch274
import Batch275
import Batch278
import Batch281
import Batch287
import Batch288
import Batch289
import Batch292
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch316
import Batch318
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf7x0
def keys : List Nat := [23944342326936651, 151115751396170973774923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 55 (v := 23944342326936651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 184 (v := 151115751396170973774923) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23944342326936651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23944342326936651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23944342326936651 keys moves eq walked)
end BirchLeaf7x0
namespace BirchLeaf7x1
def keys : List Nat := [312174718478648395, 1180903795435889951819, 2361495416153301255243, 3542087036870712558667, 4722678657588123862091, 5903270278305535165515, 7083861899022946468939, 8264453519740357772363, 9445045140457769075787, 11806228381892591682635, 18889778106197059503179, 20070369726914470806603, 21250961347631882110027, 22431552968349293413451, 23612144589066704716875, 24792736209784116020299, 25973327830501527323723, 27153919451218938627147, 28334511071936349930571, 30695694313371172537419, 37779244037675640357963, 40140427279110462964811, 42501610520545285571659, 44862793761980108178507, 75558175900632802067531, 76738767521350213370955, 80280542383502447281227, 81461134004219858584651, 94447641832111382922315, 95628233452828794225739, 151116039626547125486667, 152296631247264536790091, 153477222867981948093515, 154657814488699359396939, 155838406109416770700363, 157018997730134182003787, 158199589350851593307211, 159380180971569004610635, 160560772592286415914059, 162921955833721238520907, 170005505558025706341451, 171186097178743117644875, 172366688799460528948299, 173547280420177940251723, 174727872040895351555147, 175908463661612762858571, 177089055282330174161995, 178269646903047585465419, 179450238523764996768843, 181811421765199819375691, 188894971489504287196235, 191256154730939109803083, 193617337972373932409931, 195978521213808755016779, 226673903352461448905803, 227854494973178860209227, 231396269835331094119499, 232576861456048505422923, 245563369283940029760587, 246743960904657441064011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 105 (v := 312174718478648395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 69 (v := 1180903795435889951819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 103 (v := 2361495416153301255243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 22 (v := 3542087036870712558667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 186 (v := 4722678657588123862091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 169 (v := 5903270278305535165515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 7 (v := 7083861899022946468939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 182 (v := 8264453519740357772363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 117 (v := 9445045140457769075787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 12 (v := 11806228381892591682635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 133 (v := 18889778106197059503179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 173 (v := 20070369726914470806603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 74 (v := 21250961347631882110027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 79 (v := 22431552968349293413451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 79 (v := 23612144589066704716875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 95 (v := 24792736209784116020299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 151 (v := 25973327830501527323723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 100 (v := 27153919451218938627147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 5 (v := 28334511071936349930571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 104 (v := 30695694313371172537419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 12 (v := 37779244037675640357963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 64 (v := 40140427279110462964811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 43 (v := 42501610520545285571659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 138 (v := 44862793761980108178507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 63 (v := 75558175900632802067531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 133 (v := 76738767521350213370955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 100 (v := 80280542383502447281227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 65 (v := 81461134004219858584651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 42 (v := 94447641832111382922315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 153 (v := 95628233452828794225739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 43 (v := 151116039626547125486667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 36 (v := 152296631247264536790091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 153 (v := 153477222867981948093515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 185 (v := 154657814488699359396939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 162 (v := 155838406109416770700363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 13 (v := 157018997730134182003787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 23 (v := 158199589350851593307211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 161 (v := 159380180971569004610635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 88 (v := 160560772592286415914059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 58 (v := 162921955833721238520907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 65 (v := 170005505558025706341451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 154 (v := 171186097178743117644875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 89 (v := 172366688799460528948299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 141 (v := 173547280420177940251723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 5 (v := 174727872040895351555147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 3 (v := 175908463661612762858571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 79 (v := 177089055282330174161995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 186 (v := 178269646903047585465419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 38 (v := 179450238523764996768843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 117 (v := 181811421765199819375691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 15 (v := 188894971489504287196235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 179 (v := 191256154730939109803083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 107 (v := 193617337972373932409931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 66 (v := 195978521213808755016779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 170 (v := 226673903352461448905803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 124 (v := 227854494973178860209227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 29 (v := 231396269835331094119499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 150 (v := 232576861456048505422923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 138 (v := 245563369283940029760587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 184 (v := 246743960904657441064011) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (1344, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (10, 11)]), (1360, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (10, 11)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)]), (3408, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 312174718478648395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 312174718478648395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 312174718478648395 keys moves eq walked)
end BirchLeaf7x1
namespace BirchLeaf7x2
def keys : List Nat := [600405094630360139, 1181192025812041663563, 2361783646529452966987, 4722966887964275573835, 7084150129399098180683, 9445333370833920787531, 11806516612268743394379, 18890066336573211214923, 21251249578008033821771, 23612432819442856428619, 25973616060877679035467, 28334799302312501642315, 30695982543747324249163, 37779532268051792069707, 40140715509486614676555, 42501898750921437283403, 44863081992356259890251, 75558464131008953779275, 80280830613878598992971, 94447930062487534634059, 99170296545357179847755, 151116327856923277198411, 153477511098358099805259, 155838694339792922412107, 158199877581227745018955, 160561060822662567625803, 162922244064097390232651, 170005793788401858053195, 172366977029836680660043, 174728160271271503266891, 177089343512706325873739, 179450526754141148480587, 181811709995575971087435, 188895259719880438907979, 191256442961315261514827, 193617626202750084121675, 195978809444184906728523, 226674191582837600617547, 231396558065707245831243, 245563657514316181472331, 250286023997185826686027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 157 (v := 600405094630360139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 117 (v := 1181192025812041663563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 154 (v := 2361783646529452966987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 41 (v := 4722966887964275573835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 44 (v := 7084150129399098180683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 159 (v := 9445333370833920787531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 43 (v := 11806516612268743394379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 171 (v := 18890066336573211214923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 101 (v := 21251249578008033821771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 110 (v := 23612432819442856428619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 170 (v := 25973616060877679035467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 40 (v := 28334799302312501642315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 125 (v := 30695982543747324249163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 55 (v := 37779532268051792069707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 86 (v := 40140715509486614676555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 81 (v := 42501898750921437283403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 157 (v := 44863081992356259890251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 108 (v := 75558464131008953779275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 142 (v := 80280830613878598992971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 65 (v := 94447930062487534634059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 58 (v := 99170296545357179847755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 94 (v := 151116327856923277198411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 11 (v := 153477511098358099805259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 16 (v := 155838694339792922412107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 59 (v := 158199877581227745018955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 129 (v := 160561060822662567625803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 88 (v := 162922244064097390232651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 102 (v := 170005793788401858053195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 116 (v := 172366977029836680660043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 35 (v := 174728160271271503266891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 98 (v := 177089343512706325873739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 72 (v := 179450526754141148480587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 137 (v := 181811709995575971087435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 58 (v := 188895259719880438907979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 9 (v := 191256442961315261514827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 144 (v := 193617626202750084121675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 85 (v := 195978809444184906728523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 23 (v := 226674191582837600617547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 70 (v := 231396558065707245831243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 161 (v := 245563657514316181472331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 85 (v := 250286023997185826686027) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 600405094630360139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 600405094630360139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 600405094630360139 keys moves eq walked)
end BirchLeaf7x2
namespace BirchLeaf7x3
def keys : List Nat := [1176865846933783627, 2362360107281756390475, 4723543348716578997323, 9445909831586224211019, 18890642797325514638411, 23613009280195159852107, 28335375763064805065803, 37780108728804095493195, 42502475211673740706891, 75559040591761257202763, 80281407074630902416459, 94448506523239838057547, 99170873006109483271243, 151116904317675580621899, 155839270800545225835595, 160561637283414871049291, 170006370249154161476683, 174728736732023806690379, 179451103214893451904075, 188895836180632742331467, 193618202663502387545163, 226674768043589904041035, 231397134526459549254731, 245564233975068484895819, 250286600457938130109515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 39 (v := 1176865846933783627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 35 (v := 2362360107281756390475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 107 (v := 4723543348716578997323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 24 (v := 9445909831586224211019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 31 (v := 18890642797325514638411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 151 (v := 23613009280195159852107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 90 (v := 28335375763064805065803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 111 (v := 37780108728804095493195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 127 (v := 42502475211673740706891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 170 (v := 75559040591761257202763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 1 (v := 80281407074630902416459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 95 (v := 94448506523239838057547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 81 (v := 99170873006109483271243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 166 (v := 151116904317675580621899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 81 (v := 155839270800545225835595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 184 (v := 160561637283414871049291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 153 (v := 170006370249154161476683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 75 (v := 174728736732023806690379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 120 (v := 179451103214893451904075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 114 (v := 188895836180632742331467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 190 (v := 193618202663502387545163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 84 (v := 226674768043589904041035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 118 (v := 231397134526459549254731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 188 (v := 245564233975068484895819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 106 (v := 250286600457938130109515) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1176865846933783627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1176865846933783627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1176865846933783627 keys moves eq walked)
end BirchLeaf7x3
