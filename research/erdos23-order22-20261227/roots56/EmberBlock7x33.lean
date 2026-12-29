import Batch007
import Batch012
import Batch016
import Batch023
import Batch025
import Batch028
import Batch033
import Batch038
import Batch043
import Batch044
import Batch046
import Batch051
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch097
import Batch101
import Batch103
import Batch105
import Batch106
import Batch108
import Batch109
import Batch115
import Batch116
import Batch119
import Batch120
import Batch124
import Batch125
import Batch130
import Batch132
import Batch134
import Batch135
import Batch139
import Batch141
import Batch143
import Batch144
import Batch146
import Batch147
import Batch157
import Batch158
import Batch159
import Batch160
import Batch161
import Batch162
import Batch168
import Batch181
import Batch188
import Batch189
import Batch193
import Batch207
import Batch210
import Batch236
import Batch243
import Batch257
import Batch260
import Batch277
import Batch279
import Batch307
import Batch315
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x32
def keys : List Nat := [21637263350829188171, 611933073709534839883, 1202228884068240491595, 2382820504785651795019, 2973116315144357446731, 3563412125503063098443, 7105186987655297008715, 7695482798014002660427, 8285778608372708312139, 9466370229090119615563, 10646961849807530918987, 11827553470524942222411, 13008145091242353525835, 16549919953394587436107, 17730511574111998739531, 28355836160568700470347, 29536427781286111773771, 30717019402003523077195, 31897611022720934380619, 35439385884873168290891, 36619977505590579594315, 37800569126307990897739, 38390864936666696549451, 38981160747025402201163, 40161752367742813504587, 40752048178101519156299, 41342343988460224808011, 44884118850612458718283, 45474414660971164369995, 46064710471329870021707, 47245302092047281325131, 48425893712764692628555, 49606485333482103931979, 50787076954199515235403, 54328851816351749145675, 55509443437069160449099, 66134768023525862179915, 67315359644243273483339, 68495951264960684786763, 69676542885678096090187, 73218317747830330000459, 75579500989265152607307, 85024233955004443034699, 103913699886483023889483, 153498547956614298633291, 162943280922353589060683, 181832746853832169915467, 226695228441093799445579, 236139961406833089872971, 255029427338311670727755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 116 (v := 21637263350829188171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 145 (v := 611933073709534839883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 146 (v := 1202228884068240491595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 53 (v := 2382820504785651795019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 152 (v := 2973116315144357446731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 17 (v := 3563412125503063098443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 32 (v := 7105186987655297008715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 135 (v := 7695482798014002660427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 13 (v := 8285778608372708312139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 105 (v := 9466370229090119615563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 53 (v := 10646961849807530918987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 32 (v := 11827553470524942222411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 119 (v := 13008145091242353525835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 65 (v := 16549919953394587436107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 76 (v := 17730511574111998739531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 148 (v := 28355836160568700470347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 0 (v := 29536427781286111773771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 106 (v := 30717019402003523077195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 9 (v := 31897611022720934380619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 48 (v := 35439385884873168290891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 149 (v := 36619977505590579594315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 179 (v := 37800569126307990897739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 100 (v := 38390864936666696549451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 159 (v := 38981160747025402201163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 18 (v := 40161752367742813504587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 76 (v := 40752048178101519156299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 180 (v := 41342343988460224808011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 82 (v := 44884118850612458718283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 28 (v := 45474414660971164369995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 88 (v := 46064710471329870021707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 60 (v := 47245302092047281325131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 114 (v := 48425893712764692628555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 118 (v := 49606485333482103931979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 109 (v := 50787076954199515235403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 115 (v := 54328851816351749145675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 166 (v := 55509443437069160449099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 79 (v := 66134768023525862179915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 98 (v := 67315359644243273483339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 87 (v := 68495951264960684786763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 165 (v := 69676542885678096090187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 2 (v := 73218317747830330000459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 33 (v := 75579500989265152607307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 180 (v := 85024233955004443034699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 27 (v := 103913699886483023889483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 146 (v := 153498547956614298633291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 77 (v := 162943280922353589060683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 26 (v := 181832746853832169915467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 99 (v := 226695228441093799445579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 46 (v := 236139961406833089872971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 62 (v := 255029427338311670727755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6), (10, 11)]), (72, [(5, 6), (10, 11)]), (80, [(5, 6), (10, 11)]), (88, [(5, 6), (10, 11)]), (120, [(11, 12)]), (192, [(5, 6), (10, 11)]), (208, [(5, 6), (10, 11)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (448, [(5, 6), (10, 11)]), (464, [(5, 6), (10, 11)]), (536, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (568, [(11, 12)]), (576, [(5, 6), (10, 11)]), (584, [(5, 6), (10, 11)]), (592, [(5, 6), (10, 11)]), (600, [(5, 6), (10, 11)]), (632, [(11, 12)]), (704, [(5, 6), (10, 11)]), (720, [(5, 6), (10, 11)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (960, [(5, 6), (10, 11)]), (976, [(5, 6), (10, 11)]), (1088, [(5, 6), (10, 11)]), (1216, [(5, 6), (10, 11)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1472, [(5, 6), (10, 11)]), (2048, [(5, 6), (10, 11)]), (2176, [(5, 6), (10, 11)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2432, [(5, 6), (10, 11)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 21637263350829188171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21637263350829188171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21637263350829188171 keys moves eq walked)
end EmberLeaf7x32
namespace EmberLeaf7x33
def keys : List Nat := [22501954479284323403, 1203093575196695626827, 3564276816631518233675, 4744868437348929537099, 5925460058066340840523, 9467234920218574750795, 10647826540935986054219, 13009009782370808661067, 14189601403088219964491, 15370193023805631267915, 28356700851697155605579, 29537292472414566909003, 31898475713849389515851, 33079067334566800819275, 34259658955284212122699, 37801433817436446032971, 38982025438153857336395, 41343208679588679943243, 42523800300306091246667, 43704391921023502550091, 47246166783175736460363, 48426758403893147763787, 50787941645327970370635, 51968533266045381674059, 53149124886762792977483, 66135632714654317315147, 67316224335371728618571, 69677407576806551225419, 70857999197523962528843, 72038590818241373832267, 75580365680393607742539, 80302732163263252956235, 85025098646132898169931, 89747465129002543383627, 103914564577611479024715, 108636931060481124238411, 151138229406307931161675, 160582962372047221589067, 179472428303525802443851, 226696093132222254580811, 236140826097961545008203, 255030292029440125862987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 145 (v := 22501954479284323403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 154 (v := 1203093575196695626827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 25 (v := 3564276816631518233675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 183 (v := 4744868437348929537099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 191 (v := 5925460058066340840523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 133 (v := 9467234920218574750795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 59 (v := 10647826540935986054219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 125 (v := 13009009782370808661067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 98 (v := 14189601403088219964491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 90 (v := 15370193023805631267915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 173 (v := 28356700851697155605579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 5 (v := 29537292472414566909003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 14 (v := 31898475713849389515851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 164 (v := 33079067334566800819275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 14 (v := 34259658955284212122699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 12 (v := 37801433817436446032971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 163 (v := 38982025438153857336395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 184 (v := 41343208679588679943243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 19 (v := 42523800300306091246667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 87 (v := 43704391921023502550091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 84 (v := 47246166783175736460363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 116 (v := 48426758403893147763787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 111 (v := 50787941645327970370635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 16 (v := 51968533266045381674059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 138 (v := 53149124886762792977483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 93 (v := 66135632714654317315147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 99 (v := 67316224335371728618571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 166 (v := 69677407576806551225419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 178 (v := 70857999197523962528843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 77 (v := 72038590818241373832267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 62 (v := 75580365680393607742539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 103 (v := 80302732163263252956235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 6 (v := 85025098646132898169931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 164 (v := 89747465129002543383627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 42 (v := 103914564577611479024715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 34 (v := 108636931060481124238411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 16 (v := 151138229406307931161675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 19 (v := 160582962372047221589067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 84 (v := 179472428303525802443851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 127 (v := 226696093132222254580811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 64 (v := 236140826097961545008203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 77 (v := 255030292029440125862987) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(4, 5)]), (480, [(4, 5)]), (496, [(11, 12)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(1, 4), (2, 5), (3, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(11, 12)]), (928, [(4, 5)]), (992, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 22501954479284323403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22501954479284323403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22501954479284323403 keys moves eq walked)
end EmberLeaf7x33
