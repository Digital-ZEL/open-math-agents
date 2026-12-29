import Batch008
import Batch009
import Batch017
import Batch023
import Batch024
import Batch034
import Batch043
import Batch052
import Batch060
import Batch065
import Batch069
import Batch098
import Batch103
import Batch107
import Batch109
import Batch116
import Batch117
import Batch124
import Batch130
import Batch134
import Batch140
import Batch144
import Batch147
import Batch157
import Batch159
import Batch162
import Batch169
import Batch173
import Batch189
import Batch207
import Batch236
import Batch237
import Batch244
import Batch249
import Batch252
import Batch257
import Batch260
import Batch263
import Batch277
import Batch279
import Batch280
import Batch286
import Batch288
import Batch292
import Batch295
import Batch296
import Batch297
import Batch300
import Batch301
import Batch308
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x30
def keys : List Nat := [32303477217814414411, 9477036442957104841803, 28366502374435685696587, 37811235340174976123979, 75590167203132137833547, 85034900168871428260939, 103924366100350009115723, 151148030929046461252683, 226705894654960784671819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 128 (v := 32303477217814414411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 55 (v := 9477036442957104841803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 67 (v := 28366502374435685696587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 139 (v := 37811235340174976123979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 15 (v := 75590167203132137833547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 73 (v := 85034900168871428260939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 89 (v := 103924366100350009115723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 177 (v := 151148030929046461252683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 66 (v := 226705894654960784671819) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (640, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (768, [(7, 8)]), (896, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (1280, [(7, 8)])]
theorem walked : RowMask.check 32303477217814414411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32303477217814414411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32303477217814414411 keys moves eq walked)
end DeltaLeaf7x30
namespace DeltaLeaf7x31
def keys : List Nat := [33456398722421261387, 2394639640157243868235, 4755822881592066475083, 9478189364461711688779, 11839372605896534295627, 14200555847331356902475, 28367655295940292543563, 30728838537375115150411, 33090021778809937757259, 37812388261679582970955, 40173571503114405577803, 42534754744549228184651, 75591320124636744680523, 85036053090376035107915, 103925519021854615962699, 151149183850551068099659, 155871550333420713313355, 226707047576465391518795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 139 (v := 33456398722421261387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 178 (v := 2394639640157243868235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 93 (v := 4755822881592066475083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 63 (v := 9478189364461711688779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 123 (v := 11839372605896534295627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 144 (v := 14200555847331356902475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 74 (v := 28367655295940292543563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 165 (v := 30728838537375115150411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 3 (v := 33090021778809937757259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 150 (v := 37812388261679582970955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 111 (v := 40173571503114405577803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 87 (v := 42534754744549228184651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 25 (v := 75591320124636744680523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 79 (v := 85036053090376035107915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 95 (v := 103925519021854615962699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 187 (v := 151149183850551068099659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 10 (v := 155871550333420713313355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 74 (v := 226707047576465391518795) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (672, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (704, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (896, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (928, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (960, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (1280, [(7, 8)])]
theorem walked : RowMask.check 33456398722421261387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 33456398722421261387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 33456398722421261387 keys moves eq walked)
end DeltaLeaf7x31
namespace DeltaLeaf7x32
def keys : List Nat := [35762241731634955339, 2396945483166457562187, 7119311966036102775883, 9480495207470925382731, 11841678448905747989579, 16564044931775393203275, 28369961138949506237515, 30731144380384328844363, 37814694104688796664907, 75593625967645958374475, 85038358933385248801867, 103927824864863829656651, 151151489693560281793611]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 157 (v := 35762241731634955339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 187 (v := 2396945483166457562187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 115 (v := 7119311966036102775883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 76 (v := 9480495207470925382731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 130 (v := 11841678448905747989579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 100 (v := 16564044931775393203275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 87 (v := 28369961138949506237515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 172 (v := 30731144380384328844363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 166 (v := 37814694104688796664907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 42 (v := 75593625967645958374475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 91 (v := 85038358933385248801867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 107 (v := 103927824864863829656651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 11 (v := 151151489693560281793611) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(7, 8)]), (448, [(5, 6)]), (544, [(0, 9), (3, 11), (5, 10), (6, 12), (11, 12)]), (576, [(5, 6)]), (608, [(0, 9), (3, 11), (5, 10), (6, 12), (11, 12)]), (640, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (672, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (896, [(0, 9), (3, 11), (5, 10), (6, 12), (8, 9), (9, 11), (11, 12)]), (1280, [(7, 8)]), (3072, [(0, 11), (1, 5), (2, 6), (3, 9), (4, 7), (5, 8), (6, 12), (7, 10), (8, 11), (9, 11), (10, 12)])]
theorem walked : RowMask.check 35762241731634955339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 35762241731634955339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 35762241731634955339 keys moves eq walked)
end DeltaLeaf7x32
namespace DeltaLeaf7x33
def keys : List Nat := [36915163236241802315, 75594778889150565221451, 151152642615064888640587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 2 (v := 36915163236241802315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 71 (v := 75594778889150565221451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 47 (v := 151152642615064888640587) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36915163236241802315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36915163236241802315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36915163236241802315 keys moves eq walked)
end DeltaLeaf7x33
namespace DeltaLeaf7x34
def keys : List Nat := [37491623988545225803, 1218083244705956529227, 2398674865423367832651, 7121041348293013046347, 9482224589727835653195, 11843407831162658260043, 16565774314032303473739, 28371690521206416507979, 30732873762641239114827, 35455240245510884328523, 37816423486945706935371, 40177606728380529542219, 44899973211250174755915, 47261156452684997362763, 49622339694119819969611, 54344706176989465183307, 66150622384163578217547, 68511805625598400824395, 73234172108468046038091, 75595355349902868644939, 76775946970620279948363, 85040088315642159072331, 103929554247120739927115, 151153219075817192064075, 153514402317252014670923, 158236768800121659884619, 160597952041556482491467, 162959135282991305098315, 167681501765860950312011, 179487417973035063346251, 181848601214469885953099, 186570967697339531166795, 188932150938774353773643, 191293334180209176380491, 196015700663078821594187, 198376883904513644201035, 200738067145948466807883, 205460433628818112021579, 217266349835992225055819, 219627533077427047662667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 45 (v := 37491623988545225803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 48 (v := 1218083244705956529227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 28 (v := 2398674865423367832651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 140 (v := 7121041348293013046347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 104 (v := 9482224589727835653195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 150 (v := 11843407831162658260043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 113 (v := 16565774314032303473739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 109 (v := 28371690521206416507979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 183 (v := 30732873762641239114827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 71 (v := 35455240245510884328523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 4 (v := 37816423486945706935371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 137 (v := 40177606728380529542219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 145 (v := 44899973211250174755915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 6 (v := 47261156452684997362763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 7 (v := 49622339694119819969611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 141 (v := 54344706176989465183307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 173 (v := 66150622384163578217547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 128 (v := 68511805625598400824395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 13 (v := 73234172108468046038091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 96 (v := 75595355349902868644939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 157 (v := 76775946970620279948363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 108 (v := 85040088315642159072331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 119 (v := 103929554247120739927115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 90 (v := 151153219075817192064075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 20 (v := 153514402317252014670923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 76 (v := 158236768800121659884619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 82 (v := 160597952041556482491467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 109 (v := 162959135282991305098315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 172 (v := 167681501765860950312011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 104 (v := 179487417973035063346251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 36 (v := 181848601214469885953099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 147 (v := 186570967697339531166795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 12 (v := 188932150938774353773643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 184 (v := 191293334180209176380491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 162 (v := 196015700663078821594187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 51 (v := 198376883904513644201035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 87 (v := 200738067145948466807883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 77 (v := 205460433628818112021579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 157 (v := 217266349835992225055819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 40 (v := 219627533077427047662667) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(5, 6)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(5, 6)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(5, 6)]), (464, [(11, 12)]), (496, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (960, [(5, 6)]), (1168, [(11, 12)]), (1280, [(7, 8)]), (1296, [(11, 12)]), (1424, [(11, 12)]), (2112, [(5, 6)]), (2240, [(5, 6)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2496, [(5, 6)]), (2624, [(5, 6)]), (2752, [(5, 6)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3008, [(5, 6)]), (3040, [(0, 12), (1, 5), (2, 6), (3, 9), (4, 7), (5, 8), (6, 11), (7, 10), (8, 12), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 37491623988545225803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37491623988545225803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37491623988545225803 keys moves eq walked)
end DeltaLeaf7x34
