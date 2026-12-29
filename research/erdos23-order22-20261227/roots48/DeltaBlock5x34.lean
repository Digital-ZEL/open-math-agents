import Batch006
import Batch007
import Batch008
import Batch009
import Batch022
import Batch023
import Batch024
import Batch033
import Batch034
import Batch043
import Batch051
import Batch052
import Batch060
import Batch065
import Batch097
import Batch098
import Batch103
import Batch106
import Batch107
import Batch117
import Batch130
import Batch167
import Batch168
import Batch169
import Batch175
import Batch176
import Batch180
import Batch181
import Batch182
import Batch185
import Batch188
import Batch189
import Batch192
import Batch193
import Batch194
import Batch206
import Batch207
import Batch209
import Batch210
import Batch215
import Batch219
import Batch234
import Batch235
import Batch237
import Batch248
import Batch249
import Batch256
import Batch257
import Batch262
import Batch276
import Batch277
import Batch280
import Batch286
import Batch291
import Batch306
import Batch307
import Batch312
import Batch314
import Batch315
import Batch316
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x29
def keys : List Nat := [18447616537809847371, 75576311342452133266507, 151134175068366456685643, 226692038794280780104779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 113 (v := 18447616537809847371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 40 (v := 75576311342452133266507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 184 (v := 151134175068366456685643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 117 (v := 226692038794280780104779) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18447616537809847371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18447616537809847371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18447616537809847371 keys moves eq walked)
end DeltaLeaf5x29
namespace DeltaLeaf5x30
def keys : List Nat := [19600538042416694347, 2380783779477239301195, 4741967020912061908043, 9464333503781707121739, 14186699986651352335435, 28353799435260287976523, 33076165918129933190219, 75577464263956740113483, 77938647505391562720331, 80299830746826385327179, 85022197229696030540875, 89744563712565675754571, 103911663161174611395659, 108634029644044256609355, 151135327989871063532619, 155857694472740708746315, 160580060955610353960011, 165302427438479999173707, 179469526887088934814795, 184191893369958580028491, 226693191715785386951755, 231415558198655032165451, 236137924681524677379147, 240860291164394322592843, 255027390613003258233931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 11 (v := 19600538042416694347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 184 (v := 2380783779477239301195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 68 (v := 4741967020912061908043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 13 (v := 9464333503781707121739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 51 (v := 14186699986651352335435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 72 (v := 28353799435260287976523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 132 (v := 33076165918129933190219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 124 (v := 75577464263956740113483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 185 (v := 77938647505391562720331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 187 (v := 80299830746826385327179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 129 (v := 85022197229696030540875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 136 (v := 89744563712565675754571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 184 (v := 103911663161174611395659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 9 (v := 108634029644044256609355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 81 (v := 151135327989871063532619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 107 (v := 155857694472740708746315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 98 (v := 160580060955610353960011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 86 (v := 165302427438479999173707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 184 (v := 179469526887088934814795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 34 (v := 184191893369958580028491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 6 (v := 226693191715785386951755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 52 (v := 231415558198655032165451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 189 (v := 236137924681524677379147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 65 (v := 240860291164394322592843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 28 (v := 255027390613003258233931) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(11, 12)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1504, [(11, 12)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3520, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11), (8, 12), (9, 12)])]
theorem walked : RowMask.check 19600538042416694347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19600538042416694347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19600538042416694347 keys moves eq walked)
end DeltaLeaf5x30
namespace DeltaLeaf5x31
def keys : List Nat := [20753459547023541323, 4743119942416668755019, 9465486425286313968715, 28354952356764894823499, 75578617185461346960459, 80300983668330992174155, 85023350151200637387851, 103912816082679218242635, 151136480911375670379595, 160581213877114960806987, 179470679808593541661771, 226694344637289993798731, 236139077603029284226123, 255028543534507865080907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 61 (v := 20753459547023541323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 113 (v := 4743119942416668755019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 56 (v := 9465486425286313968715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 111 (v := 28354952356764894823499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 170 (v := 75578617185461346960459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 37 (v := 80300983668330992174155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 151 (v := 85023350151200637387851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 11 (v := 103912816082679218242635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 127 (v := 151136480911375670379595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 137 (v := 160581213877114960806987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 27 (v := 179470679808593541661771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 46 (v := 226694344637289993798731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 17 (v := 236139077603029284226123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 46 (v := 255028543534507865080907) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 20753459547023541323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20753459547023541323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20753459547023541323 keys moves eq walked)
end DeltaLeaf5x31
namespace DeltaLeaf5x32
def keys : List Nat := [21906381051630388299, 2383089622486452995147, 4744272863921275601995, 7105456105356098208843, 9466639346790920815691, 11827822588225743422539, 28356105278269501670475, 30717288519704324277323, 75579770106965953807435, 77940953348400776414283, 80302136589835599021131, 82663319831270421627979, 85024503072705244234827, 87385686314140066841675, 103913969004183825089611, 106275152245618647696459, 151137633832880277226571, 160582366798619567653963, 179471832730098148508747, 226695497558794600645707, 236140230524533891073099, 255029696456012471927883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 118 (v := 21906381051630388299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 55 (v := 2383089622486452995147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 165 (v := 4744272863921275601995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 34 (v := 7105456105356098208843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 107 (v := 9466639346790920815691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 34 (v := 11827822588225743422539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 150 (v := 28356105278269501670475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 108 (v := 30717288519704324277323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 35 (v := 75579770106965953807435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 7 (v := 77940953348400776414283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 87 (v := 80302136589835599021131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 159 (v := 82663319831270421627979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 182 (v := 85024503072705244234827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 27 (v := 87385686314140066841675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 29 (v := 103913969004183825089611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 3 (v := 106275152245618647696459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 182 (v := 151137633832880277226571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 186 (v := 160582366798619567653963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 64 (v := 179471832730098148508747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 101 (v := 226695497558794600645707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 48 (v := 236140230524533891073099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 64 (v := 255029696456012471927883) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 21906381051630388299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21906381051630388299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21906381051630388299 keys moves eq walked)
end DeltaLeaf5x32
namespace DeltaLeaf5x33
def keys : List Nat := [36894360611519398987, 75594758086525842818123, 151152621812440166237259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 164 (v := 36894360611519398987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 49 (v := 75594758086525842818123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 17 (v := 151152621812440166237259) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36894360611519398987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36894360611519398987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36894360611519398987 keys moves eq walked)
end DeltaLeaf5x33
namespace DeltaLeaf5x34
def keys : List Nat := [38047282116126245963, 2399230523550948852811, 4760413764985771459659, 9482780247855416673355, 14205146730725061887051, 28372246179333997528139, 33094612662203642741835, 37816979145073287955531, 42539345627942933169227, 75595911008030449665099, 77957094249465272271947, 80318277490900094878795, 85040643973769740092491, 89763010456639385306187, 103930109905248320947275, 108652476388117966160971, 113374842870987611374667, 118097209353857256588363, 151153774733944773084235, 155876141216814418297931, 160598507699684063511627, 165320874182553708725323, 179487973631162644366411, 184210340114032289580107, 188932706596901934793803, 193655073079771580007499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 63 (v := 38047282116126245963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 46 (v := 2399230523550948852811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 154 (v := 4760413764985771459659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 118 (v := 9482780247855416673355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 184 (v := 14205146730725061887051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 123 (v := 28372246179333997528139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 35 (v := 33094612662203642741835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 18 (v := 37816979145073287955531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 138 (v := 42539345627942933169227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 108 (v := 75595911008030449665099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 58 (v := 77957094249465272271947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 42 (v := 80318277490900094878795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 118 (v := 85040643973769740092491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 28 (v := 89763010456639385306187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 127 (v := 103930109905248320947275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 80 (v := 108652476388117966160971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 31 (v := 113374842870987611374667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 168 (v := 118097209353857256588363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 107 (v := 151153774733944773084235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 58 (v := 155876141216814418297931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 94 (v := 160598507699684063511627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 147 (v := 165320874182553708725323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 116 (v := 179487973631162644366411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 69 (v := 184210340114032289580107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 26 (v := 188932706596901934793803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 141 (v := 193655073079771580007499) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(11, 12)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1504, [(11, 12)]), (1568, [(11, 12)]), (1632, [(11, 12)]), (2304, [(7, 8)]), (2368, [(7, 8)])]
theorem walked : RowMask.check 38047282116126245963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38047282116126245963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38047282116126245963 keys moves eq walked)
end DeltaLeaf5x34
