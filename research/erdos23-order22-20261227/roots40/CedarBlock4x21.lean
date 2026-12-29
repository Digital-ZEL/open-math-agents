import Batch006
import Batch007
import Batch016
import Batch022
import Batch027
import Batch032
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch051
import Batch059
import Batch074
import Batch075
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch093
import Batch114
import Batch115
import Batch129
import Batch138
import Batch166
import Batch167
import Batch175
import Batch180
import Batch181
import Batch185
import Batch188
import Batch192
import Batch197
import Batch201
import Batch203
import Batch205
import Batch214
import Batch219
import Batch222
import Batch234
import Batch235
import Batch240
import Batch248
import Batch250
import Batch256
import Batch267
import Batch285
import Batch306
import Batch307
import Batch312
import Batch315
import Batch318
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf4x17
def keys : List Nat := [15277075803104805963, 1195868696520516109387, 2376460317237927412811, 3557051937955338716235, 4737643558672750019659, 5918235179390161323083, 7098826800107572626507, 8279418420824983929931, 9460010041542395233355, 11821193282977217840203, 18904743007281685660747, 20085334627999096964171, 21265926248716508267595, 22446517869433919571019, 23627109490151330874443, 24807701110868742177867, 25988292731586153481291, 27168884352303564784715, 37794208938760266515531, 42516575421629911729227, 47238941904499556942923, 75573140801717428225099, 77934324043152250831947, 80295507284587073438795, 82656690526021896045643, 85017873767456718652491, 87379057008891541259339, 94462606733196009079883, 96823789974630831686731, 99184973216065654293579, 101546156457500476900427, 113352072664674589934667, 118074439147544235148363, 122796805630413880362059, 151131004527631751644235, 152311596148349162947659, 155853371010501396857931, 157033962631218808161355, 226688868253546075063371, 231411234736415720277067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 37 (v := 15277075803104805963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 31 (v := 1195868696520516109387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 99 (v := 2376460317237927412811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 135 (v := 3557051937955338716235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 187 (v := 4737643558672750019659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 114 (v := 5918235179390161323083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 126 (v := 7098826800107572626507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 167 (v := 8279418420824983929931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 130 (v := 9460010041542395233355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 141 (v := 11821193282977217840203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 164 (v := 18904743007281685660747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 58 (v := 20085334627999096964171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 151 (v := 21265926248716508267595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 184 (v := 22446517869433919571019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 134 (v := 23627109490151330874443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 42 (v := 24807701110868742177867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 172 (v := 25988292731586153481291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 136 (v := 27168884352303564784715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 162 (v := 37794208938760266515531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 67 (v := 42516575421629911729227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 118 (v := 47238941904499556942923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 178 (v := 75573140801717428225099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 154 (v := 77934324043152250831947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 129 (v := 80295507284587073438795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 131 (v := 82656690526021896045643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 78 (v := 85017873767456718652491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 15 (v := 87379057008891541259339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 122 (v := 94462606733196009079883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 118 (v := 96823789974630831686731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 105 (v := 99184973216065654293579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 72 (v := 101546156457500476900427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 24 (v := 113352072664674589934667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 61 (v := 118074439147544235148363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 9 (v := 122796805630413880362059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 122 (v := 151131004527631751644235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 186 (v := 152311596148349162947659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 57 (v := 155853371010501396857931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 111 (v := 157033962631218808161355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 70 (v := 226688868253546075063371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 14 (v := 231411234736415720277067) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (224, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (384, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (416, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (1216, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (1248, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (1408, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1440, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1728, [(0, 7), (3, 4), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 5), (3, 4), (4, 8), (5, 12), (6, 9), (7, 11), (9, 12), (10, 12)]), (2624, [(0, 3), (1, 9), (2, 11), (4, 6), (5, 10), (6, 10), (7, 12), (9, 10)]), (3584, [(0, 3), (1, 9), (2, 11), (4, 10), (5, 6), (7, 12), (9, 10)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 15277075803104805963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15277075803104805963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15277075803104805963 keys moves eq walked)
end CedarLeaf4x17
namespace CedarLeaf4x18
def keys : List Nat := [16141766931559941195, 37795073629888721650763, 75574005492845883360331, 113352937355803045069899, 151131869218760206779467, 188910801081717368489035, 226689732944674530198603, 264468664807631691908171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 55 (v := 16141766931559941195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 177 (v := 37795073629888721650763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 191 (v := 75574005492845883360331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 34 (v := 113352937355803045069899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 139 (v := 151131869218760206779467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 136 (v := 188910801081717368489035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 83 (v := 226689732944674530198603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 169 (v := 264468664807631691908171) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (128, [(3, 4), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (256, [(0, 8), (3, 11), (4, 9), (5, 12), (9, 11), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(3, 4), (6, 7)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (640, [(3, 4), (6, 7)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1152, [(3, 4), (6, 7)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1280, [(0, 8), (3, 11), (4, 9), (5, 12), (9, 11), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1408, [(3, 4), (6, 7)]), (1472, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1664, [(3, 4), (6, 7)]), (1728, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 16141766931559941195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16141766931559941195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16141766931559941195 keys moves eq walked)
end CedarLeaf4x18
namespace CedarLeaf4x19
def keys : List Nat := [17294688436166788171, 2378477929870989395019, 37796226551393328497739, 75575158414350490207307, 77936341655785312814155, 113354090277307651916875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 86 (v := 17294688436166788171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 122 (v := 2378477929870989395019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 13 (v := 37796226551393328497739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 21 (v := 75575158414350490207307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 163 (v := 77936341655785312814155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 54 (v := 113354090277307651916875) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (128, [(3, 4), (6, 7)]), (160, [(3, 4), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (256, [(0, 8), (3, 11), (4, 9), (5, 12), (9, 11), (10, 11), (11, 12)]), (288, [(0, 8), (3, 11), (4, 9), (5, 12), (9, 11), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(3, 4), (6, 7)]), (416, [(3, 4), (6, 7)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (640, [(3, 4), (6, 7)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1152, [(3, 4), (6, 7)]), (1184, [(3, 4), (6, 7)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1280, [(0, 8), (3, 11), (4, 9), (5, 12), (9, 11), (10, 11), (11, 12)]), (1312, [(0, 8), (3, 11), (4, 9), (5, 12), (9, 11), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1408, [(3, 4), (6, 7)]), (1440, [(3, 4), (6, 7)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1664, [(3, 4), (6, 7)]), (1728, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2048, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 5), (5, 12), (8, 11), (9, 11), (10, 12)]), (2560, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 5), (5, 12), (8, 11), (9, 11), (10, 12)]), (3072, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 5), (5, 12), (8, 11), (9, 11), (10, 12)]), (3584, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 5), (5, 12), (8, 11), (9, 11), (10, 12)])]
theorem walked : RowMask.check 17294688436166788171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17294688436166788171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17294688436166788171 keys moves eq walked)
end CedarLeaf4x19
namespace CedarLeaf4x20
def keys : List Nat := [18447609940773635147, 75576311335855097054283, 151134175061769420473419, 226692038787683743892555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 112 (v := 18447609940773635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 39 (v := 75576311335855097054283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 183 (v := 151134175061769420473419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 116 (v := 226692038787683743892555) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18447609940773635147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18447609940773635147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18447609940773635147 keys moves eq walked)
end CedarLeaf4x20
namespace CedarLeaf4x21
def keys : List Nat := [20753452949987329099, 4743119935819632542795, 9465486418689277756491, 18910219384428568183883, 75578617178864310748235, 80300983661733955961931, 85023350144603601175627, 94468083110342891603019, 151136480904778634167371, 160581213870517924594763, 170025946836257215022155, 226694344630692957586507, 236139077596432248013899, 245583810562171538441291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 60 (v := 20753452949987329099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 112 (v := 4743119935819632542795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 55 (v := 9465486418689277756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 63 (v := 18910219384428568183883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 169 (v := 75578617178864310748235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 36 (v := 80300983661733955961931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 150 (v := 85023350144603601175627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 174 (v := 94468083110342891603019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 126 (v := 151136480904778634167371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 136 (v := 160581213870517924594763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 118 (v := 170025946836257215022155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 45 (v := 226694344630692957586507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 16 (v := 236139077596432248013899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 88 (v := 245583810562171538441291) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(3, 4), (6, 7), (11, 12)]), (448, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(3, 4), (6, 7), (11, 12)]), (1472, [(11, 12)]), (2432, [(3, 4), (6, 7), (11, 12)]), (3456, [(3, 4), (6, 7), (11, 12)])]
theorem walked : RowMask.check 20753452949987329099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20753452949987329099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20753452949987329099 keys moves eq walked)
end CedarLeaf4x21
