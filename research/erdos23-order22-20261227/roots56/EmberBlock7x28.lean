import Batch007
import Batch012
import Batch016
import Batch028
import Batch033
import Batch036
import Batch038
import Batch051
import Batch056
import Batch062
import Batch065
import Batch067
import Batch097
import Batch100
import Batch105
import Batch106
import Batch108
import Batch115
import Batch120
import Batch125
import Batch129
import Batch132
import Batch139
import Batch141
import Batch144
import Batch145
import Batch146
import Batch157
import Batch158
import Batch159
import Batch160
import Batch161
import Batch167
import Batch181
import Batch188
import Batch193
import Batch207
import Batch210
import Batch235
import Batch248
import Batch256
import Batch262
import Batch277
import Batch280
import Batch307
import Batch312
import Batch315
import Batch316
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x27
def keys : List Nat := [20196111470070629451, 1200787732187481932875, 3561970973622304539723, 4742562594339715843147, 5923154215057127146571, 9464929077209361056843, 10645520697926772360267, 14187295560079006270539, 15367887180796417573963, 28354395008687941911627, 29534986629405353215051, 33076761491557587125323, 34257353112274998428747, 37799127974427232339019, 38979719595144643642443, 41340902836579466249291, 42521494457296877552715, 43702086078014288856139, 47243860940166522766411, 48424452560883934069835, 51966227423036167980107, 53146819043753579283531, 66133326871645103621195, 67313918492362514924619, 70855693354514748834891, 72036284975232160138315, 75578059837384394048587, 80300426320254039262283, 85022792803123684475979, 89745159285993329689675, 103912258734602265330763, 108634625217471910544459, 151135923563298717467723, 155858290046168362681419, 160580656529038007895115, 165303023011907653108811, 179470122460516588749899, 184192488943386233963595, 226693787289213040886859, 231416153772082686100555, 236138520254952331314251, 240860886737821976527947, 255027986186430912169035, 259750352669300557382731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 49 (v := 20196111470070629451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 121 (v := 1200787732187481932875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 3 (v := 3561970973622304539723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 104 (v := 4742562594339715843147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 166 (v := 5923154215057127146571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 46 (v := 9464929077209361056843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 40 (v := 10645520697926772360267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 74 (v := 14187295560079006270539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 82 (v := 15367887180796417573963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 102 (v := 28354395008687941911627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 184 (v := 29534986629405353215051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 147 (v := 33076761491557587125323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 7 (v := 34257353112274998428747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 130 (v := 37799127974427232339019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 141 (v := 38979719595144643642443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 171 (v := 41340902836579466249291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 159 (v := 42521494457296877552715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 71 (v := 43702086078014288856139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 18 (v := 47243860940166522766411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 107 (v := 48424452560883934069835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 191 (v := 51966227423036167980107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 135 (v := 53146819043753579283531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 57 (v := 66133326871645103621195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 93 (v := 67313918492362514924619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 162 (v := 70855693354514748834891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 74 (v := 72036284975232160138315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 160 (v := 75578059837384394048587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 28 (v := 80300426320254039262283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 145 (v := 85022792803123684475979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 147 (v := 89745159285993329689675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 6 (v := 103912258734602265330763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 18 (v := 108634625217471910544459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 119 (v := 151135923563298717467723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 143 (v := 155858290046168362681419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 130 (v := 160580656529038007895115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 108 (v := 165303023011907653108811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 21 (v := 179470122460516588749899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 49 (v := 184192488943386233963595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 38 (v := 226693787289213040886859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 81 (v := 231416153772082686100555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 12 (v := 236138520254952331314251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 76 (v := 240860886737821976527947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 42 (v := 255027986186430912169035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 175 (v := 259750352669300557382731) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (544, [(4, 5)]), (608, [(4, 5)]), (624, [(11, 12)]), (672, [(4, 5)]), (688, [(11, 12)]), (736, [(4, 5)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(11, 12)]), (928, [(4, 5)]), (944, [(11, 12)]), (992, [(4, 5)]), (1008, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 20196111470070629451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20196111470070629451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20196111470070629451 keys moves eq walked)
end EmberLeaf7x27
namespace EmberLeaf7x28
def keys : List Nat := [20484341846222341195, 610780152204927992907, 1201075962563633644619, 3562259203998456251467, 4742850824715867554891, 5333146635074573206603, 5923442445433278858315, 9465217307585512768587, 10645808928302924072011, 13006992169737746678859, 14187583790455157982283, 15368175411172569285707, 28354683239064093623371, 29535274859781504926795, 31896458101216327533643, 33077049721933738837067, 34257641342651150140491, 37799416204803384050763, 38980007825520795354187, 41341191066955617961035, 42521782687673029264459, 43702374308390440567883, 47244149170542674478155, 48424740791260085781579, 50785924032694908388427, 51966515653412319691851, 53147107274129730995275, 66133615102021255332939, 67314206722738666636363, 69675389964173489243211, 70855981584890900546635, 72036573205608311850059, 75578348067760545760331, 80300714550630190974027, 85023081033499836187723, 89745447516369481401419, 103912546964978417042507, 108634913447848062256203, 226694075519589192598603, 231416442002458837812299, 236138808485328483025995, 240861174968198128239691, 255028274416807063880779, 259750640899676709094475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 56 (v := 20484341846222341195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 138 (v := 610780152204927992907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 128 (v := 1201075962563633644619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 10 (v := 3562259203998456251467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 110 (v := 4742850824715867554891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 111 (v := 5333146635074573206603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 172 (v := 5923442445433278858315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 52 (v := 9465217307585512768587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 43 (v := 10645808928302924072011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 114 (v := 13006992169737746678859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 79 (v := 14187583790455157982283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 84 (v := 15368175411172569285707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 108 (v := 28354683239064093623371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 186 (v := 29535274859781504926795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 4 (v := 31896458101216327533643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 150 (v := 33077049721933738837067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 8 (v := 34257641342651150140491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 137 (v := 37799416204803384050763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 147 (v := 38980007825520795354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 176 (v := 41341191066955617961035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 165 (v := 42521782687673029264459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 76 (v := 43702374308390440567883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 24 (v := 47244149170542674478155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 109 (v := 48424740791260085781579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 107 (v := 50785924032694908388427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 2 (v := 51966515653412319691851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 136 (v := 53147107274129730995275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 61 (v := 66133615102021255332939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 95 (v := 67314206722738666636363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 163 (v := 69675389964173489243211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 164 (v := 70855981584890900546635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 75 (v := 72036573205608311850059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 166 (v := 75578348067760545760331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 34 (v := 80300714550630190974027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 147 (v := 85023081033499836187723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 149 (v := 89745447516369481401419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 8 (v := 103912546964978417042507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 20 (v := 108634913447848062256203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 43 (v := 226694075519589192598603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 86 (v := 231416442002458837812299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 14 (v := 236138808485328483025995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 78 (v := 240861174968198128239691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 44 (v := 255028274416807063880779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 177 (v := 259750640899676709094475) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (32, [(4, 5)]), (40, [(4, 5)]), (56, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (88, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (96, [(4, 5)]), (104, [(4, 5)]), (112, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (120, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (240, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5)]), (480, [(4, 5)]), (496, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (520, [(0, 3), (1, 10), (2, 11), (4, 7), (5, 8), (6, 12)]), (536, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (544, [(4, 5)]), (552, [(4, 5)]), (568, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (584, [(0, 3), (1, 10), (2, 11), (4, 7), (5, 8), (6, 12)]), (600, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 10), (8, 11), (9, 12)]), (608, [(4, 5)]), (616, [(4, 5)]), (624, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (632, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (752, [(1, 4), (2, 5), (7, 10), (8, 11), (9, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (928, [(4, 5)]), (992, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2048, [(10, 11)]), (2112, [(10, 11)]), (2176, [(10, 11)]), (2240, [(10, 11)]), (2304, [(10, 11)]), (2368, [(10, 11)]), (2432, [(10, 11)]), (2496, [(10, 11)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 20484341846222341195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20484341846222341195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20484341846222341195 keys moves eq walked)
end EmberLeaf7x28
