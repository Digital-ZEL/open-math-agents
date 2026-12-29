import Batch007
import Batch012
import Batch016
import Batch023
import Batch027
import Batch028
import Batch033
import Batch038
import Batch043
import Batch046
import Batch051
import Batch054
import Batch060
import Batch065
import Batch069
import Batch075
import Batch078
import Batch080
import Batch088
import Batch091
import Batch097
import Batch099
import Batch115
import Batch119
import Batch120
import Batch123
import Batch124
import Batch125
import Batch129
import Batch132
import Batch134
import Batch135
import Batch139
import Batch143
import Batch149
import Batch150
import Batch151
import Batch154
import Batch157
import Batch167
import Batch168
import Batch173
import Batch181
import Batch184
import Batch197
import Batch200
import Batch203
import Batch204
import Batch235
import Batch241
import Batch248
import Batch250
import Batch256
import Batch262
import Batch267
import Batch270
import Batch273
import Batch274
import Batch277
import Batch307
import Batch312
import Batch318
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x27
def keys : List Nat := [19911821474100872267, 610207631832806523979, 1200503442191512175691, 2381095062908923479115, 3561686683626334782539, 4742278304343746085963, 5922869925061157389387, 7103461545778568692811, 8284053166495979996235, 9464644787213391299659, 10054940597572096951371, 11825828028648213906507, 14187011270083036513355, 16548194511517859120203, 18909377752952681727051, 19499673563311387378763, 20089969373670093030475, 23631744235822326940747, 24812335856539738244171, 28354110718691972154443, 28944406529050677806155, 37798843684431262581835, 38389139494789968233547, 38979435305148673885259, 40160026925866085188683, 41340618546583496492107, 42521210167300907795531, 43701801788018319098955, 44882393408735730402379, 46062985029453141705803, 47243576650170553009227, 56688309615909843436619, 57278605426268549088331, 57868901236627254740043, 61410676098779488650315, 62591267719496899953739, 66133042581649133864011, 75577775547388424291403, 76758367168105835594827, 80300142030258069505099, 81480733650975480808523, 94467241478867005146187, 95647833099584416449611, 99189607961736650359883, 100370199582454061663307, 151135639273302747710539, 152316230894020159013963, 155858005756172392924235, 157038597376889804227659, 160580372239042038137931, 165302738721911683351627, 170025105204781328565323, 171205696825498739868747, 174747471687650973779019, 175928063308368385082443, 179469838170520618992715]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 43 (v := 19911821474100872267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 136 (v := 610207631832806523979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 115 (v := 1200503442191512175691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 24 (v := 2381095062908923479115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 189 (v := 3561686683626334782539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 99 (v := 4742278304343746085963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 162 (v := 5922869925061157389387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 6 (v := 7103461545778568692811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 3 (v := 8284053166495979996235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 41 (v := 9464644787213391299659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 75 (v := 10054940597572096951371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 8 (v := 11825828028648213906507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 72 (v := 14187011270083036513355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 53 (v := 16548194511517859120203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 48 (v := 18909377752952681727051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 130 (v := 19499673563311387378763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 81 (v := 20089969373670093030475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 182 (v := 23631744235822326940747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 56 (v := 24812335856539738244171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 97 (v := 28354110718691972154443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 170 (v := 28944406529050677806155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 126 (v := 37798843684431262581835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 93 (v := 38389139494789968233547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 137 (v := 38979435305148673885259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 190 (v := 40160026925866085188683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 168 (v := 41340618546583496492107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 156 (v := 42521210167300907795531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 68 (v := 43701801788018319098955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 67 (v := 44882393408735730402379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 83 (v := 46062985029453141705803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 15 (v := 47243576650170553009227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 109 (v := 56688309615909843436619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 185 (v := 57278605426268549088331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 75 (v := 57868901236627254740043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 0 (v := 61410676098779488650315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 174 (v := 62591267719496899953739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 55 (v := 66133042581649133864011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 155 (v := 75577775547388424291403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 97 (v := 76758367168105835594827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 23 (v := 80300142030258069505099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 68 (v := 81480733650975480808523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 167 (v := 94467241478867005146187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 88 (v := 95647833099584416449611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 136 (v := 99189607961736650359883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 172 (v := 100370199582454061663307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 113 (v := 151135639273302747710539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 28 (v := 152316230894020159013963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 138 (v := 155858005756172392924235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 136 (v := 157038597376889804227659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 125 (v := 160580372239042038137931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 106 (v := 165302738721911683351627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 106 (v := 170025105204781328565323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 33 (v := 171205696825498739868747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 76 (v := 174747471687650973779019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 44 (v := 175928063308368385082443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 16 (v := 179469838170520618992715) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (168, [(11, 12)]), (280, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (568, [(11, 12)]), (648, [(0, 3), (1, 10), (2, 11), (4, 12), (5, 6), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (672, [(0, 5), (1, 10), (2, 11), (3, 5), (4, 12), (5, 8), (6, 8), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (680, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (792, [(11, 12)]), (904, [(0, 3), (1, 10), (2, 11), (4, 12), (5, 6), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3088, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3136, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3152, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3328, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3344, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3392, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3408, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)])]
theorem walked : RowMask.check 19911821474100872267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19911821474100872267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19911821474100872267 keys moves eq walked)
end EmberLeaf6x27
namespace EmberLeaf6x28
def keys : List Nat := [20200051850252584011, 1200791672567663887435, 2381383293285075190859, 3561974914002486494283, 4742566534719897797707, 5923158155437309101131, 7103749776154720404555, 9464933017589543011403, 11826116259024365618251, 14187299500459188225099, 16548482741894010831947, 18909665983328833438795, 20090257604046244742219, 23632032466198478652491, 24812624086915889955915, 28354398949068123866187, 37799131914807414293579, 38979723535524825597003, 40160315156242236900427, 41340906776959648203851, 42521498397677059507275, 43702090018394470810699, 44882681639111882114123, 47243864880546704720971, 49605048121981527327819, 56688597846285995148363, 57869189467003406451787, 61410964329155640362059, 62591555949873051665483, 66133330812025285575755, 75578063777764576003147, 76758655398481987306571, 80300430260634221216843, 81481021881351632520267, 94467529709243156857931, 95648121329960568161355, 99189896192112802071627, 100370487812830213375051, 151135927503678899422283, 155858293986548544635979, 160580660469418189849675, 170025393435157480277067, 174747759918027125490763, 179470126400896770704459, 226693791229593222841419, 231416157712462868055115, 245583257161071803696203, 250305623643941448909899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 52 (v := 20200051850252584011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 124 (v := 1200791672567663887435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 32 (v := 2381383293285075190859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 6 (v := 3561974914002486494283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 107 (v := 4742566534719897797707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 169 (v := 5923158155437309101131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 13 (v := 7103749776154720404555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 49 (v := 9464933017589543011403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 15 (v := 11826116259024365618251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 77 (v := 14187299500459188225099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 57 (v := 16548482741894010831947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 56 (v := 18909665983328833438795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 87 (v := 20090257604046244742219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 187 (v := 23632032466198478652491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 60 (v := 24812624086915889955915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 105 (v := 28354398949068123866187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 133 (v := 37799131914807414293579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 143 (v := 38979723535524825597003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 3 (v := 40160315156242236900427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 173 (v := 41340906776959648203851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 162 (v := 42521498397677059507275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 73 (v := 43702090018394470810699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 71 (v := 44882681639111882114123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 21 (v := 47243864880546704720971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 105 (v := 49605048121981527327819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 113 (v := 56688597846285995148363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 78 (v := 57869189467003406451787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 2 (v := 61410964329155640362059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 176 (v := 62591555949873051665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 59 (v := 66133330812025285575755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 163 (v := 75578063777764576003147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 102 (v := 76758655398481987306571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 31 (v := 80300430260634221216843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 72 (v := 81481021881351632520267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 170 (v := 94467529709243156857931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 90 (v := 95648121329960568161355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 138 (v := 99189896192112802071627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 173 (v := 100370487812830213375051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 122 (v := 151135927503678899422283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 146 (v := 155858293986548544635979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 133 (v := 160580660469418189849675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 114 (v := 170025393435157480277067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 80 (v := 174747759918027125490763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 24 (v := 179470126400896770704459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 40 (v := 226693791229593222841419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 83 (v := 231416157712462868055115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 86 (v := 245583257161071803696203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 7 (v := 250305623643941448909899) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 20200051850252584011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20200051850252584011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20200051850252584011 keys moves eq walked)
end EmberLeaf6x28
namespace EmberLeaf6x29
def keys : List Nat := [20776512602556007499, 4743142995472201221195, 9465509478341846434891, 18910242444081136862283, 28354975409820427289675, 37799708375559717717067, 42522074858429362930763, 47244441341299008144459, 56689174307038298571851, 66133907272777588999243, 75578640238516879426635, 80301006721386524640331, 94468106169995460281419, 151136503964431202845771, 160581236930170493273163, 170025969895909783700555, 179470702861649074127947, 226694367690345526264907, 245583833621824107119691]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 95 (v := 20776512602556007499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 144 (v := 4743142995472201221195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 87 (v := 9465509478341846434891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 90 (v := 18910242444081136862283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 133 (v := 28354975409820427289675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 162 (v := 37799708375559717717067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 184 (v := 42522074858429362930763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 45 (v := 47244441341299008144459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 124 (v := 56689174307038298571851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 70 (v := 66133907272777588999243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 12 (v := 75578640238516879426635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 66 (v := 80301006721386524640331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 187 (v := 94468106169995460281419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 161 (v := 151136503964431202845771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 168 (v := 160581236930170493273163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 145 (v := 170025969895909783700555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 49 (v := 179470702861649074127947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 80 (v := 226694367690345526264907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 100 (v := 245583833621824107119691) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 20776512602556007499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20776512602556007499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20776512602556007499 keys moves eq walked)
end EmberLeaf6x29
