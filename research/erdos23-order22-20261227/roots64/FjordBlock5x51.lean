import Batch008
import Batch016
import Batch023
import Batch034
import Batch043
import Batch052
import Batch060
import Batch065
import Batch069
import Batch075
import Batch076
import Batch080
import Batch084
import Batch089
import Batch093
import Batch098
import Batch103
import Batch106
import Batch109
import Batch116
import Batch120
import Batch124
import Batch130
import Batch134
import Batch139
import Batch143
import Batch146
import Batch147
import Batch149
import Batch150
import Batch151
import Batch152
import Batch154
import Batch155
import Batch157
import Batch159
import Batch160
import Batch162
import Batch168
import Batch181
import Batch189
import Batch193
import Batch198
import Batch203
import Batch207
import Batch210
import Batch236
import Batch243
import Batch248
import Batch252
import Batch257
import Batch260
import Batch262
import Batch263
import Batch268
import Batch273
import Batch307
import Batch308
import Batch312
import Batch315
import Batch316
import Batch318
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x47
def keys : List Nat := [24231336736228148299, 2385414578171050755147, 4746597819605873361995, 18913697268214809003083, 21274880509649631609931, 23636063751084454216779, 37803163199693389857867, 40164346441128212464715, 42525529682563035071563, 56692629131171970712651, 59053812372606793319499, 61414995614041615926347, 75582095062650551567435, 80304461545520196781131, 94471560994129132422219, 99193927476998777635915, 151139958788564874986571, 155862325271434520200267, 170029424720043455841355, 174751791202913101055051, 226697822514479198405707, 231420188997348843619403, 245587288445957779260491, 250309654928827424474187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 17 (v := 24231336736228148299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 112 (v := 2385414578171050755147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 20 (v := 4746597819605873361995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 187 (v := 18913697268214809003083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 60 (v := 21274880509649631609931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 41 (v := 23636063751084454216779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 58 (v := 37803163199693389857867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 62 (v := 40164346441128212464715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 40 (v := 42525529682563035071563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 163 (v := 56692629131171970712651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 117 (v := 59053812372606793319499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 20 (v := 61414995614041615926347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 116 (v := 75582095062650551567435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 126 (v := 80304461545520196781131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 55 (v := 94471560994129132422219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 166 (v := 99193927476998777635915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 76 (v := 151139958788564874986571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 172 (v := 155862325271434520200267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 43 (v := 170029424720043455841355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 99 (v := 174751791202913101055051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 175 (v := 226697822514479198405707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 103 (v := 231420188997348843619403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 151 (v := 245587288445957779260491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 18 (v := 250309654928827424474187) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (160, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (192, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (416, [(11, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (672, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (704, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (928, [(11, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (992, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 24231336736228148299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24231336736228148299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24231336736228148299 keys moves eq walked)
end FjordLeaf5x47
namespace FjordLeaf5x48
def keys : List Nat := [25384258240834995275, 4747750741110480208971, 18914850189719415850059, 23637216672589061063755, 37804316121197996704843, 42526682604067641918539, 56693782052676577559627, 61416148535546222773323, 75583247984155158414411, 80305614467024803628107, 94472713915633739269195, 99195080398503384482891, 151141111710069481833547, 170030577641548062688331, 226698975435983805252683, 245588441367462386107467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 44 (v := 25384258240834995275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 43 (v := 4747750741110480208971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 22 (v := 18914850189719415850059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 58 (v := 23637216672589061063755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 76 (v := 37804316121197996704843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 54 (v := 42526682604067641918539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 176 (v := 56693782052676577559627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 30 (v := 61416148535546222773323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 135 (v := 75583247984155158414411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 143 (v := 80305614467024803628107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 71 (v := 94472713915633739269195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 177 (v := 99195080398503384482891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 98 (v := 151141111710069481833547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 65 (v := 170030577641548062688331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 191 (v := 226698975435983805252683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 163 (v := 245588441367462386107467) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (192, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (704, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(11, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 25384258240834995275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25384258240834995275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25384258240834995275 keys moves eq walked)
end FjordLeaf5x48
namespace FjordLeaf5x49
def keys : List Nat := [26537179745441842251, 2387720421180264449099, 4748903662615087055947, 7110086904049909662795, 18916003111224022697035, 21277186352658845303883, 23638369594093667910731, 25999552835528490517579, 37805469042702603551819, 40166652284137426158667, 42527835525572248765515, 44889018767007071372363, 56694934974181184406603, 59056118215616007013451, 61417301457050829620299, 63778484698485652227147, 75584400905659765261387, 80306767388529410475083, 94473866837138346116171, 99196233320007991329867, 151142264631574088680523, 170031730563052669535307, 226700128357488412099659, 245589594288966992954443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 57 (v := 26537179745441842251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 134 (v := 2387720421180264449099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 49 (v := 4748903662615087055947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 84 (v := 7110086904049909662795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 35 (v := 18916003111224022697035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 79 (v := 21277186352658845303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 63 (v := 23638369594093667910731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 32 (v := 25999552835528490517579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 85 (v := 37805469042702603551819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 75 (v := 40166652284137426158667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 58 (v := 42527835525572248765515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 112 (v := 44889018767007071372363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 182 (v := 56694934974181184406603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 126 (v := 59056118215616007013451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 34 (v := 61417301457050829620299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 106 (v := 63778484698485652227147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 144 (v := 75584400905659765261387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 148 (v := 80306767388529410475083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 80 (v := 94473866837138346116171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 182 (v := 99196233320007991329867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 109 (v := 151142264631574088680523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 76 (v := 170031730563052669535307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 7 (v := 226700128357488412099659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 170 (v := 245589594288966992954443) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (160, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (192, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (224, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (384, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (416, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (448, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (480, [(11, 12)]), (640, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (672, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (704, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (736, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (896, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (928, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (960, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1152, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (1216, [(0, 7), (5, 11), (6, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)]), (1472, [(0, 7), (5, 11), (6, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 26537179745441842251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 26537179745441842251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 26537179745441842251 keys moves eq walked)
end FjordLeaf5x49
namespace FjordLeaf5x50
def keys : List Nat := [27690101250048689227, 18917156032728629544011, 37806621964207210398795, 56696087895685791253579, 75585553827164372108363, 94475019758642952963147, 151143417553078695527499, 226701281278993018946635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 71 (v := 27690101250048689227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 47 (v := 18917156032728629544011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 94 (v := 37806621964207210398795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 191 (v := 56696087895685791253579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 158 (v := 75585553827164372108363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 88 (v := 94475019758642952963147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 122 (v := 151143417553078695527499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 19 (v := 226701281278993018946635) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 27690101250048689227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27690101250048689227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27690101250048689227 keys moves eq walked)
end FjordLeaf5x50
namespace FjordLeaf5x51
def keys : List Nat := [28266562002352112715, 1208858182719763416139, 2389449803437174719563, 4750633044871997326411, 7111816286306819933259, 9472999527741642540107, 11834182769176465146955, 14195366010611287753803, 16556549252046110360651, 18917732493480932967499, 20098324114198344270923, 21278915734915755574347, 23640098976350578181195, 26001282217785400788043, 28362465459220223394891, 30723648700655046001739, 33084831942089868608587, 35446015183524691215435, 37807198424959513822283, 38987790045676925125707, 40168381666394336429131, 42529564907829159035979, 44890748149263981642827, 47251931390698804249675, 49613114632133626856523, 51974297873568449463371, 54335481115003272070219, 56696664356438094677067, 57877255977155505980491, 59057847597872917283915, 61419030839307739890763, 63780214080742562497611, 66141397322177385104459, 68502580563612207711307, 70863763805047030318155, 73224947046481852925003, 75586130287916675531851, 80308496770786320745547, 85030863253655965959243, 89753229736525611172939, 94475596219395256386635, 99197962702264901600331, 103920329185134546814027, 108642695668004192027723, 151143994013830998950987, 153505177255265821557835, 155866360496700644164683, 158227543738135466771531, 160588726979570289378379, 162949910221005111985227, 165311093462439934592075, 167672276703874757198923, 226701857739745322370123, 231424224222614967583819, 236146590705484612797515, 240868957188354258011211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 83 (v := 28266562002352112715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 189 (v := 1208858182719763416139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 144 (v := 2389449803437174719563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 57 (v := 4750633044871997326411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 92 (v := 7111816286306819933259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 15 (v := 9472999527741642540107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 100 (v := 11834182769176465146955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 127 (v := 14195366010611287753803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 86 (v := 16556549252046110360651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 58 (v := 18917732493480932967499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 122 (v := 20098324114198344270923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 85 (v := 21278915734915755574347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 68 (v := 23640098976350578181195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 35 (v := 26001282217785400788043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 32 (v := 28362465459220223394891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 150 (v := 30723648700655046001739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 180 (v := 33084831942089868608587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 58 (v := 35446015183524691215435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 103 (v := 37807198424959513822283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 182 (v := 38987790045676925125707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 82 (v := 40168381666394336429131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 63 (v := 42529564907829159035979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 117 (v := 44890748149263981642827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 133 (v := 47251931390698804249675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 165 (v := 49613114632133626856523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 34 (v := 51974297873568449463371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 129 (v := 54335481115003272070219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 7 (v := 56696664356438094677067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 99 (v := 57877255977155505980491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 130 (v := 59057847597872917283915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 39 (v := 61419030839307739890763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 109 (v := 63780214080742562497611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 121 (v := 66141397322177385104459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 109 (v := 68502580563612207711307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 190 (v := 70863763805047030318155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 7 (v := 73224947046481852925003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 167 (v := 75586130287916675531851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 155 (v := 80308496770786320745547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 54 (v := 85030863253655965959243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 183 (v := 89753229736525611172939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 94 (v := 94475596219395256386635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 187 (v := 99197962702264901600331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 70 (v := 103920329185134546814027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 46 (v := 108642695668004192027723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 133 (v := 151143994013830998950987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 168 (v := 153505177255265821557835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 185 (v := 155866360496700644164683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 48 (v := 158227543738135466771531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 27 (v := 160588726979570289378379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 84 (v := 162949910221005111985227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 114 (v := 165311093462439934592075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 160 (v := 167672276703874757198923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 28 (v := 226701857739745322370123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 112 (v := 231424224222614967583819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 69 (v := 236146590705484612797515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 82 (v := 240868957188354258011211) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (816, [(11, 12)]), (848, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 28266562002352112715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28266562002352112715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28266562002352112715 keys moves eq walked)
end FjordLeaf5x51
