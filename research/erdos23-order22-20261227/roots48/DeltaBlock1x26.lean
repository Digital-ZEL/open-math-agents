import Batch009
import Batch010
import Batch017
import Batch024
import Batch028
import Batch052
import Batch053
import Batch056
import Batch060
import Batch061
import Batch076
import Batch077
import Batch080
import Batch084
import Batch098
import Batch099
import Batch101
import Batch103
import Batch104
import Batch117
import Batch124
import Batch140
import Batch144
import Batch169
import Batch170
import Batch173
import Batch174
import Batch176
import Batch177
import Batch189
import Batch191
import Batch192
import Batch198
import Batch199
import Batch200
import Batch201
import Batch207
import Batch208
import Batch209
import Batch215
import Batch217
import Batch222
import Batch223
import Batch237
import Batch238
import Batch244
import Batch257
import Batch268
import Batch269
import Batch271
import Batch277
import Batch286
import Batch289
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf1x22
def keys : List Nat := [38046710370098152523, 2399229951804920759371, 9482779676109388579915, 18927512641848679007307, 28372245607587969434699, 37816978573327259862091, 47261711539066550289483, 75595910436284421571659, 77957093677719244178507, 85040643402023711999051, 94485376367763002426443, 103930109333502292853835, 113374842299241583281227, 122819575264980873708619, 151153774162198744990795, 160598507127938035418187, 170043240093677325845579, 179487973059416616272971, 188932706025155906700363, 198377438990895197127755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 59 (v := 38046710370098152523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 42 (v := 2399229951804920759371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 115 (v := 9482779676109388579915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 140 (v := 18927512641848679007307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 120 (v := 28372245607587969434699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 15 (v := 37816978573327259862091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 15 (v := 47261711539066550289483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 104 (v := 75595910436284421571659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 54 (v := 77957093677719244178507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 115 (v := 85040643402023711999051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 136 (v := 94485376367763002426443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 124 (v := 103930109333502292853835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 28 (v := 113374842299241583281227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 112 (v := 122819575264980873708619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 103 (v := 151153774162198744990795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 91 (v := 160598507127938035418187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 114 (v := 170043240093677325845579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 113 (v := 179487973059416616272971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 23 (v := 188932706025155906700363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 60 (v := 198377438990895197127755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(160, [(11, 12)]), (288, [(11, 12)]), (416, [(11, 12)]), (544, [(11, 12)]), (672, [(11, 12)]), (1184, [(11, 12)]), (1312, [(11, 12)]), (1440, [(11, 12)]), (1568, [(11, 12)]), (1696, [(11, 12)])]
theorem walked : RowMask.check 38046710370098152523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38046710370098152523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38046710370098152523 keys moves eq walked)
end DeltaLeaf1x22
namespace DeltaLeaf1x23
def keys : List Nat := [38623171122401576011, 1219214791839812879435, 2399806412557224182859, 3580398033274635486283, 9483356136861692003403, 10663947757579103306827, 11844539378296514610251, 18928089102600982430795, 20108680723318393734219, 21289272344035805037643, 28372822068340272858187, 29553413689057684161611, 30734005309775095465035, 37817555034079563285579, 40178738275514385892427, 47262287999818853712971, 49623471241253676319819, 75596486897036724995147, 76777078517754136298571, 77957670138471547601995, 79138261759188958905419, 85041219862776015422539, 86221811483493426725963, 87402403104210838029387, 94485952828515305849931, 95666544449232717153355, 96847136069950128456779, 103930685794254596277323, 105111277414972007580747, 106291869035689418884171, 113375418759993886704715, 115736602001428709311563, 122820151725733177132107, 125181334967167999738955, 151154350622951048414283, 160599083588690338841675, 170043816554429629269067, 179488549520168919696459, 188933282485908210123851, 198378015451647500551243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 83 (v := 38623171122401576011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 63 (v := 1219214791839812879435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 63 (v := 2399806412557224182859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 75 (v := 3580398033274635486283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 127 (v := 9483356136861692003403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 97 (v := 10663947757579103306827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 162 (v := 11844539378296514610251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 156 (v := 18928089102600982430795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 143 (v := 20108680723318393734219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 132 (v := 21289272344035805037643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 131 (v := 28372822068340272858187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 33 (v := 29553413689057684161611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 191 (v := 30734005309775095465035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 29 (v := 37817555034079563285579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 147 (v := 40178738275514385892427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 20 (v := 47262287999818853712971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 15 (v := 49623471241253676319819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 120 (v := 75596486897036724995147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 165 (v := 76777078517754136298571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 72 (v := 77957670138471547601995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 48 (v := 79138261759188958905419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 122 (v := 85041219862776015422539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 65 (v := 86221811483493426725963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 56 (v := 87402403104210838029387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 146 (v := 94485952828515305849931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 113 (v := 95666544449232717153355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 149 (v := 96847136069950128456779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 131 (v := 103930685794254596277323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 120 (v := 105111277414972007580747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 18 (v := 106291869035689418884171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 37 (v := 113375418759993886704715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 52 (v := 115736602001428709311563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 114 (v := 122820151725733177132107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 78 (v := 125181334967167999738955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 127 (v := 151154350622951048414283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 103 (v := 160599083588690338841675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 130 (v := 170043816554429629269067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 124 (v := 179488549520168919696459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 37 (v := 188933282485908210123851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 64 (v := 198378015451647500551243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (304, [(11, 12)]), (432, [(11, 12)]), (1200, [(11, 12)]), (1328, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 38623171122401576011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38623171122401576011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38623171122401576011 keys moves eq walked)
end DeltaLeaf1x23
namespace DeltaLeaf1x24
def keys : List Nat := [41505474883918693451, 9486238440623209120843, 18930971406362499548235, 37820437337841080403019, 75599369200798242112587, 85044102166537532539979, 94488835132276822967371, 113378301063755403822155, 151157232926712565531723, 170046698858191146386507, 188936164789669727241291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 0 (v := 41505474883918693451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 23 (v := 9486238440623209120843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 46 (v := 18930971406362499548235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 112 (v := 37820437337841080403019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 3 (v := 75599369200798242112587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 168 (v := 85044102166537532539979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 188 (v := 94488835132276822967371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 90 (v := 113378301063755403822155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 41 (v := 151157232926712565531723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 18 (v := 170046698858191146386507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 114 (v := 188936164789669727241291) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 41505474883918693451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41505474883918693451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41505474883918693451 keys moves eq walked)
end DeltaLeaf1x24
namespace DeltaLeaf1x25
def keys : List Nat := [42081935636222116939, 1222673556353633420363, 2403265177071044723787, 9486814901375512544331, 10667406522092923847755, 11847998142810335151179, 18931547867114802971723, 20112139487832214275147, 21292731108549625578571, 28376280832854093399115, 30737464074288916005963, 37821013798593383826507, 40182197040028206433355, 47265746764332674253899, 49626930005767496860747, 75599945661550545536075, 76780537282267956839499, 77961128902985368142923, 85044678627289835963467, 86225270248007247266891, 87405861868724658570315, 94489411593029126390859, 95670003213746537694283, 96850594834463948997707, 103934144558768416818251, 106295327800203239425099, 113378877524507707245643, 115740060765942529852491, 122823610490246997673035, 125184793731681820279883, 151157809387464868955211, 153518992628899691562059, 170047275318943449809995, 172408458560378272416843, 188936741250422030664779, 191297924491856853271627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 20 (v := 42081935636222116939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 118 (v := 1222673556353633420363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 125 (v := 2403265177071044723787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 39 (v := 9486814901375512544331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 124 (v := 10667406522092923847755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 20 (v := 11847998142810335151179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 65 (v := 18931547867114802971723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 176 (v := 20112139487832214275147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 164 (v := 21292731108549625578571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 11 (v := 28376280832854093399115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 24 (v := 30737464074288916005963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 129 (v := 37821013798593383826507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 176 (v := 40182197040028206433355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 72 (v := 47265746764332674253899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 35 (v := 49626930005767496860747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 22 (v := 75599945661550545536075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 9 (v := 76780537282267956839499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 106 (v := 77961128902985368142923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 182 (v := 85044678627289835963467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 81 (v := 86225270248007247266891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 74 (v := 87405861868724658570315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 12 (v := 94489411593029126390859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 133 (v := 95670003213746537694283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 161 (v := 96850594834463948997707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 162 (v := 103934144558768416818251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 24 (v := 106295327800203239425099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 103 (v := 113378877524507707245643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 58 (v := 115740060765942529852491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 141 (v := 122823610490246997673035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 79 (v := 125184793731681820279883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 60 (v := 151157809387464868955211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 67 (v := 153518992628899691562059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 36 (v := 170047275318943449809995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 107 (v := 172408458560378272416843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 130 (v := 188936741250422030664779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 21 (v := 191297924491856853271627) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (304, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (1072, [(11, 12)]), (1200, [(11, 12)]), (1328, [(11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 42081935636222116939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42081935636222116939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42081935636222116939 keys moves eq walked)
end DeltaLeaf1x25
namespace DeltaLeaf1x26
def keys : List Nat := [42658396388525540427, 2403841637823348147275, 9487391362127815967819, 11848574603562638574667, 18932124327867106395211, 21293307569301929002059, 28376857293606396822603, 37821590259345687249995, 40182773500780509856843, 47266323225084977677387, 75600522122302848959563, 77961705363737671566411, 85045255088042139386955, 87406438329476961993803, 94489988053781429814347, 96851171295216252421195, 103934721019520720241739, 113379453985260010669131, 115740637226694833275979, 122824186950999301096523, 151158385848217172378699, 170047851779695753233483, 188937317711174334088267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 29 (v := 42658396388525540427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 134 (v := 2403841637823348147275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 48 (v := 9487391362127815967819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 29 (v := 11848574603562638574667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 74 (v := 18932124327867106395211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 173 (v := 21293307569301929002059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 20 (v := 28376857293606396822603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 138 (v := 37821590259345687249995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 183 (v := 40182773500780509856843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 81 (v := 47266323225084977677387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 31 (v := 75600522122302848959563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 109 (v := 77961705363737671566411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 191 (v := 85045255088042139386955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 77 (v := 87406438329476961993803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 19 (v := 94489988053781429814347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 163 (v := 96851171295216252421195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 169 (v := 103934721019520720241739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 111 (v := 113379453985260010669131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 59 (v := 115740637226694833275979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 148 (v := 122824186950999301096523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 69 (v := 151158385848217172378699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 45 (v := 170047851779695753233483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 139 (v := 188937317711174334088267) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(416, [(11, 12)]), (672, [(11, 12)]), (1440, [(11, 12)]), (1696, [(11, 12)])]
theorem walked : RowMask.check 42658396388525540427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42658396388525540427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42658396388525540427 keys moves eq walked)
end DeltaLeaf1x26
