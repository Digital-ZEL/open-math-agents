import Batch005
import Batch006
import Batch016
import Batch022
import Batch027
import Batch050
import Batch055
import Batch056
import Batch059
import Batch062
import Batch074
import Batch075
import Batch080
import Batch083
import Batch085
import Batch086
import Batch096
import Batch097
import Batch100
import Batch103
import Batch104
import Batch114
import Batch115
import Batch120
import Batch123
import Batch125
import Batch138
import Batch141
import Batch143
import Batch144
import Batch149
import Batch151
import Batch152
import Batch156
import Batch157
import Batch158
import Batch159
import Batch234
import Batch235
import Batch241
import Batch243
import Batch245
import Batch256
import Batch258
import Batch260
import Batch261
import Batch267
import Batch270
import Batch271
import Batch276
import Batch278
import Batch279
import Batch285
import Batch288
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x20
def keys : List Nat := [13864050116963271755, 9458597015856253699147, 18903329981595544126539, 28348062947334834553931, 37792795913074124981323, 47237528878813415408715, 56682261844552705836107, 151129591501945610110027, 188908523364902771819595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 174 (v := 13864050116963271755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 94 (v := 9458597015856253699147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 135 (v := 18903329981595544126539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 175 (v := 28348062947334834553931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 111 (v := 37792795913074124981323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 82 (v := 47237528878813415408715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 71 (v := 56682261844552705836107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 69 (v := 151129591501945610110027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 77 (v := 188908523364902771819595) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(896, [(11, 12)])]
theorem walked : RowMask.check 13864050116963271755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13864050116963271755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13864050116963271755 keys moves eq walked)
end DeltaLeaf6x20
namespace DeltaLeaf6x21
def keys : List Nat := [14440510869266695243, 1195032131586677998667, 2375623752304089302091, 9459173476608557122635, 10639765097325968426059, 11820356718043379729483, 18903906442347847550027, 20084498063065258853451, 21265089683782670156875, 28348639408087137977419, 29529231028804549280843, 30709822649521960584267, 37793372373826428404811, 38973963994543839708235, 40154555615261251011659, 47238105339565718832203, 48418696960283130135627, 49599288581000541439051, 56682838305305009259595, 57863429926022420563019, 59044021546739831866443, 66127571271044299686987, 68488754512479122293835, 151130167962697913533515, 153491351204132736140363, 188909099825655075243083, 191270283067089897849931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 11 (v := 14440510869266695243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 30 (v := 1195032131586677998667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 73 (v := 2375623752304089302091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 114 (v := 9459173476608557122635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 180 (v := 10639765097325968426059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 126 (v := 11820356718043379729483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 148 (v := 18903906442347847550027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 57 (v := 20084498063065258853451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 138 (v := 21265089683782670156875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 188 (v := 28348639408087137977419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 146 (v := 29529231028804549280843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 27 (v := 30709822649521960584267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 138 (v := 37793372373826428404811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 103 (v := 38973963994543839708235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 86 (v := 40154555615261251011659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 102 (v := 47238105339565718832203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 95 (v := 48418696960283130135627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 42 (v := 49599288581000541439051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 74 (v := 56682838305305009259595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 67 (v := 57863429926022420563019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 73 (v := 59044021546739831866443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 183 (v := 66127571271044299686987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 43 (v := 68488754512479122293835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 97 (v := 151130167962697913533515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 80 (v := 153491351204132736140363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 101 (v := 188909099825655075243083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 160 (v := 191270283067089897849931) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (912, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2656, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 14440510869266695243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14440510869266695243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14440510869266695243 keys moves eq walked)
end DeltaLeaf6x21
namespace DeltaLeaf6x22
def keys : List Nat := [15016971621570118731, 2376200213056392725579, 9459749937360860546123, 11820933178795683152971, 18904482903100150973515, 21265666144534973580363, 28349215868839441400907, 30710399110274264007755, 37793948834578731828299, 40155132076013554435147, 47238681800318022255691, 49599865041752844862539, 56683414766057312683083, 59044598007492135289931, 66128147731796603110475, 151130744423450216957003, 188909676286407378666571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 36 (v := 15016971621570118731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 98 (v := 2376200213056392725579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 129 (v := 9459749937360860546123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 140 (v := 11820933178795683152971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 163 (v := 18904482903100150973515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 150 (v := 21265666144534973580363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 8 (v := 28349215868839441400907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 38 (v := 30710399110274264007755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 161 (v := 37793948834578731828299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 103 (v := 40155132076013554435147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 117 (v := 47238681800318022255691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 53 (v := 49599865041752844862539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 79 (v := 56683414766057312683083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 75 (v := 59044598007492135289931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 189 (v := 66128147731796603110475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 121 (v := 151130744423450216957003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 123 (v := 188909676286407378666571) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 15016971621570118731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15016971621570118731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15016971621570118731 keys moves eq walked)
end DeltaLeaf6x22
namespace DeltaLeaf6x23
def keys : List Nat := [15593432373873542219, 1196185053091284845643, 2376776673808696149067, 3557368294526107452491, 9460326398113163969611, 10640918018830575273035, 11821509639547986576459, 13002101260265397879883, 18905059363852454397003, 20085650984569865700427, 21266242605287277003851, 22446834226004688307275, 28349792329591744824395, 29530383950309156127819, 30710975571026567431243, 37794525295331035251787, 38975116916048446555211, 40155708536765857858635, 41336300157483269162059, 47239258261070325679179, 48419849881787736982603, 49600441502505148286027, 56683991226809616106571, 57864582847527027409995, 59045174468244438713419, 66128724192548906533963, 151131320884202520380491, 188910252747159682090059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 53 (v := 15593432373873542219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 46 (v := 1196185053091284845643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 109 (v := 2376776673808696149067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 149 (v := 3557368294526107452491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 142 (v := 9460326398113163969611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 0 (v := 10640918018830575273035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 148 (v := 11821509639547986576459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 86 (v := 13002101260265397879883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 169 (v := 18905059363852454397003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 63 (v := 20085650984569865700427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 156 (v := 21266242605287277003851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 189 (v := 22446834226004688307275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 18 (v := 28349792329591744824395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 155 (v := 29530383950309156127819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 45 (v := 30710975571026567431243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 175 (v := 37794525295331035251787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 105 (v := 38975116916048446555211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 111 (v := 40155708536765857858635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 154 (v := 41336300157483269162059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 129 (v := 47239258261070325679179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 97 (v := 48419849881787736982603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 59 (v := 49600441502505148286027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 80 (v := 56683991226809616106571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 68 (v := 57864582847527027409995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 76 (v := 59045174468244438713419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 4 (v := 66128724192548906533963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 137 (v := 151131320884202520380491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 134 (v := 188910252747159682090059) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 15593432373873542219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15593432373873542219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15593432373873542219 keys moves eq walked)
end DeltaLeaf6x23
namespace DeltaLeaf6x24
def keys : List Nat := [18475736135390659659, 37797407599092552369227, 151134203187964037497931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 157 (v := 18475736135390659659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 61 (v := 37797407599092552369227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 36 (v := 151134203187964037497931) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18475736135390659659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18475736135390659659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18475736135390659659 keys moves eq walked)
end DeltaLeaf6x24
namespace DeltaLeaf6x25
def keys : List Nat := [18763966511542371403, 1199355587228953674827, 2379947207946364978251, 3560538828663776281675, 9463496932250832798795, 10644088552968244102219, 11824680173685655405643, 13005271794403066709067, 18908229897990123226187, 20088821518707534529611, 21269413139424945833035, 22450004760142357136459, 28352962863729413653579, 29533554484446824957003, 30714146105164236260427, 31894737725881647563851, 37797695829468704080971, 38978287450186115384395, 40158879070903526687819, 41339470691620937991243, 47242428795207994508363, 48423020415925405811787, 49603612036642817115211, 50784203657360228418635, 56687161760947284935755, 57867753381664696239179, 59048345002382107542603, 60228936623099518846027, 66131894726686575363147, 67312486347403986666571, 68493077968121397969995, 69673669588838809273419, 151134491418340189209675, 152315083039057600513099, 153495674659775011816523, 154676266280492423119947, 160579224384079479637067, 161759816004796890940491, 162940407625514302243915, 164120999246231713547339, 170023957349818770064459, 171204548970536181367883, 172385140591253592671307, 173565732211971003974731, 179468690315558060491851, 180649281936275471795275, 181829873556992883098699, 183010465177710294402123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 181 (v := 18763966511542371403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 88 (v := 1199355587228953674827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 162 (v := 2379947207946364978251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 176 (v := 3560538828663776281675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 189 (v := 9463496932250832798795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 28 (v := 10644088552968244102219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 180 (v := 11824680173685655405643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 104 (v := 13005271794403066709067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 8 (v := 18908229897990123226187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 75 (v := 20088821518707534529611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 176 (v := 21269413139424945833035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 4 (v := 22450004760142357136459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 57 (v := 28352962863729413653579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 176 (v := 29533554484446824957003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 73 (v := 30714146105164236260427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 189 (v := 31894737725881647563851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 80 (v := 37797695829468704080971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 118 (v := 38978287450186115384395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 151 (v := 40158879070903526687819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 162 (v := 41339470691620937991243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 171 (v := 47242428795207994508363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 102 (v := 48423020415925405811787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 86 (v := 49603612036642817115211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 104 (v := 50784203657360228418635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 91 (v := 56687161760947284935755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 71 (v := 57867753381664696239179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 83 (v := 59048345002382107542603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 189 (v := 60228936623099518846027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 34 (v := 66131894726686575363147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 90 (v := 67312486347403986666571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 66 (v := 68493077968121397969995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 162 (v := 69673669588838809273419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 60 (v := 151134491418340189209675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 19 (v := 152315083039057600513099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 111 (v := 153495674659775011816523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 72 (v := 154676266280492423119947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 83 (v := 160579224384079479637067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 176 (v := 161759816004796890940491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 53 (v := 162940407625514302243915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 19 (v := 164120999246231713547339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 66 (v := 170023957349818770064459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 29 (v := 171204548970536181367883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 40 (v := 172385140591253592671307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 160 (v := 173565732211971003974731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 170 (v := 179468690315558060491851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 69 (v := 180649281936275471795275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 11 (v := 181829873556992883098699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 89 (v := 183010465177710294402123) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 18763966511542371403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18763966511542371403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18763966511542371403 keys moves eq walked)
end DeltaLeaf6x25
