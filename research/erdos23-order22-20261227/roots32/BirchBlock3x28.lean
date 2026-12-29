import Batch007
import Batch008
import Batch016
import Batch023
import Batch027
import Batch028
import Batch033
import Batch034
import Batch043
import Batch051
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
import Batch100
import Batch101
import Batch103
import Batch105
import Batch167
import Batch168
import Batch173
import Batch181
import Batch197
import Batch198
import Batch200
import Batch235
import Batch236
import Batch241
import Batch243
import Batch245
import Batch248
import Batch252
import Batch256
import Batch258
import Batch267
import Batch268
import Batch270
import Batch271
import Batch277
import Batch278
import Batch307
import Batch312
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf3x24
def keys : List Nat := [19623609920610305099, 2380806851355432911947, 4741990092790255518795, 9464356575659900732491, 18909089541399191159883, 28353822507138481587275, 75577487335834933724235, 80299853818704578937931, 94466953267313514579019, 151135351061749257143371, 155857717544618902357067, 160580084027488547570763, 170024816993227837998155, 179469549958967128425547, 226693214787663580562507, 231415581270533225776203, 245582680719142161417291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 31 (v := 19623609920610305099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 12 (v := 2380806851355432911947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 88 (v := 4741990092790255518795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 31 (v := 9464356575659900732491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 39 (v := 18909089541399191159883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 87 (v := 28353822507138481587275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 144 (v := 75577487335834933724235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 13 (v := 80299853818704578937931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 160 (v := 94466953267313514579019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 101 (v := 151135351061749257143371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 127 (v := 155857717544618902357067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 115 (v := 160580084027488547570763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 97 (v := 170024816993227837998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 6 (v := 179469549958967128425547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 26 (v := 226693214787663580562507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 70 (v := 231415581270533225776203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 79 (v := 245582680719142161417291) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19623609920610305099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19623609920610305099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19623609920610305099 keys moves eq walked)
end BirchLeaf3x24
namespace BirchLeaf3x25
def keys : List Nat := [19911840296762016843, 1200503461014173320267, 2381095081731584623691, 3561686702448995927115, 4742278323166407230539, 7103461564601229837387, 9464644806036052444235, 10645236426753463747659, 11825828047470875051083, 13006419668188286354507, 18909377771775342871627, 20089969392492754175051, 21270561013210165478475, 22451152633927576781899, 28354110737514633299019, 29534702358232044602443, 30715293978949455905867, 31895885599666867209291, 75577775566211085435979, 76758367186928496739403, 80300142049080730649675, 94467241497689666290763, 95647833118407077594187, 151135639292125408855115, 152316230912842820158539, 155858005774995054068811, 160580372257864699282507, 161760963878582110585931, 170025105223603989709899, 171205696844321401013323, 179469838189343280137291, 180650429810060691440715]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 45 (v := 19911840296762016843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 117 (v := 1200503461014173320267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 26 (v := 2381095081731584623691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 191 (v := 3561686702448995927115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 101 (v := 4742278323166407230539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 8 (v := 7103461564601229837387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 43 (v := 9464644806036052444235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 38 (v := 10645236426753463747659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 10 (v := 11825828047470875051083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 112 (v := 13006419668188286354507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 50 (v := 18909377771775342871627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 83 (v := 20089969392492754175051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 2 (v := 21270561013210165478475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 10 (v := 22451152633927576781899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 99 (v := 28354110737514633299019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 182 (v := 29534702358232044602443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 90 (v := 30715293978949455905867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 2 (v := 31895885599666867209291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 157 (v := 75577775566211085435979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 99 (v := 76758367186928496739403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 25 (v := 80300142049080730649675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 168 (v := 94467241497689666290763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 89 (v := 95647833118407077594187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 115 (v := 151135639292125408855115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 30 (v := 152316230912842820158539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 140 (v := 155858005774995054068811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 127 (v := 160580372257864699282507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 183 (v := 161760963878582110585931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 108 (v := 170025105223603989709899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 35 (v := 171205696844321401013323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 18 (v := 179469838189343280137291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 74 (v := 180650429810060691440715) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 12), (5, 7), (6, 11), (7, 10), (9, 11), (10, 11)]), (3088, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 12), (5, 7), (6, 11), (7, 10), (9, 11), (10, 11)]), (3136, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 12), (5, 7), (6, 11), (7, 10), (9, 11), (10, 11)]), (3328, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 12), (5, 7), (6, 11), (7, 10), (11, 12)]), (3344, [(0, 9), (1, 8), (2, 10), (3, 4), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (3, 10), (4, 11), (5, 10), (6, 12), (7, 12), (9, 11), (11, 12)])]
theorem walked : RowMask.check 19911840296762016843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19911840296762016843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19911840296762016843 keys moves eq walked)
end BirchLeaf3x25
namespace BirchLeaf3x26
def keys : List Nat := [23082374434430846027, 9467815340173721273419, 18912548305913011700811, 75580946100348754265163, 94470412031827335119947, 151138809826263077684299, 170028275757741658539083, 226696673552177401103435, 245586139483655981958219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 180 (v := 23082374434430846027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 156 (v := 9467815340173721273419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 159 (v := 18912548305913011700811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 94 (v := 75580946100348754265163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 41 (v := 94470412031827335119947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 49 (v := 151138809826263077684299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 17 (v := 170028275757741658539083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 157 (v := 226696673552177401103435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 140 (v := 245586139483655981958219) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)])]
theorem walked : RowMask.check 23082374434430846027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23082374434430846027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23082374434430846027 keys moves eq walked)
end BirchLeaf3x26
namespace BirchLeaf3x27
def keys : List Nat := [23370604810582557771, 1203962225527993861195, 2384553846245405164619, 3565145466962816468043, 4745737087680227771467, 7106920329115050378315, 9468103570549872985163, 10648695191267284288587, 11829286811984695592011, 13009878432702106895435, 18912836536289163412555, 20093428157006574715979, 21274019777723986019403, 22454611398441397322827, 28357569502028453839947, 29538161122745865143371, 30718752743463276446795, 31899344364180687750219, 75581234330724905976907, 76761825951442317280331, 80303600813594551190603, 94470700262203486831691, 95651291882920898135115, 151139098056639229396043, 152319689677356640699467, 153500281298074052002891, 154680872918791463306315, 155861464539508874609739, 158222647780943697216587, 170028563988117810250827, 171209155608835221554251, 172389747229552632857675, 173570338850270044161099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 190 (v := 23370604810582557771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 165 (v := 1203962225527993861195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 93 (v := 2384553846245405164619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 36 (v := 3565145466962816468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 4 (v := 4745737087680227771467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 68 (v := 7106920329115050378315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 164 (v := 9468103570549872985163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 67 (v := 10648695191267284288587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 66 (v := 11829286811984695592011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 133 (v := 13009878432702106895435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 169 (v := 18912836536289163412555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 106 (v := 20093428157006574715979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 43 (v := 21274019777723986019403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 22 (v := 22454611398441397322827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 182 (v := 28357569502028453839947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 10 (v := 29538161122745865143371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 133 (v := 30718752743463276446795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 18 (v := 31899344364180687750219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 102 (v := 75581234330724905976907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 120 (v := 76761825951442317280331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 114 (v := 80303600813594551190603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 45 (v := 94470700262203486831691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 98 (v := 95651291882920898135115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 59 (v := 151139098056639229396043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 52 (v := 152319689677356640699467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 155 (v := 153500281298074052002891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 85 (v := 154680872918791463306315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 157 (v := 155861464539508874609739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 39 (v := 158222647780943697216587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 26 (v := 170028563988117810250827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 46 (v := 171209155608835221554251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 63 (v := 172389747229552632857675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 165 (v := 173570338850270044161099) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(0, 10), (1, 9), (2, 3), (3, 7), (4, 12), (6, 11), (7, 8), (9, 12), (11, 12)]), (3088, [(0, 10), (1, 9), (2, 3), (3, 7), (4, 12), (6, 11), (7, 8), (9, 12), (11, 12)]), (3136, [(0, 6), (5, 12)]), (3328, [(0, 10), (1, 3), (2, 9), (3, 7), (4, 12), (6, 11), (7, 8), (8, 10), (9, 10), (11, 12)]), (3344, [(0, 9), (1, 8), (2, 10), (3, 4), (4, 11), (5, 10), (6, 12), (7, 11), (8, 9), (11, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (3, 10), (4, 11), (5, 10), (6, 12), (7, 12), (9, 11), (11, 12)])]
theorem walked : RowMask.check 23370604810582557771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23370604810582557771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23370604810582557771 keys moves eq walked)
end BirchLeaf3x27
namespace BirchLeaf3x28
def keys : List Nat := [24235295939037693003, 2385418537373860299851, 4746601778808682906699, 9468968261678328120395, 11830151503113150727243, 18913701227417618547787, 21274884468852441154635, 28358434193156908975179, 75582099021853361112139, 80304465504723006325835, 94471564953331941966923, 151139962747767684531275, 155862329230637329744971, 170029428679246265386059, 226697826473682007950411, 231420192956551653164107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 22 (v := 24235295939037693003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 117 (v := 2385418537373860299851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 25 (v := 4746601778808682906699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 180 (v := 9468968261678328120395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 82 (v := 11830151503113150727243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 0 (v := 18913701227417618547787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 63 (v := 21274884468852441154635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 6 (v := 28358434193156908975179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 121 (v := 75582099021853361112139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 130 (v := 80304465504723006325835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 59 (v := 94471564953331941966923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 81 (v := 151139962747767684531275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 177 (v := 155862329230637329744971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 48 (v := 170029428679246265386059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 178 (v := 226697826473682007950411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 105 (v := 231420192956551653164107) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3328, [(0, 10), (1, 9), (2, 7), (3, 12), (4, 5), (5, 12), (6, 11), (9, 10), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 24235295939037693003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24235295939037693003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24235295939037693003 keys moves eq walked)
end BirchLeaf3x28
