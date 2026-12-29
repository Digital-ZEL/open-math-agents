import Batch000
import Batch013
import Batch018
import Batch029
import Batch040
import Batch046
import Batch057
import Batch063
import Batch067
import Batch070
import Batch081
import Batch086
import Batch091
import Batch094
import Batch101
import Batch162
import Batch174
import Batch177
import Batch184
import Batch195
import Batch200
import Batch202
import Batch205
import Batch228
import Batch229
import Batch241
import Batch245
import Batch251
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch270
import Batch272
import Batch274
import Batch275
import Batch278
import Batch301
import Batch309
import Batch310
import Batch313
import Batch316
import Batch319
import Batch320
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group25
import Group26
import Group27
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf2x0
def keys : List Nat := [5360670564877387, 151115732812499211715659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 21 (v := 5360670564877387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 149 (v := 151115732812499211715659) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 5360670564877387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5360670564877387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5360670564877387 keys moves eq walked)
end BirchLeaf2x0
namespace BirchLeaf2x1
def keys : List Nat := [293591046716589131, 1180885211764127892555, 2361476832481539195979, 3542068453198950499403, 4722660073916361802827, 5903251694633773106251, 7083843315351184409675, 8264434936068595713099, 9445026556786007016523, 10625618177503418319947, 11806209798220829623371, 12986801418938240926795, 14167393039655652230219, 15347984660373063533643, 16528576281090474837067, 17709167901807886140491, 18889759522525297443915, 20070351143242708747339, 21250942763960120050763, 22431534384677531354187, 23612126005394942657611, 24792717626112353961035, 25973309246829765264459, 27153900867547176567883, 28334492488264587871307, 29515084108981999174731, 30695675729699410478155, 31876267350416821781579, 75558157316961040008267, 77919340558395862615115, 80280523799830685221963, 82641707041265507828811, 94447623248439620863051, 96808806489874443469899, 99169989731309266076747, 101531172972744088683595, 151116021042875363427403, 152296612663592774730827, 153477204284310186034251, 154657795905027597337675, 155838387525745008641099, 157018979146462419944523, 158199570767179831247947, 159380162387897242551371, 160560754008614653854795, 161741345629332065158219, 162921937250049476461643, 164102528870766887765067, 165283120491484299068491, 166463712112201710371915, 167644303732919121675339, 168824895353636532978763, 170005486974353944282187, 171186078595071355585611, 172366670215788766889035, 173547261836506178192459, 174727853457223589495883, 175908445077941000799307, 177089036698658412102731, 178269628319375823406155, 179450219940093234709579, 180630811560810646013003, 181811403181528057316427, 182991994802245468619851, 226673884768789686846539, 229035068010224509453387, 231396251251659332060235, 233757434493094154667083, 245563350700268267701323, 247924533941703090308171, 250285717183137912915019, 252646900424572735521867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 0 (v := 293591046716589131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 12 (v := 1180885211764127892555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 89 (v := 2361476832481539195979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 80 (v := 3542068453198950499403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 42 (v := 4722660073916361802827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 13 (v := 5903251694633773106251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 64 (v := 7083843315351184409675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 30 (v := 8264434936068595713099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 73 (v := 9445026556786007016523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 38 (v := 10625618177503418319947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 69 (v := 11806209798220829623371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 20 (v := 12986801418938240926795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 45 (v := 14167393039655652230219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 73 (v := 15347984660373063533643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 91 (v := 16528576281090474837067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 21 (v := 17709167901807886140491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 40 (v := 18889759522525297443915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 94 (v := 20070351143242708747339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 30 (v := 21250942763960120050763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 72 (v := 22431534384677531354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 93 (v := 23612126005394942657611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 32 (v := 24792717626112353961035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 55 (v := 25973309246829765264459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 83 (v := 27153900867547176567883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 0 (v := 28334492488264587871307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 39 (v := 29515084108981999174731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 58 (v := 30695675729699410478155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 89 (v := 31876267350416821781579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 39 (v := 75558157316961040008267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 46 (v := 77919340558395862615115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 80 (v := 80280523799830685221963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 58 (v := 82641707041265507828811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 49 (v := 94447623248439620863051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 82 (v := 96808806489874443469899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 90 (v := 99169989731309266076747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 15 (v := 101531172972744088683595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 93 (v := 151116021042875363427403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 59 (v := 152296612663592774730827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 1 (v := 153477204284310186034251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 38 (v := 154657795905027597337675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 59 (v := 155838387525745008641099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 6 (v := 157018979146462419944523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 35 (v := 158199570767179831247947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 61 (v := 159380162387897242551371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 79 (v := 160560754008614653854795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 14 (v := 161741345629332065158219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 28 (v := 162921937250049476461643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 44 (v := 164102528870766887765067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 52 (v := 165283120491484299068491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 66 (v := 166463712112201710371915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 74 (v := 167644303732919121675339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 83 (v := 168824895353636532978763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 90 (v := 170005486974353944282187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 21 (v := 171186078595071355585611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 34 (v := 172366670215788766889035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 51 (v := 173547261836506178192459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 58 (v := 174727853457223589495883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 74 (v := 175908445077941000799307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 85 (v := 177089036698658412102731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 0 (v := 178269628319375823406155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 6 (v := 179450219940093234709579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 20 (v := 180630811560810646013003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 28 (v := 181811403181528057316427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 35 (v := 182991994802245468619851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 95 (v := 226673884768789686846539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 53 (v := 229035068010224509453387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 63 (v := 231396251251659332060235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 5 (v := 233757434493094154667083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 28 (v := 245563350700268267701323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 34 (v := 247924533941703090308171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 35 (v := 250285717183137912915019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 38 (v := 252646900424572735521867) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (8, 12), (9, 11), (10, 11)]), (1600, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (8, 12)]), (1792, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (8, 12), (9, 11), (10, 11)]), (1856, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (8, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2512, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2880, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (8, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3840, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (8, 12)]), (3904, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 293591046716589131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 293591046716589131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 293591046716589131 keys moves eq walked)
end BirchLeaf2x1
namespace BirchLeaf2x2
def keys : List Nat := [581821422868300875, 1181173442140279604299, 2361765062857690907723, 4722948304292513514571, 7084131545727336121419, 9445314787162158728267, 11806498028596981335115, 14167681270031803941963, 16528864511466626548811, 18890047752901449155659, 21251230994336271762507, 23612414235771094369355, 25973597477205916976203, 28334780718640739583051, 30695963960075562189899, 75558445547337191720011, 77919628788772014326859, 80280812030206836933707, 82641995271641659540555, 94447911478815772574795, 96809094720250595181643, 99170277961685417788491, 101531461203120240395339, 151116309273251515139147, 153477492514686337745995, 155838675756121160352843, 158199858997555982959691, 160561042238990805566539, 162922225480425628173387, 165283408721860450780235, 167644591963295273387083, 170005775204730095993931, 172366958446164918600779, 174728141687599741207627, 177089324929034563814475, 179450508170469386421323, 181811691411904209028171, 226674172999165838558283, 229035356240600661165131, 231396539482035483771979, 233757722723470306378827, 245563638930644419413067, 247924822172079242019915, 250286005413514064626763, 252647188654948887233611]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 129 (v := 581821422868300875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 91 (v := 1181173442140279604299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 126 (v := 2361765062857690907723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 15 (v := 4722948304292513514571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 24 (v := 7084131545727336121419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 136 (v := 9445314787162158728267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 26 (v := 11806498028596981335115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 27 (v := 14167681270031803941963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 168 (v := 16528864511466626548811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 148 (v := 18890047752901449155659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 84 (v := 21251230994336271762507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 90 (v := 23612414235771094369355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 156 (v := 25973597477205916976203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 21 (v := 28334780718640739583051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 113 (v := 30695963960075562189899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 84 (v := 75558445547337191720011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 98 (v := 77919628788772014326859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 119 (v := 80280812030206836933707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 180 (v := 82641995271641659540555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 55 (v := 94447911478815772574795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 179 (v := 96809094720250595181643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 50 (v := 99170277961685417788491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 22 (v := 101531461203120240395339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 66 (v := 151116309273251515139147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 175 (v := 153477492514686337745995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 182 (v := 155838675756121160352843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 39 (v := 158199858997555982959691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 106 (v := 160561042238990805566539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 71 (v := 162922225480425628173387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 79 (v := 165283408721860450780235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 90 (v := 167644591963295273387083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 79 (v := 170005775204730095993931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 99 (v := 172366958446164918600779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 15 (v := 174728141687599741207627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 84 (v := 177089324929034563814475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 53 (v := 179450508170469386421323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 126 (v := 181811691411904209028171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 191 (v := 226674172999165838558283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 43 (v := 229035356240600661165131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 48 (v := 231396539482035483771979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 32 (v := 233757722723470306378827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 151 (v := 245563638930644419413067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 27 (v := 247924822172079242019915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 79 (v := 250286005413514064626763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 50 (v := 252647188654948887233611) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (496, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2880, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3648, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3840, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3904, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 581821422868300875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 581821422868300875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 581821422868300875 keys moves eq walked)
end BirchLeaf2x2
