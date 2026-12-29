import Batch005
import Batch015
import Batch016
import Batch021
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch050
import Batch059
import Batch074
import Batch080
import Batch083
import Batch088
import Batch091
import Batch092
import Batch096
import Batch102
import Batch114
import Batch123
import Batch128
import Batch129
import Batch133
import Batch134
import Batch138
import Batch143
import Batch166
import Batch173
import Batch180
import Batch184
import Batch213
import Batch219
import Batch233
import Batch234
import Batch240
import Batch243
import Batch245
import Batch248
import Batch250
import Batch251
import Batch253
import Batch256
import Batch260
import Batch285
import Batch288
import Batch295
import Batch296
import Batch305
import Batch306
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf7x21
def keys : List Nat := [12120613214174512203, 1192712233931585815627, 2373303854648997119051, 4734487096083819725899, 5915078716801231029323, 7095670337518642332747, 9456853578953464939595, 11818036820388287546443, 18901586544692755366987, 20082178165410166670411, 21262769786127577973835, 23623953027562400580683, 24804544648279811884107, 25985136268997223187531, 28346319510432045794379, 30707502751866868401227, 37791052476171336221771, 40152235717606158828619, 42513418959040981435467, 44874602200475804042315, 47235785441910626649163, 49596968683345449256011, 75569984339128497931339, 76750575959845909234763, 80292350821998143145035, 81472942442715554448459, 113348916202085659640907, 118071282684955304854603, 151127848065042821350475, 153489031306477643957323, 160572581030782111777867, 162933764272216934384715, 188906779927999983060043, 191267963169434805666891, 198351512893739273487435, 200712696135174096094283, 226685711790957144769611, 264464643653914306479179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 85 (v := 12120613214174512203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 177 (v := 1192712233931585815627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 191 (v := 2373303854648997119051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 104 (v := 4734487096083819725899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 93 (v := 5915078716801231029323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 68 (v := 7095670337518642332747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 31 (v := 9456853578953464939595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 69 (v := 11818036820388287546443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 87 (v := 18901586544692755366987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 40 (v := 20082178165410166670411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 102 (v := 21262769786127577973835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 104 (v := 23623953027562400580683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 33 (v := 24804544648279811884107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 158 (v := 25985136268997223187531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 134 (v := 28346319510432045794379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 188 (v := 30707502751866868401227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 33 (v := 37791052476171336221771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 40 (v := 40152235717606158828619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 191 (v := 42513418959040981435467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 175 (v := 44874602200475804042315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 32 (v := 47235785441910626649163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 11 (v := 49596968683345449256011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 65 (v := 75569984339128497931339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 25 (v := 76750575959845909234763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 61 (v := 80292350821998143145035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 36 (v := 81472942442715554448459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 130 (v := 113348916202085659640907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 23 (v := 118071282684955304854603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 179 (v := 151127848065042821350475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 45 (v := 153489031306477643957323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 23 (v := 160572581030782111777867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 28 (v := 162933764272216934384715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 4 (v := 188906779927999983060043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 140 (v := 191267963169434805666891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 8 (v := 198351512893739273487435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 74 (v := 200712696135174096094283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 156 (v := 226685711790957144769611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 96 (v := 264464643653914306479179) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 12120613214174512203 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12120613214174512203) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12120613214174512203 keys moves eq walked)
end CedarLeaf7x21
namespace CedarLeaf7x22
def keys : List Nat := [12697073966477935691, 2373880315401300542539, 4735063556836123149387, 7096246798270945756235, 9457430039705768363083, 11818613281140590969931, 18902163005445058790475, 21263346246879881397323, 23624529488314704004171, 25985712729749526611019, 28346895971184349217867, 37791628936923639645259, 40152812178358462252107, 42513995419793284858955, 44875178661228107465803, 47236361902662930072651, 49597545144097752679499, 75570560799880801354827, 80292927282750446568523, 113349492662837963064395, 118071859145707608278091, 151128424525795124773963, 160573157491534415201355, 188907356388752286483531, 198352089354491576910923, 226686288251709448193099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 113 (v := 12697073966477935691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 27 (v := 2373880315401300542539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 124 (v := 4735063556836123149387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 90 (v := 7096246798270945756235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 57 (v := 9457430039705768363083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 93 (v := 11818613281140590969931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 104 (v := 18902163005445058790475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 116 (v := 21263346246879881397323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 110 (v := 23624529488314704004171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 162 (v := 25985712729749526611019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 150 (v := 28346895971184349217867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 59 (v := 37791628936923639645259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 56 (v := 40152812178358462252107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 18 (v := 42513995419793284858955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 187 (v := 44875178661228107465803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 50 (v := 47236361902662930072651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 22 (v := 49597545144097752679499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 89 (v := 75570560799880801354827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 79 (v := 80292927282750446568523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 149 (v := 113349492662837963064395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 32 (v := 118071859145707608278091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 15 (v := 151128424525795124773963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 49 (v := 160573157491534415201355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 30 (v := 188907356388752286483531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 26 (v := 198352089354491576910923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 180 (v := 226686288251709448193099) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (416, [(0, 8), (1, 10), (2, 12), (3, 10), (4, 11), (5, 9), (6, 7), (7, 9), (8, 10), (9, 10), (10, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (3584, [(0, 10), (1, 8), (2, 12), (4, 5), (5, 7), (6, 9), (7, 11), (9, 10), (10, 12)])]
theorem walked : RowMask.check 12697073966477935691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12697073966477935691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12697073966477935691 keys moves eq walked)
end CedarLeaf7x22
namespace CedarLeaf7x23
def keys : List Nat := [13273534718781359179, 2374456776153603966027, 4735640017588426572875, 7096823259023249179723, 18902739466197362213963, 21263922707632184820811, 23625105949067007427659, 37792205397675943068747, 40153388639110765675595, 42514571880545588282443, 44875755121980410889291, 75571137260633104778315, 80293503743502749992011, 113350069123590266487883, 118072435606459911701579, 226686864712461751616587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 132 (v := 13273534718781359179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 42 (v := 2374456776153603966027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 134 (v := 4735640017588426572875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 102 (v := 7096823259023249179723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 114 (v := 18902739466197362213963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 125 (v := 21263922707632184820811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 112 (v := 23625105949067007427659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 73 (v := 37792205397675943068747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 66 (v := 40153388639110765675595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 24 (v := 42514571880545588282443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 2 (v := 44875755121980410889291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 103 (v := 75571137260633104778315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 87 (v := 80293503743502749992011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 158 (v := 113350069123590266487883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 35 (v := 118072435606459911701579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 2 (v := 226686864712461751616587) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (6, 7), (10, 11)]), (48, [(3, 4), (6, 7), (10, 11)]), (80, [(3, 4), (6, 7), (10, 11)]), (112, [(3, 4), (6, 7), (10, 11)]), (128, [(3, 4), (6, 7), (10, 11)]), (160, [(3, 4), (6, 7), (10, 11)]), (192, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (272, [(3, 4), (6, 7), (10, 11)]), (304, [(3, 4), (6, 7), (10, 11)]), (336, [(3, 4), (6, 7), (10, 11)]), (352, [(0, 8), (1, 11), (2, 12), (3, 11), (4, 10), (5, 9), (7, 9), (8, 10), (9, 10), (10, 12)]), (368, [(3, 4), (6, 7), (10, 11)]), (384, [(3, 4), (6, 7), (10, 11)]), (416, [(3, 4), (6, 7), (10, 11)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (640, [(3, 4), (6, 7), (10, 11)]), (672, [(3, 4), (6, 7), (10, 11)]), (704, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1040, [(3, 4), (6, 7), (10, 11)]), (1104, [(3, 4), (6, 7), (10, 11)]), (2048, [(3, 4), (6, 7), (10, 11)]), (2176, [(3, 4), (6, 7), (10, 11)]), (2560, [(3, 4), (6, 7), (10, 11)]), (2688, [(3, 4), (6, 7), (10, 11)]), (3584, [(0, 10), (1, 8), (2, 12), (4, 5), (5, 7), (6, 9), (7, 11), (9, 10), (10, 12)])]
theorem walked : RowMask.check 13273534718781359179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13273534718781359179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13273534718781359179 keys moves eq walked)
end CedarLeaf7x23
namespace CedarLeaf7x24
def keys : List Nat := [13849995471084782667, 18903315926949665637451, 37792781858428246492235, 75571713721385408201803, 113350645584342569911371, 151129577447299731620939, 188908509310256893330507, 226687441173214055040075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 162 (v := 13849995471084782667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 127 (v := 18903315926949665637451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 99 (v := 37792781858428246492235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 123 (v := 75571713721385408201803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 183 (v := 113350645584342569911371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 57 (v := 151129577447299731620939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 65 (v := 188908509310256893330507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 21 (v := 226687441173214055040075) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(3584, [(0, 10), (1, 8), (2, 12), (4, 7), (6, 9), (7, 11), (9, 10), (10, 12)])]
theorem walked : RowMask.check 13849995471084782667 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13849995471084782667) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13849995471084782667 keys moves eq walked)
end CedarLeaf7x24
namespace CedarLeaf7x25
def keys : List Nat := [14138225847236494411, 1194729846564647797835, 2375321467282059101259, 3555913087999470404683, 4736504708716881708107, 5917096329434293011531, 7097687950151704314955, 8278279570869115618379, 18903604157325817349195, 20084195778043228652619, 23625970640195462562891, 24806562260912873866315, 37793070088804398203979, 40154253330239220810827, 42515436571674043417675, 44876619813108866024523, 75572001951761559913547, 76752593572478971216971, 80294368434631205127243, 81474960055348616430667, 151129865677675883332683, 152310457298393294636107, 153491048919110705939531, 154671640539828117242955, 155852232160545528546379, 157032823781262939849803, 158213415401980351153227, 159394007022697762456651, 188908797540633045042251, 191269980782067867649099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 182 (v := 14138225847236494411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 11 (v := 1194729846564647797835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 52 (v := 2375321467282059101259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 132 (v := 3555913087999470404683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 145 (v := 4736504708716881708107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 111 (v := 5917096329434293011531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 112 (v := 7097687950151704314955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 164 (v := 8278279570869115618379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 139 (v := 18903604157325817349195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 51 (v := 20084195778043228652619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 117 (v := 23625970640195462562891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 41 (v := 24806562260912873866315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 119 (v := 37793070088804398203979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 72 (v := 40154253330239220810827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 33 (v := 42515436571674043417675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 8 (v := 44876619813108866024523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 139 (v := 75572001951761559913547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 43 (v := 76752593572478971216971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 94 (v := 80294368434631205127243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 47 (v := 81474960055348616430667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 77 (v := 151129865677675883332683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 183 (v := 152310457298393294636107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 60 (v := 153491048919110705939531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 51 (v := 154671640539828117242955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 16 (v := 155852232160545528546379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 108 (v := 157032823781262939849803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 173 (v := 158213415401980351153227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 8 (v := 159394007022697762456651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 84 (v := 188908797540633045042251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 148 (v := 191269980782067867649099) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(288, [(0, 8), (1, 10), (2, 11), (3, 10), (4, 9), (5, 12), (6, 7), (7, 10), (8, 12), (9, 12), (10, 11), (11, 12)]), (304, [(0, 8), (1, 10), (2, 11), (3, 10), (4, 9), (5, 12), (6, 7), (7, 10), (8, 12), (9, 12), (10, 11), (11, 12)]), (352, [(0, 8), (1, 10), (2, 11), (3, 10), (4, 9), (5, 12), (6, 7), (7, 10), (8, 12), (9, 12), (10, 11), (11, 12)]), (368, [(0, 8), (1, 10), (2, 11), (3, 10), (4, 9), (5, 12), (6, 7), (7, 10), (8, 12), (9, 12), (10, 11), (11, 12)]), (1536, [(0, 10), (1, 3), (2, 8), (3, 7), (4, 12), (6, 11), (7, 9), (8, 10), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 11), (5, 6), (6, 12), (7, 8), (8, 11), (11, 12)]), (2624, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 10), (5, 6), (6, 12), (7, 8), (8, 10), (10, 11), (11, 12)]), (2656, [(0, 3), (1, 9), (2, 11), (3, 6), (4, 10), (5, 6), (6, 12), (7, 8), (8, 10), (10, 11), (11, 12)]), (3072, [(0, 10), (1, 3), (2, 7), (3, 8), (4, 5), (5, 12), (6, 11), (7, 10), (9, 10), (10, 12)]), (3088, [(0, 7), (1, 10), (2, 11), (3, 10), (5, 11), (6, 8), (7, 12), (8, 10), (9, 12), (10, 11)]), (3136, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 9), (5, 6), (6, 12), (7, 8), (8, 12), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 9), (5, 6), (6, 12), (7, 8), (8, 12), (9, 10), (10, 11)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 8), (7, 12), (8, 9), (9, 10), (10, 11)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 14138225847236494411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14138225847236494411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14138225847236494411 keys moves eq walked)
end CedarLeaf7x25
