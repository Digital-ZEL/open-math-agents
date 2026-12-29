import Batch006
import Batch007
import Batch016
import Batch022
import Batch023
import Batch027
import Batch028
import Batch033
import Batch038
import Batch042
import Batch043
import Batch045
import Batch046
import Batch050
import Batch051
import Batch059
import Batch060
import Batch075
import Batch080
import Batch083
import Batch084
import Batch086
import Batch088
import Batch091
import Batch092
import Batch093
import Batch097
import Batch103
import Batch167
import Batch168
import Batch173
import Batch180
import Batch181
import Batch184
import Batch197
import Batch203
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch256
import Batch260
import Batch267
import Batch270
import Batch271
import Batch273
import Batch276
import Batch277
import Batch279
import Batch306
import Batch307
import Batch312
import Batch318
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf7x24
def keys : List Nat := [18470688416036488267, 75576334414330359907403, 151134198140244683326539, 226692061866159006745675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 154 (v := 18470688416036488267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 81 (v := 75576334414330359907403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 33 (v := 151134198140244683326539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 158 (v := 226692061866159006745675) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18470688416036488267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18470688416036488267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18470688416036488267 keys moves eq walked)
end BirchLeaf7x24
namespace BirchLeaf7x25
def keys : List Nat := [18758918792188200011, 1199350539509599503435, 2379942160227010806859, 3560533780944422110283, 4741125401661833413707, 5921717022379244717131, 7102308643096656020555, 8282900263814067323979, 9463491884531478627403, 11824675125966301234251, 18908224850270769054795, 20088816470988180358219, 21269408091705591661643, 22449999712423002965067, 23630591333140414268491, 24811182953857825571915, 25991774574575236875339, 27172366195292648178763, 28352957816010059482187, 30714141057444882089035, 75576622644706511619147, 76757214265423922922571, 80298989127576156832843, 81479580748293568136267, 94466088576185092473931, 151134486370620835038283, 152315077991338246341707, 153495669612055657645131, 154676261232773068948555, 155856852853490480251979, 157037444474207891555403, 158218036094925302858827, 159398627715642714162251, 160579219336360125465675, 162940402577794948072523, 170023952302099415893067, 171204543922816827196491, 172385135543534238499915, 173565727164251649803339, 179468685267838706320459, 181829868509273528927307, 226692350096535158457419, 231414716579404803671115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 178 (v := 18758918792188200011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 85 (v := 1199350539509599503435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 159 (v := 2379942160227010806859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 173 (v := 3560533780944422110283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 49 (v := 4741125401661833413707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 150 (v := 5921717022379244717131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 170 (v := 7102308643096656020555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 186 (v := 8282900263814067323979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 187 (v := 9463491884531478627403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 179 (v := 11824675125966301234251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 6 (v := 18908224850270769054795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 74 (v := 20088816470988180358219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 174 (v := 21269408091705591661643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 3 (v := 22449999712423002965067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 150 (v := 23630591333140414268491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 51 (v := 24811182953857825571915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 184 (v := 25991774574575236875339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 140 (v := 27172366195292648178763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 56 (v := 28352957816010059482187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 72 (v := 30714141057444882089035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 103 (v := 75576622644706511619147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 85 (v := 76757214265423922922571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 169 (v := 80298989127576156832843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 64 (v := 81479580748293568136267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 144 (v := 94466088576185092473931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 57 (v := 151134486370620835038283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 16 (v := 152315077991338246341707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 108 (v := 153495669612055657645131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 69 (v := 154676261232773068948555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 88 (v := 155856852853490480251979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 126 (v := 157037444474207891555403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 13 (v := 158218036094925302858827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 23 (v := 159398627715642714162251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 81 (v := 160579219336360125465675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 52 (v := 162940402577794948072523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 64 (v := 170023952302099415893067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 28 (v := 171204543922816827196491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 38 (v := 172385135543534238499915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 159 (v := 173565727164251649803339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 169 (v := 179468685267838706320459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 10 (v := 181829868509273528927307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 180 (v := 226692350096535158457419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 37 (v := 231414716579404803671115) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (1296, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 8), (5, 11), (6, 7), (7, 12), (8, 9), (9, 10)]), (1344, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12)]), (1360, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2368, [(0, 3), (1, 6), (2, 8), (4, 11), (5, 10), (7, 12), (10, 11)]), (2384, [(0, 3), (1, 6), (2, 8), (4, 11), (5, 10), (7, 12), (10, 11)]), (2400, [(0, 3), (1, 6), (2, 8), (4, 11), (5, 10), (7, 12), (10, 11)]), (2416, [(0, 3), (1, 6), (2, 8), (4, 11), (5, 10), (7, 12), (10, 11)]), (2496, [(0, 3), (1, 6), (2, 8), (4, 11), (5, 10), (7, 12), (10, 11)]), (2528, [(0, 3), (1, 6), (2, 8), (4, 11), (5, 10), (7, 12), (10, 11)]), (3088, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 11), (5, 8), (6, 7), (7, 12), (8, 9), (9, 10), (10, 11)]), (3152, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 11), (5, 8), (6, 7), (7, 12), (8, 9), (9, 10), (10, 11)]), (3328, [(0, 3), (1, 8), (2, 10), (3, 11), (4, 11), (5, 6), (6, 9), (7, 12), (9, 10), (10, 11)]), (3344, [(0, 3), (1, 8), (2, 10), (3, 11), (4, 11), (5, 6), (6, 9), (7, 12), (9, 10), (10, 11)]), (3392, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)]), (3408, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 18758918792188200011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18758918792188200011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18758918792188200011 keys moves eq walked)
end BirchLeaf7x25
namespace BirchLeaf7x26
def keys : List Nat := [19623609920643335243, 2380806851355465942091, 4741990092790288548939, 9464356575659933762635, 18909089541399224190027, 23631456024268869403723, 28353822507138514617419, 75577487335834966754379, 80299853818704611968075, 94466953267313547609163, 99189319750183192822859, 151135351061749290173515, 155857717544618935387211, 160580084027488580600907, 170024816993227871028299, 174747183476097516241995, 179469549958967161455691, 226693214787663613592651, 231415581270533258806347, 245582680719142194447435, 250305047202011839661131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 32 (v := 19623609920643335243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 13 (v := 2380806851355465942091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 89 (v := 4741990092790288548939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 32 (v := 9464356575659933762635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 40 (v := 18909089541399224190027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 176 (v := 23631456024268869403723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 88 (v := 28353822507138514617419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 145 (v := 75577487335834966754379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 14 (v := 80299853818704611968075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 161 (v := 94466953267313547609163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 131 (v := 99189319750183192822859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 102 (v := 151135351061749290173515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 128 (v := 155857717544618935387211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 116 (v := 160580084027488580600907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 98 (v := 170024816993227871028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 70 (v := 174747183476097516241995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 7 (v := 179469549958967161455691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 27 (v := 226693214787663613592651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 71 (v := 231415581270533258806347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 80 (v := 245582680719142194447435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 2 (v := 250305047202011839661131) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19623609920643335243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19623609920643335243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19623609920643335243 keys moves eq walked)
end BirchLeaf7x26
namespace BirchLeaf7x27
def keys : List Nat := [19911840296795046987, 1200503461014206350411, 2381095081731617653835, 3561686702449028957259, 4742278323166440260683, 5922869943883851564107, 7103461564601262867531, 8284053185318674170955, 9464644806036085474379, 11825828047470908081227, 18909377771775375901771, 20089969392492787205195, 21270561013210198508619, 22451152633927609812043, 23631744254645021115467, 24812335875362432418891, 25992927496079843722315, 27173519116797255025739, 28354110737514666329163, 30715293978949488936011, 75577775566211118466123, 76758367186928529769547, 80300142049080763679819, 81480733669798174983243, 151135639292125441885259, 152316230912842853188683, 155858005774995087098955, 157038597395712498402379, 160580372257864732312651, 170025105223604022740043, 171205696844321434043467, 179469838189343313167435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 46 (v := 19911840296795046987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 118 (v := 1200503461014206350411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 27 (v := 2381095081731617653835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 0 (v := 3561686702449028957259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 102 (v := 4742278323166440260683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 164 (v := 5922869943883851564107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 9 (v := 7103461564601262867531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 5 (v := 8284053185318674170955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 44 (v := 9464644806036085474379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 11 (v := 11825828047470908081227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 51 (v := 18909377771775375901771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 84 (v := 20089969392492787205195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 3 (v := 21270561013210198508619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 11 (v := 22451152633927609812043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 184 (v := 23631744254645021115467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 58 (v := 24812335875362432418891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 5 (v := 25992927496079843722315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 144 (v := 27173519116797255025739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 100 (v := 28354110737514666329163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 91 (v := 30715293978949488936011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 158 (v := 75577775566211118466123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 100 (v := 76758367186928529769547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 26 (v := 80300142049080763679819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 70 (v := 81480733669798174983243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 116 (v := 151135639292125441885259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 31 (v := 152316230912842853188683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 141 (v := 155858005774995087098955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 138 (v := 157038597395712498402379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 128 (v := 160580372257864732312651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 109 (v := 170025105223604022740043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 36 (v := 171205696844321434043467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 19 (v := 179469838189343313167435) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (224, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (448, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (5, 10), (10, 12), (11, 12)]), (1280, [(0, 3), (1, 10), (2, 11), (3, 8), (4, 8), (5, 6), (6, 9), (7, 9), (8, 12)]), (1296, [(0, 3), (1, 10), (2, 11), (3, 8), (4, 8), (5, 6), (6, 9), (7, 9), (8, 12)]), (1344, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12)]), (1360, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2368, [(0, 3), (1, 6), (2, 8), (4, 11), (5, 10), (7, 12), (10, 11)]), (2384, [(0, 3), (1, 6), (2, 8), (4, 11), (5, 10), (7, 12), (10, 11)]), (2496, [(0, 3), (1, 6), (2, 8), (4, 11), (5, 10), (7, 12), (10, 11)]), (3072, [(0, 3), (1, 10), (2, 11), (4, 8), (5, 6), (7, 9), (8, 12), (9, 10), (10, 11), (11, 12)]), (3088, [(0, 3), (1, 10), (2, 11), (4, 8), (5, 6), (7, 9), (8, 12), (9, 10), (10, 11), (11, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 8), (6, 8), (7, 12), (8, 9), (9, 10), (10, 11)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 8), (6, 8), (7, 12), (8, 9), (9, 10), (10, 11)]), (3328, [(0, 3), (1, 8), (2, 10), (3, 11), (4, 11), (5, 6), (6, 9), (7, 12), (9, 10), (10, 11)]), (3344, [(0, 3), (1, 8), (2, 10), (3, 11), (4, 11), (5, 6), (6, 9), (7, 12), (9, 10), (10, 11)]), (3392, [(0, 3), (1, 6), (2, 8), (4, 10), (5, 11), (7, 12), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 19911840296795046987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19911840296795046987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19911840296795046987 keys moves eq walked)
end BirchLeaf7x27
namespace BirchLeaf7x28
def keys : List Nat := [20776531425250182219, 4743143014294895395915, 9465509497164540609611, 18910242462903831037003, 28354975428643121464395, 75578640257339573601355, 80301006740209218815051, 94468106188818154456139, 151136503983253897020491, 160581236948993187447883, 170025969914732477875275, 179470702880471768302667, 226694367709168220439627, 245583833640646801294411]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 97 (v := 20776531425250182219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 146 (v := 4743143014294895395915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 89 (v := 9465509497164540609611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 92 (v := 18910242462903831037003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 135 (v := 28354975428643121464395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 14 (v := 75578640257339573601355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 68 (v := 80301006740209218815051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 189 (v := 94468106188818154456139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 163 (v := 151136503983253897020491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 170 (v := 160581236948993187447883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 147 (v := 170025969914732477875275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 51 (v := 179470702880471768302667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 82 (v := 226694367709168220439627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 102 (v := 245583833640646801294411) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 20776531425250182219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20776531425250182219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20776531425250182219 keys moves eq walked)
end BirchLeaf7x28
