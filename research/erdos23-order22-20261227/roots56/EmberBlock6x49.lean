import Batch009
import Batch010
import Batch017
import Batch024
import Batch034
import Batch035
import Batch039
import Batch043
import Batch044
import Batch052
import Batch053
import Batch060
import Batch061
import Batch065
import Batch066
import Batch076
import Batch077
import Batch080
import Batch081
import Batch089
import Batch090
import Batch098
import Batch099
import Batch117
import Batch118
import Batch121
import Batch124
import Batch125
import Batch130
import Batch131
import Batch134
import Batch140
import Batch144
import Batch150
import Batch151
import Batch154
import Batch157
import Batch158
import Batch237
import Batch238
import Batch244
import Batch249
import Batch252
import Batch257
import Batch258
import Batch260
import Batch268
import Batch273
import Batch277
import Batch286
import Batch288
import Batch289
import Batch291
import Batch292
import Batch295
import Batch298
import Batch299
import Batch300
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x44
def keys : List Nat := [36917413667051865163, 151152644865495698703435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 5 (v := 36917413667051865163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 50 (v := 151152644865495698703435) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36917413667051865163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36917413667051865163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36917413667051865163 keys moves eq walked)
end EmberLeaf6x44
namespace EmberLeaf6x45
def keys : List Nat := [37493874419355288651, 1218085495136766592075, 2398677115854177895499, 4759860357289000502347, 7121043598723823109195, 9482226840158645716043, 11843410081593468322891, 14204593323028290929739, 18926959805897936143435, 23649326288767581357131, 28371692771637226570827, 37816425737376516998219, 40177608978811339605067, 42538792220246162211915, 44899975461680984818763, 47261158703115807425611, 49622341944550630032459, 56705891668855097853003, 61428258151724743066699, 66150624634594388280395, 151153221326248002126923, 153514404567682824733771, 155875587809117647340619, 158236771050552469947467, 160597954291987292554315, 162959137533422115161163, 170042687257726582981707, 174765053740596228195403, 179487420223465873409099, 188932153189205163836491, 191293336430639986443339, 193654519672074809050187, 196015702913509631657035, 198376886154944454263883, 207821619120683744691275, 212543985603553389904971]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 46 (v := 37493874419355288651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 49 (v := 1218085495136766592075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 29 (v := 2398677115854177895499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 138 (v := 4759860357289000502347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 141 (v := 7121043598723823109195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 105 (v := 9482226840158645716043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 151 (v := 11843410081593468322891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 174 (v := 14204593323028290929739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 130 (v := 18926959805897936143435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 114 (v := 23649326288767581357131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 110 (v := 28371692771637226570827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 5 (v := 37816425737376516998219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 138 (v := 40177608978811339605067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 127 (v := 42538792220246162211915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 146 (v := 44899975461680984818763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 7 (v := 47261158703115807425611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 8 (v := 49622341944550630032459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 59 (v := 56705891668855097853003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 66 (v := 61428258151724743066699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 174 (v := 66150624634594388280395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 91 (v := 151153221326248002126923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 21 (v := 153514404567682824733771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 43 (v := 155875587809117647340619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 77 (v := 158236771050552469947467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 83 (v := 160597954291987292554315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 110 (v := 162959137533422115161163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 105 (v := 170042687257726582981707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 127 (v := 174765053740596228195403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 105 (v := 179487420223465873409099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 13 (v := 188932153189205163836491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 185 (v := 191293336430639986443339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 130 (v := 193654519672074809050187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 163 (v := 196015702913509631657035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 52 (v := 198376886154944454263883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 109 (v := 207821619120683744691275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 146 (v := 212543985603553389904971) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (3, 12), (5, 10), (8, 9)]), (272, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (528, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (784, [(11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 10), (2, 12), (3, 10), (5, 12), (6, 9), (7, 11), (8, 12), (9, 11)]), (2752, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (2784, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (2944, [(0, 7), (1, 12), (2, 10), (3, 12), (5, 10), (6, 9), (7, 11), (9, 11), (10, 12), (11, 12)]), (3008, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37493874419355288651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37493874419355288651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37493874419355288651 keys moves eq walked)
end EmberLeaf6x45
namespace EmberLeaf6x46
def keys : List Nat := [39223256676265559115, 4761589739545910772811, 9483956222415555986507, 18928689188154846413899, 28373422153894136841291, 37818155119633427268683, 47262888085372717696075, 56707621051112008123467, 66152354016851298550859, 151154950708504912397387, 160599683674244202824779, 170044416639983493252171, 179489149605722783679563, 188933882571462074106955, 198378615537201364534347, 207823348502940654961739, 217268081468679945389131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 127 (v := 39223256676265559115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 18 (v := 4761589739545910772811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 162 (v := 9483956222415555986507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 190 (v := 18928689188154846413899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 158 (v := 28373422153894136841291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 64 (v := 37818155119633427268683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 39 (v := 47262888085372717696075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 81 (v := 56707621051112008123467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 188 (v := 66152354016851298550859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 170 (v := 151154950708504912397387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 138 (v := 160599683674244202824779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 164 (v := 170044416639983493252171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 150 (v := 179489149605722783679563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 69 (v := 188933882571462074106955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 81 (v := 198378615537201364534347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 128 (v := 207823348502940654961739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 170 (v := 217268081468679945389131) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)])]
theorem walked : RowMask.check 39223256676265559115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39223256676265559115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39223256676265559115 keys moves eq walked)
end EmberLeaf6x46
namespace EmberLeaf6x47
def keys : List Nat := [39799717428568982603, 1220391338145980286027, 2400982958863391589451, 4762166200298214196299, 5942757821015625499723, 7123349441733036803147, 9484532683167859409995, 11845715924602682016843, 14206899166037504623691, 18929265648907149837387, 20109857269624561140811, 23651632131776795051083, 28373998614646440264779, 37818731580385730692171, 38999323201103141995595, 40179914821820553299019, 42541098063255375905867, 44902281304690198512715, 47263464546125021119563, 49624647787559843726411, 56708197511864311546955, 57888789132581722850379, 61430563994733956760651, 66152930477603601974347, 151155527169257215820875, 153516710410692038427723, 160600260134996506248267, 162961443376431328855115, 170044993100735796675659, 179489726066475087103051, 188934459032214377530443, 191295642273649200137291, 198379191997953667957835, 207823924963692958385227]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 158 (v := 39799717428568982603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 99 (v := 1220391338145980286027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 95 (v := 2400982958863391589451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 48 (v := 4762166200298214196299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 79 (v := 5942757821015625499723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 185 (v := 7123349441733036803147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 189 (v := 9484532683167859409995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 188 (v := 11845715924602682016843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 17 (v := 14206899166037504623691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 22 (v := 18929265648907149837387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 164 (v := 20109857269624561140811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 155 (v := 23651632131776795051083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 180 (v := 28373998614646440264779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 91 (v := 37818731580385730692171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 13 (v := 38999323201103141995595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 164 (v := 40179914821820553299019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 175 (v := 42541098063255375905867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 169 (v := 44902281304690198512715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 57 (v := 47263464546125021119563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 28 (v := 49624647787559843726411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 92 (v := 56708197511864311546955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 118 (v := 57888789132581722850379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 80 (v := 61430563994733956760651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 5 (v := 66152930477603601974347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 8 (v := 151155527169257215820875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 58 (v := 153516710410692038427723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 162 (v := 160600260134996506248267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 138 (v := 162961443376431328855115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 187 (v := 170044993100735796675659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 168 (v := 179489726066475087103051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 95 (v := 188934459032214377530443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 16 (v := 191295642273649200137291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 97 (v := 198379191997953667957835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 139 (v := 207823924963692958385227) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (3, 12), (5, 10), (8, 9)]), (336, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 10), (2, 12), (3, 10), (5, 12), (6, 9), (7, 11), (8, 12), (9, 11)]), (2944, [(0, 7), (1, 12), (2, 10), (3, 12), (5, 10), (6, 9), (7, 11), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39799717428568982603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39799717428568982603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39799717428568982603 keys moves eq walked)
end EmberLeaf6x47
namespace EmberLeaf6x48
def keys : List Nat := [46140785703906640971, 18935606717182487495755, 37825072648661068350539, 151161868237532553479243, 188940800100489715188811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 80 (v := 46140785703906640971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 118 (v := 18935606717182487495755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 179 (v := 37825072648661068350539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 118 (v := 151161868237532553479243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 177 (v := 188940800100489715188811) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(768, [(11, 12)])]
theorem walked : RowMask.check 46140785703906640971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46140785703906640971) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46140785703906640971 keys moves eq walked)
end EmberLeaf6x48
namespace EmberLeaf6x49
def keys : List Nat := [46717246456210064459, 1227308867173621367883, 2407900487891032671307, 4769083729325855278155, 7130266970760677885003, 9491450212195500491851, 11852633453630323098699, 14213816695065145705547, 18936183177934790919243, 20116774798652202222667, 23658549660804436132939, 28380916143674081346635, 37825649109413371774027, 39006240730130783077451, 40186832350848194380875, 42548015592283016987723, 44909198833717839594571, 47270382075152662201419, 49631565316587484808267, 56715115040891952628811, 61437481523761597842507, 66159848006631243056203, 151162444698284856902731, 153523627939719679509579, 155884811181154502116427, 158245994422589324723275, 160607177664024147330123, 162968360905458969936971, 188941376561242018612299, 191302559802676841219147, 193663743044111663825995, 196024926285546486432843, 198386109526981309039691]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 96 (v := 46717246456210064459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 144 (v := 1227308867173621367883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 164 (v := 2407900487891032671307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 116 (v := 4769083729325855278155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 40 (v := 7130266970760677885003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 74 (v := 9491450212195500491851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 49 (v := 11852633453630323098699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 51 (v := 14213816695065145705547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 132 (v := 18936183177934790919243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 6 (v := 20116774798652202222667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 8 (v := 23658549660804436132939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 42 (v := 28380916143674081346635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 1 (v := 37825649109413371774027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 22 (v := 39006240730130783077451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 3 (v := 40186832350848194380875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 34 (v := 42548015592283016987723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 184 (v := 44909198833717839594571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 100 (v := 47270382075152662201419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 50 (v := 49631565316587484808267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 119 (v := 56715115040891952628811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 96 (v := 61437481523761597842507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 22 (v := 66159848006631243056203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 133 (v := 151162444698284856902731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 91 (v := 153523627939719679509579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 111 (v := 155884811181154502116427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 101 (v := 158245994422589324723275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 4 (v := 160607177664024147330123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 151 (v := 162968360905458969936971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 191 (v := 188941376561242018612299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 34 (v := 191302559802676841219147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 174 (v := 193663743044111663825995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 176 (v := 196024926285546486432843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 115 (v := 198386109526981309039691) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (3, 12), (5, 10), (8, 9)]), (336, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (784, [(11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2720, [(0, 7), (1, 10), (2, 12), (3, 10), (5, 12), (6, 9), (7, 11), (8, 12), (9, 11)]), (2752, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (2784, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 46717246456210064459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46717246456210064459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46717246456210064459 keys moves eq walked)
end EmberLeaf6x49
