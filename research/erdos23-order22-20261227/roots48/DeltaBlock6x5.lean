import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch026
import Batch046
import Batch047
import Batch054
import Batch057
import Batch061
import Batch070
import Batch071
import Batch078
import Batch079
import Batch081
import Batch085
import Batch094
import Batch100
import Batch101
import Batch104
import Batch110
import Batch119
import Batch121
import Batch125
import Batch135
import Batch136
import Batch141
import Batch142
import Batch144
import Batch148
import Batch151
import Batch152
import Batch155
import Batch156
import Batch158
import Batch159
import Batch229
import Batch230
import Batch240
import Batch242
import Batch253
import Batch254
import Batch258
import Batch259
import Batch264
import Batch269
import Batch270
import Batch275
import Batch278
import Batch281
import Batch287
import Batch288
import Batch293
import Batch295
import Batch296
import Batch297
import Batch298
import Batch299
import Batch300
import Batch301
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x3
def keys : List Nat := [893683190136243275, 1181485303907547546699, 2362076924624958850123, 3542668545342370153547, 9445626648929426670667, 10626218269646837974091, 11806809890364249277515, 12987401511081660580939, 18890359614668717098059, 20070951235386128401483, 21251542856103539704907, 22432134476820951008331, 28335092580408007525451, 29515684201125418828875, 30696275821842830132299, 31876867442560241435723, 37779825546147297952843, 38960417166864709256267, 40141008787582120559691, 41321600408299531863115, 47224558511886588380235, 48405150132603999683659, 49585741753321410987083, 50766333374038822290507, 56669291477625878807627, 57849883098343290111051, 59030474719060701414475, 60211066339778112717899, 66114024443365169235019, 67294616064082580538443, 68475207684799991841867, 69655799305517403145291, 151116621135018783081547, 153477804376453605688395, 160561354100758073508939, 162922537342192896115787, 170006087066497363936331, 172367270307932186543179, 179450820032236654363723, 181812003273671476970571, 188895552997975944791115, 191256736239410767397963, 198340285963715235218507, 200701469205150057825355, 207785018929454525645899, 210146202170889348252747, 217229751895193816073291, 219590935136628638680139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 183 (v := 893683190136243275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 138 (v := 1181485303907547546699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 180 (v := 2362076924624958850123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 43 (v := 3542668545342370153547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 181 (v := 9445626648929426670667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 132 (v := 10626218269646837974091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 63 (v := 11806809890364249277515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 146 (v := 12987401511081660580939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 185 (v := 18890359614668717098059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 181 (v := 20070951235386128401483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 112 (v := 21251542856103539704907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 85 (v := 22432134476820951008331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 60 (v := 28335092580408007525451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 7 (v := 29515684201125418828875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 142 (v := 30696275821842830132299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 102 (v := 31876867442560241435723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 75 (v := 37779825546147297952843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 159 (v := 38960417166864709256267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 100 (v := 40141008787582120559691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 103 (v := 41321600408299531863115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 175 (v := 47224558511886588380235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 45 (v := 48405150132603999683659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 190 (v := 49585741753321410987083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 83 (v := 50766333374038822290507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 6 (v := 56669291477625878807627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 16 (v := 57849883098343290111051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 157 (v := 59030474719060701414475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 174 (v := 60211066339778112717899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 175 (v := 66114024443365169235019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 69 (v := 67294616064082580538443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 132 (v := 68475207684799991841867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 155 (v := 69655799305517403145291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 118 (v := 151116621135018783081547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 35 (v := 153477804376453605688395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 149 (v := 160561354100758073508939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 106 (v := 162922537342192896115787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 115 (v := 170006087066497363936331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 127 (v := 172367270307932186543179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 90 (v := 179450820032236654363723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 153 (v := 181812003273671476970571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 78 (v := 188895552997975944791115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 23 (v := 191256736239410767397963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 79 (v := 198340285963715235218507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 14 (v := 200701469205150057825355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 110 (v := 207785018929454525645899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 29 (v := 210146202170889348252747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 42 (v := 217229751895193816073291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 18 (v := 219590935136628638680139) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2656, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2912, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 893683190136243275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 893683190136243275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 893683190136243275 keys moves eq walked)
end DeltaLeaf6x3
namespace DeltaLeaf6x4
def keys : List Nat := [1181913566287955019, 2362365155001110561867, 9445914879305578382411, 18890647845044868809803, 28335380810784159237195, 37780113776523449664587, 47224846742262740091979, 56669579708002030519371, 66114312673741320946763, 151116909365394934793291, 160561642331134225220683, 170006375296873515648075, 179451108262612806075467, 188895841228352096502859, 198340574194091386930251, 207785307159830677357643, 217230040125569967785035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 42 (v := 1181913566287955019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 37 (v := 2362365155001110561867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 25 (v := 9445914879305578382411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 33 (v := 18890647845044868809803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 91 (v := 28335380810784159237195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 113 (v := 37780113776523449664587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 9 (v := 47224846742262740091979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 19 (v := 56669579708002030519371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 185 (v := 66114312673741320946763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 169 (v := 151116909365394934793291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 185 (v := 160561642331134225220683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 155 (v := 170006375296873515648075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 121 (v := 179451108262612806075467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 116 (v := 188895841228352096502859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 105 (v := 198340574194091386930251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 123 (v := 207785307159830677357643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 52 (v := 217230040125569967785035) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1181913566287955019 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1181913566287955019) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1181913566287955019 keys moves eq walked)
end DeltaLeaf6x4
namespace DeltaLeaf6x5
def keys : List Nat := [1470143942439666763, 1182061764659850970187, 2362653385377262273611, 3543245006094673577035, 9446203109681730094155, 10626794730399141397579, 11807386351116552701003, 12987977971833964004427, 18890936075421020521547, 20071527696138431824971, 21252119316855843128395, 22432710937573254431819, 28335669041160310948939, 29516260661877722252363, 30696852282595133555787, 31877443903312544859211, 37780402006899601376331, 38960993627617012679755, 40141585248334423983179, 41322176869051835286603, 47225134972638891803723, 48405726593356303107147, 49586318214073714410571, 50766909834791125713995, 56669867938378182231115, 57850459559095593534539, 59031051179813004837963, 60211642800530416141387, 66114600904117472658507, 67295192524834883961931, 68475784145552295265355, 69656375766269706568779, 151117197595771086505035, 152297789216488497808459, 160561930561510376932427, 161742522182227788235851, 170006663527249667359819, 171187255147967078663243, 179451396492988957787211, 180631988113706369090635, 188896129458728248214603, 190076721079445659518027, 198340862424467538641995, 199521454045184949945419, 207785595390206829069387, 208966187010924240372811, 217230328355946119496779, 218410919976663530800203]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 79 (v := 1470143942439666763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 173 (v := 1182061764659850970187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 71 (v := 2362653385377262273611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 75 (v := 3543245006094673577035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 58 (v := 9446203109681730094155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 152 (v := 10626794730399141397579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 92 (v := 11807386351116552701003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 160 (v := 12987977971833964004427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 61 (v := 18890936075421020521547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 8 (v := 20071527696138431824971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 135 (v := 21252119316855843128395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 95 (v := 22432710937573254431819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 119 (v := 28335669041160310948939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 19 (v := 29516260661877722252363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 165 (v := 30696852282595133555787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 112 (v := 31877443903312544859211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 145 (v := 37780402006899601376331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 171 (v := 38960993627617012679755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 125 (v := 40141585248334423983179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 109 (v := 41322176869051835286603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 34 (v := 47225134972638891803723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 51 (v := 48405726593356303107147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 18 (v := 49586318214073714410571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 85 (v := 50766909834791125713995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 31 (v := 56669867938378182231115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 21 (v := 57850459559095593534539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 166 (v := 59031051179813004837963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 176 (v := 60211642800530416141387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 6 (v := 66114600904117472658507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 70 (v := 67295192524834883961931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 142 (v := 68475784145552295265355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 156 (v := 69656375766269706568779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 14 (v := 151117197595771086505035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 75 (v := 152297789216488497808459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 26 (v := 160561930561510376932427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 126 (v := 161742522182227788235851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 183 (v := 170006663527249667359819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 174 (v := 171187255147967078663243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 149 (v := 179451396492988957787211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 46 (v := 180631988113706369090635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 148 (v := 188896129458728248214603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 112 (v := 190076721079445659518027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 130 (v := 198340862424467538641995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 144 (v := 199521454045184949945419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 135 (v := 207785595390206829069387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 183 (v := 208966187010924240372811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 65 (v := 217230328355946119496779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 185 (v := 218410919976663530800203) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1470143942439666763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1470143942439666763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1470143942439666763 keys moves eq walked)
end DeltaLeaf6x5
