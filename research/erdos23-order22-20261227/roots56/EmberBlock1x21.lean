import Batch005
import Batch015
import Batch016
import Batch021
import Batch027
import Batch032
import Batch038
import Batch049
import Batch050
import Batch055
import Batch059
import Batch062
import Batch064
import Batch067
import Batch113
import Batch114
import Batch123
import Batch128
import Batch137
import Batch138
import Batch143
import Batch166
import Batch173
import Batch184
import Batch188
import Batch191
import Batch213
import Batch218
import Batch221
import Batch233
import Batch234
import Batch243
import Batch247
import Batch255
import Batch256
import Batch260
import Batch262
import Batch284
import Batch285
import Batch288
import Batch291
import Batch294
import Batch295
import Batch296
import Batch305
import Batch314
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x18
def keys : List Nat := [10963047099687961675, 1191554667817099265099, 3552737909251921871947, 4733329529969333175371, 5913921150686744478795, 9455696012838978389067, 10636287633556389692491, 14178062495708623602763, 15358654116426034906187, 37789894910056849671243, 42512261392926494884939, 47234627875796140098635, 76749418393731422684235, 81471784876601067897931, 86194151359470713111627, 113347758635971173090379, 118070125118840818304075, 122792491601710463517771, 151126690498928334799947, 155849056981797980013643, 160571423464667625227339, 165293789947537270441035, 188905622361885496509515, 193627988844755141723211, 198350355327624786936907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 22 (v := 10963047099687961675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 151 (v := 1191554667817099265099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 109 (v := 3552737909251921871947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 61 (v := 4733329529969333175371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 77 (v := 5913921150686744478795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 168 (v := 9455696012838978389067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 147 (v := 10636287633556389692491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 158 (v := 14178062495708623602763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 44 (v := 15358654116426034906187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 166 (v := 37789894910056849671243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 153 (v := 42512261392926494884939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 183 (v := 47234627875796140098635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 5 (v := 76749418393731422684235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 23 (v := 81471784876601067897931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 8 (v := 86194151359470713111627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 85 (v := 113347758635971173090379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 191 (v := 118070125118840818304075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 145 (v := 122792491601710463517771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 118 (v := 151126690498928334799947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 191 (v := 155849056981797980013643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 162 (v := 160571423464667625227339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 60 (v := 165293789947537270441035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 140 (v := 188905622361885496509515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 51 (v := 193627988844755141723211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 160 (v := 198350355327624786936907) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (112, [(11, 12)]), (160, [(4, 5), (9, 10)]), (176, [(11, 12)]), (224, [(4, 5), (9, 10)]), (240, [(11, 12)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3264, [(4, 5), (9, 10)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3648, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3712, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 10963047099687961675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10963047099687961675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10963047099687961675 keys moves eq walked)
end EmberLeaf1x18
namespace EmberLeaf1x19
def keys : List Nat := [11539507851991385163, 9456272473591281812555, 37790471370809153094731, 47235204336548443522123, 113348335096723476513867, 122793068062462766941259, 151127266959680638223435, 160571999925419928650827, 188906198822637799933003, 198350931788377090360395, 264464062548552123352139, 273908795514291413779531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 53 (v := 11539507851991385163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 1 (v := 9456272473591281812555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 3 (v := 37790471370809153094731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 10 (v := 47235204336548443522123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 107 (v := 113348335096723476513867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 154 (v := 122793068062462766941259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 147 (v := 151127266959680638223435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 185 (v := 160571999925419928650827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 166 (v := 188906198822637799933003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 178 (v := 198350931788377090360395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 76 (v := 264464062548552123352139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 175 (v := 273908795514291413779531) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(11, 12)]), (3072, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 11539507851991385163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11539507851991385163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11539507851991385163 keys moves eq walked)
end EmberLeaf1x19
namespace EmberLeaf1x20
def keys : List Nat := [12115968604294808651, 1192707589321706112075, 2373299210039117415499, 9456848934343585236043, 10637440555060996539467, 11818032175778407842891, 37791047831561456518219, 40152231072996279125067, 47235780797300746945611, 49596964038735569552459, 75569979694518618227787, 76750571315236029531211, 85014712660257908655179, 86195304280975319958603, 113348911557475779937355, 122793644523215070364747, 151127843420432941646923, 153489026661867764253771, 160572576386172232074315, 162933759627607054681163, 188906775283390103356491, 191267958524824925963339, 198351508249129393783883, 200712691490564216390731, 226685707146347265066059, 236130440112086555493451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 82 (v := 12115968604294808651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 174 (v := 1192707589321706112075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 188 (v := 2373299210039117415499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 28 (v := 9456848934343585236043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 155 (v := 10637440555060996539467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 66 (v := 11818032175778407842891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 30 (v := 37791047831561456518219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 37 (v := 40152231072996279125067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 29 (v := 47235780797300746945611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 8 (v := 49596964038735569552459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 62 (v := 75569979694518618227787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 22 (v := 76750571315236029531211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 33 (v := 85014712660257908655179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 11 (v := 86195304280975319958603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 127 (v := 113348911557475779937355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 160 (v := 122793644523215070364747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 176 (v := 151127843420432941646923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 42 (v := 153489026661867764253771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 20 (v := 160572576386172232074315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 25 (v := 162933759627607054681163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 1 (v := 188906775283390103356491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 137 (v := 191267958524824925963339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 5 (v := 198351508249129393783883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 71 (v := 200712691490564216390731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 153 (v := 226685707146347265066059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 155 (v := 236130440112086555493451) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3584, [(0, 8), (1, 9), (2, 11), (3, 10), (4, 9), (5, 10), (6, 12), (7, 9), (8, 11), (9, 12), (10, 11)]), (3712, [(0, 8), (1, 9), (2, 11), (3, 10), (4, 9), (5, 10), (6, 12), (7, 9), (8, 11), (9, 12), (10, 11)])]
theorem walked : RowMask.check 12115968604294808651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12115968604294808651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12115968604294808651 keys moves eq walked)
end EmberLeaf1x20
namespace EmberLeaf1x21
def keys : List Nat := [13268890108901655627, 1193860510826312959051, 3555043752261135565899, 9458001855848192083019, 10638593476565603386443, 12999776718000425993291, 37792200753066063365195, 47236933718805353792587, 76751724236740636378187, 86196457202479926805579, 113350064478980386784331, 122794797444719677211723, 151128996341937548493899, 160573729307676838921291, 188907928204894710203467, 198352661170634000630859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 128 (v := 13268890108901655627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 1 (v := 1193860510826312959051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 125 (v := 3555043752261135565899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 69 (v := 9458001855848192083019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 162 (v := 10638593476565603386443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 71 (v := 12999776718000425993291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 69 (v := 37792200753066063365195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 57 (v := 47236933718805353792587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 38 (v := 76751724236740636378187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 15 (v := 86196457202479926805579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 154 (v := 113350064478980386784331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 169 (v := 122794797444719677211723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 28 (v := 151128996341937548493899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 61 (v := 160573729307676838921291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 38 (v := 188907928204894710203467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 32 (v := 198352661170634000630859) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(4, 5), (9, 10)]), (112, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (160, [(4, 5), (9, 10)]), (192, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (9, 11), (10, 11)]), (208, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (10, 11)]), (224, [(4, 5), (9, 10)]), (240, [(11, 12)]), (544, [(4, 5), (9, 10)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3072, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3584, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)]), (3712, [(0, 8), (1, 9), (2, 10), (3, 11), (4, 9), (5, 11), (6, 12), (7, 10), (8, 9), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 13268890108901655627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13268890108901655627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13268890108901655627 keys moves eq walked)
end EmberLeaf1x21
