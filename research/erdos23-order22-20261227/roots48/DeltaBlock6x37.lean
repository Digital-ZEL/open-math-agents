import Batch007
import Batch008
import Batch016
import Batch023
import Batch028
import Batch051
import Batch052
import Batch056
import Batch060
import Batch062
import Batch075
import Batch076
import Batch080
import Batch084
import Batch086
import Batch097
import Batch098
import Batch101
import Batch103
import Batch105
import Batch116
import Batch120
import Batch124
import Batch125
import Batch126
import Batch139
import Batch141
import Batch143
import Batch144
import Batch149
import Batch150
import Batch151
import Batch152
import Batch153
import Batch157
import Batch158
import Batch159
import Batch236
import Batch241
import Batch243
import Batch245
import Batch257
import Batch259
import Batch260
import Batch261
import Batch268
import Batch271
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x32
def keys : List Nat := [23087422153818047563, 9467820387893108474955, 18912553353632398902347, 37802019285110979757131, 47246752250850270184523, 56691485216589560611915, 151138814873982464885835, 170028280805461045740619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 181 (v := 23087422153818047563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 157 (v := 9467820387893108474955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 160 (v := 18912553353632398902347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 38 (v := 37802019285110979757131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 100 (v := 47246752250850270184523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 154 (v := 56691485216589560611915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 50 (v := 151138814873982464885835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 18 (v := 170028280805461045740619) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)])]
theorem walked : RowMask.check 23087422153818047563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23087422153818047563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23087422153818047563 keys moves eq walked)
end DeltaLeaf6x32
namespace DeltaLeaf6x33
def keys : List Nat := [23663882906121471051, 1204255503623532774475, 2384847124340944077899, 9468396848645411898443, 10648988469362823201867, 11829580090080234505291, 18913129814384702325835, 20093721435102113629259, 21274313055819524932683, 28357862780123992753227, 30719046021558815360075, 37802595745863283180619, 38983187366580694484043, 40163778987298105787467, 47247328711602573608011, 48427920332319984911435, 49608511953037396214859, 56692061677341864035403, 57872653298059275338827, 59053244918776686642251, 66136794643081154462795, 68497977884515977069643, 151139391334734768309323, 153500574576169590916171, 170028857266213349164107, 172390040507648171770955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 2 (v := 23663882906121471051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 169 (v := 1204255503623532774475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 97 (v := 2384847124340944077899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 168 (v := 9468396848645411898443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 70 (v := 10648988469362823201867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 70 (v := 11829580090080234505291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 173 (v := 18913129814384702325835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 109 (v := 20093721435102113629259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 47 (v := 21274313055819524932683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 186 (v := 28357862780123992753227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 136 (v := 30719046021558815360075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 47 (v := 37802595745863283180619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 170 (v := 38983187366580694484043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 51 (v := 40163778987298105787467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 106 (v := 47247328711602573608011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 120 (v := 48427920332319984911435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 146 (v := 49608511953037396214859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 157 (v := 56692061677341864035403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 89 (v := 57872653298059275338827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 111 (v := 59053244918776686642251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 96 (v := 66136794643081154462795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 101 (v := 68497977884515977069643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 63 (v := 151139391334734768309323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 159 (v := 153500574576169590916171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 30 (v := 170028857266213349164107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 67 (v := 172390040507648171770955) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (912, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 23663882906121471051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23663882906121471051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23663882906121471051 keys moves eq walked)
end DeltaLeaf6x33
namespace DeltaLeaf6x34
def keys : List Nat := [24240343658424894539, 2385423585093247501387, 9468973309397715321931, 11830156550832537928779, 18913706275137005749323, 21274889516571828356171, 28358439240876296176715, 37803172206615586604107, 40164355448050409210955, 47247905172354877031499, 49609088413789699638347, 56692638138094167458891, 59053821379528990065739, 66137371103833457886283, 151139967795487071732811, 170029433726965652587595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 23 (v := 24240343658424894539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 118 (v := 2385423585093247501387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 181 (v := 9468973309397715321931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 83 (v := 11830156550832537928779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 1 (v := 18913706275137005749323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 64 (v := 21274889516571828356171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 7 (v := 28358439240876296176715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 63 (v := 37803172206615586604107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 66 (v := 40164355448050409210955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 115 (v := 47247905172354877031499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 155 (v := 49609088413789699638347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 166 (v := 56692638138094167458891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 119 (v := 59053821379528990065739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 102 (v := 66137371103833457886283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 82 (v := 151139967795487071732811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 49 (v := 170029433726965652587595) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 24240343658424894539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24240343658424894539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24240343658424894539 keys moves eq walked)
end DeltaLeaf6x34
namespace DeltaLeaf6x35
def keys : List Nat := [24816804410728318027, 1205408425128139621451, 2386000045845550924875, 3566591666562962228299, 9469549770150018745419, 10650141390867430048843, 11830733011584841352267, 13011324632302252655691, 18914282735889309172811, 20094874356606720476235, 21275465977324131779659, 22456057598041543083083, 28359015701628599600203, 29539607322346010903627, 30720198943063422207051, 37803748667367890027595, 38984340288085301331019, 40164931908802712634443, 41345523529520123937867, 47248481633107180454987, 48429073253824591758411, 49609664874542003061835, 56693214598846470882379, 57873806219563882185803, 59054397840281293489227, 66137947564585761309771, 151140544256239375156299, 170030010187717956011083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 30 (v := 24816804410728318027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 176 (v := 1205408425128139621451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 123 (v := 2386000045845550924875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 42 (v := 3566591666562962228299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 186 (v := 9469549770150018745419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 74 (v := 10650141390867430048843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 87 (v := 11830733011584841352267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 136 (v := 13011324632302252655691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 8 (v := 18914282735889309172811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 114 (v := 20094874356606720476235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 68 (v := 21275465977324131779659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 25 (v := 22456057598041543083083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 12 (v := 28359015701628599600203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 13 (v := 29539607322346010903627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 140 (v := 30720198943063422207051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 67 (v := 37803748667367890027595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 174 (v := 38984340288085301331019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 67 (v := 40164931908802712634443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 189 (v := 41345523529520123937867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 117 (v := 47248481633107180454987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 122 (v := 48429073253824591758411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 156 (v := 49609664874542003061835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 169 (v := 56693214598846470882379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 92 (v := 57873806219563882185803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 120 (v := 59054397840281293489227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 104 (v := 66137947564585761309771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 85 (v := 151140544256239375156299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 52 (v := 170030010187717956011083) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 24816804410728318027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24816804410728318027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24816804410728318027 keys moves eq walked)
end DeltaLeaf6x35
namespace DeltaLeaf6x36
def keys : List Nat := [27699108172245435467, 18917165039650826290251, 37806630971129407145035, 56696096902607987999819, 151143426560000892273739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 74 (v := 27699108172245435467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 50 (v := 18917165039650826290251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 97 (v := 37806630971129407145035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 1 (v := 56696096902607987999819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 125 (v := 151143426560000892273739) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 27699108172245435467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27699108172245435467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27699108172245435467 keys moves eq walked)
end DeltaLeaf6x36
namespace DeltaLeaf6x37
def keys : List Nat := [27987338548397147211, 1208578959265808450635, 2389170579983219754059, 3569762200700631057483, 9472720304287687574603, 10653311925005098878027, 11833903545722510181451, 13014495166439921484875, 18917453270026978001995, 20098044890744389305419, 21278636511461800608843, 22459228132179211912267, 28362186235766268429387, 29542777856483679732811, 30723369477201091036235, 31903961097918502339659, 37806919201505558856779, 38987510822222970160203, 40168102442940381463627, 41348694063657792767051, 47251652167244849284171, 48432243787962260587595, 49612835408679671891019, 50793427029397083194443, 56696385132984139711563, 57876976753701551014987, 59057568374418962318411, 60238159995136373621835, 66141118098723430138955, 67321709719440841442379, 68502301340158252745803, 151143714790377043985483, 152324306411094455288907, 153504898031811866592331, 154685489652529277895755, 160588447756116334412875, 161769039376833745716299, 162949630997551157019723, 164130222618268568323147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 80 (v := 27987338548397147211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 186 (v := 1208578959265808450635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 141 (v := 2389170579983219754059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 48 (v := 3569762200700631057483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 13 (v := 9472720304287687574603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 78 (v := 10653311925005098878027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 98 (v := 11833903545722510181451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 138 (v := 13014495166439921484875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 56 (v := 18917453270026978001995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 120 (v := 20098044890744389305419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 84 (v := 21278636511461800608843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 27 (v := 22459228132179211912267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 30 (v := 28362186235766268429387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 16 (v := 29542777856483679732811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 149 (v := 30723369477201091036235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 20 (v := 31903961097918502339659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 102 (v := 37806919201505558856779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 181 (v := 38987510822222970160203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 81 (v := 40168102442940381463627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 2 (v := 41348694063657792767051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 132 (v := 47251652167244849284171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 126 (v := 48432243787962260587595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 164 (v := 49612835408679671891019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 114 (v := 50793427029397083194443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 5 (v := 56696385132984139711563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 97 (v := 57876976753701551014987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 129 (v := 59057568374418962318411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 9 (v := 60238159995136373621835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 119 (v := 66141118098723430138955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 103 (v := 67321709719440841442379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 108 (v := 68502301340158252745803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 130 (v := 151143714790377043985483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 59 (v := 152324306411094455288907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 165 (v := 153504898031811866592331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 89 (v := 154685489652529277895755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 25 (v := 160588447756116334412875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 2 (v := 161769039376833745716299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 82 (v := 162949630997551157019723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 24 (v := 164130222618268568323147) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 27987338548397147211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27987338548397147211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27987338548397147211 keys moves eq walked)
end DeltaLeaf6x37
