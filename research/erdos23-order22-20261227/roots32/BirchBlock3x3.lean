import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch026
import Batch028
import Batch029
import Batch040
import Batch046
import Batch047
import Batch054
import Batch057
import Batch061
import Batch070
import Batch071
import Batch078
import Batch081
import Batch085
import Batch094
import Batch099
import Batch101
import Batch104
import Batch110
import Batch121
import Batch135
import Batch136
import Batch141
import Batch162
import Batch171
import Batch177
import Batch178
import Batch195
import Batch199
import Batch228
import Batch229
import Batch240
import Batch241
import Batch242
import Batch244
import Batch245
import Batch246
import Batch251
import Batch253
import Batch258
import Batch259
import Batch260
import Batch264
import Batch269
import Batch270
import Batch271
import Batch275
import Batch278
import Batch279
import Batch281
import Batch287
import Batch288
import Batch293
import Batch295
import Batch296
import Batch301
import Batch302
import Batch308
import Batch310
import Batch316
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf3x0
def keys : List Nat := [23944342293906507, 151115751396170940744779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 54 (v := 23944342293906507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 183 (v := 151115751396170940744779) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23944342293906507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23944342293906507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23944342293906507 keys moves eq walked)
end BirchLeaf3x0
namespace BirchLeaf3x1
def keys : List Nat := [312174718445618251, 1180903795435856921675, 2361495416153268225099, 3542087036870679528523, 4722678657588090831947, 7083861899022913438795, 9445045140457736045643, 10625636761175147349067, 11806228381892558652491, 12986820002609969955915, 18889778106197026473035, 20070369726914437776459, 21250961347631849079883, 22431552968349260383307, 28334511071936316900427, 29515102692653728203851, 30695694313371139507275, 31876285934088550810699, 37779244037675607327819, 40140427279110429934667, 47223977003414897755211, 49585160244849720362059, 75558175900632769037387, 76738767521350180340811, 80280542383502414251083, 94447641832111349892171, 95628233452828761195595, 151116039626547092456523, 152296631247264503759947, 153477222867981915063371, 154657814488699326366795, 155838406109416737670219, 158199589350851560277067, 160560772592286382883915, 161741364213003794187339, 162921955833721205490763, 164102547454438616794187, 170005505558025673311307, 171186097178743084614731, 172366688799460495918155, 173547280420177907221579, 179450238523764963738699, 180630830144482375042123, 181811421765199786345547, 182992013385917197648971, 188894971489504254166091, 191256154730939076772939, 198339704455243544593483, 200700887696678367200331, 226673903352461415875659, 227854494973178827179083, 245563369283939996730443, 246743960904657408033867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 104 (v := 312174718445618251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 68 (v := 1180903795435856921675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 102 (v := 2361495416153268225099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 21 (v := 3542087036870679528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 185 (v := 4722678657588090831947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 6 (v := 7083861899022913438795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 116 (v := 9445045140457736045643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 116 (v := 10625636761175147349067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 11 (v := 11806228381892558652491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 131 (v := 12986820002609969955915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 132 (v := 18889778106197026473035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 172 (v := 20070369726914437776459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 73 (v := 21250961347631849079883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 78 (v := 22431552968349260383307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 4 (v := 28334511071936316900427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 187 (v := 29515102692653728203851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 103 (v := 30695694313371139507275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 90 (v := 31876285934088550810699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 11 (v := 37779244037675607327819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 63 (v := 40140427279110429934667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 129 (v := 47223977003414897755211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 160 (v := 49585160244849720362059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 62 (v := 75558175900632769037387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 132 (v := 76738767521350180340811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 99 (v := 80280542383502414251083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 41 (v := 94447641832111349892171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 152 (v := 95628233452828761195595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 42 (v := 151116039626547092456523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 35 (v := 152296631247264503759947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 152 (v := 153477222867981915063371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 184 (v := 154657814488699326366795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 161 (v := 155838406109416737670219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 22 (v := 158199589350851560277067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 87 (v := 160560772592286382883915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 104 (v := 161741364213003794187339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 57 (v := 162921955833721205490763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 185 (v := 164102547454438616794187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 64 (v := 170005505558025673311307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 153 (v := 171186097178743084614731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 88 (v := 172366688799460495918155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 140 (v := 173547280420177907221579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 37 (v := 179450238523764963738699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 32 (v := 180630830144482375042123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 116 (v := 181811421765199786345547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 71 (v := 182992013385917197648971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 14 (v := 188894971489504254166091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 178 (v := 191256154730939076772939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 33 (v := 198339704455243544593483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 176 (v := 200700887696678367200331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 169 (v := 226673903352461415875659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 123 (v := 227854494973178827179083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 137 (v := 245563369283939996730443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 183 (v := 246743960904657408033867) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2656, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2784, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3136, [(0, 6), (5, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (3, 10), (4, 11), (5, 10), (6, 12), (7, 12), (9, 11), (11, 12)])]
theorem walked : RowMask.check 312174718445618251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 312174718445618251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 312174718445618251 keys moves eq walked)
end BirchLeaf3x1
namespace BirchLeaf3x2
def keys : List Nat := [600405094597329995, 1181192025812008633419, 2361783646529419936843, 4722966887964242543691, 7084150129399065150539, 9445333370833887757387, 11806516612268710364235, 18890066336573178184779, 21251249578008000791627, 28334799302312468612171, 30695982543747291219019, 37779532268051759039563, 40140715509486581646411, 47224265233791049466955, 49585448475225872073803, 75558464131008920749131, 80280830613878565962827, 94447930062487501603915, 151116327856923244168267, 153477511098358066775115, 155838694339792889381963, 158199877581227711988811, 160561060822662534595659, 162922244064097357202507, 170005793788401825023051, 172366977029836647629899, 179450526754141115450443, 181811709995575938057291, 188895259719880405877835, 191256442961315228484683, 198339992685619696305227, 200701175927054518912075, 226674191582837567587403, 245563657514316148442187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 156 (v := 600405094597329995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 116 (v := 1181192025812008633419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 153 (v := 2361783646529419936843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 40 (v := 4722966887964242543691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 43 (v := 7084150129399065150539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 158 (v := 9445333370833887757387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 42 (v := 11806516612268710364235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 170 (v := 18890066336573178184779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 100 (v := 21251249578008000791627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 39 (v := 28334799302312468612171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 124 (v := 30695982543747291219019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 54 (v := 37779532268051759039563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 85 (v := 40140715509486581646411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 157 (v := 47224265233791049466955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 176 (v := 49585448475225872073803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 107 (v := 75558464131008920749131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 141 (v := 80280830613878565962827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 64 (v := 94447930062487501603915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 93 (v := 151116327856923244168267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 10 (v := 153477511098358066775115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 15 (v := 155838694339792889381963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 58 (v := 158199877581227711988811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 128 (v := 160561060822662534595659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 87 (v := 162922244064097357202507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 101 (v := 170005793788401825023051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 115 (v := 172366977029836647629899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 71 (v := 179450526754141115450443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 136 (v := 181811709995575938057291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 57 (v := 188895259719880405877835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 8 (v := 191256442961315228484683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 61 (v := 198339992685619696305227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 0 (v := 200701175927054518912075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 22 (v := 226674191582837567587403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 160 (v := 245563657514316148442187) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1040, [(11, 12)]), (1296, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2656, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2784, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3136, [(0, 6), (5, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 600405094597329995 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 600405094597329995) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 600405094597329995 keys moves eq walked)
end BirchLeaf3x2
namespace BirchLeaf3x3
def keys : List Nat := [1176865846900753483, 2362360107281723360331, 4723543348716545967179, 9445909831586191180875, 18890642797325481608267, 28335375763064772035659, 37780108728804062463051, 47224841694543352890443, 75559040591761224172619, 80281407074630869386315, 94448506523239805027403, 151116904317675547591755, 155839270800545192805451, 160561637283414838019147, 170006370249154128446539, 179451103214893418873931, 188895836180632709301323, 198340569146371999728715, 226674768043589871010891, 231397134526459516224587, 245564233975068451865675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 38 (v := 1176865846900753483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 34 (v := 2362360107281723360331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 106 (v := 4723543348716545967179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 23 (v := 9445909831586191180875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 30 (v := 18890642797325481608267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 89 (v := 28335375763064772035659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 110 (v := 37780108728804062463051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 8 (v := 47224841694543352890443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 169 (v := 75559040591761224172619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 0 (v := 80281407074630869386315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 94 (v := 94448506523239805027403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 165 (v := 151116904317675547591755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 80 (v := 155839270800545192805451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 183 (v := 160561637283414838019147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 152 (v := 170006370249154128446539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 119 (v := 179451103214893418873931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 113 (v := 188895836180632709301323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 104 (v := 198340569146371999728715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 83 (v := 226674768043589871010891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 117 (v := 231397134526459516224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 187 (v := 245564233975068451865675) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1176865846900753483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1176865846900753483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1176865846900753483 keys moves eq walked)
end BirchLeaf3x3
