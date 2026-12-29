import Batch007
import Batch012
import Batch018
import Batch022
import Batch023
import Batch025
import Batch033
import Batch042
import Batch044
import Batch051
import Batch059
import Batch069
import Batch078
import Batch085
import Batch093
import Batch097
import Batch103
import Batch109
import Batch115
import Batch119
import Batch121
import Batch123
import Batch125
import Batch129
import Batch134
import Batch135
import Batch138
import Batch139
import Batch143
import Batch147
import Batch150
import Batch152
import Batch155
import Batch157
import Batch159
import Batch161
import Batch167
import Batch175
import Batch181
import Batch185
import Batch188
import Batch192
import Batch194
import Batch206
import Batch209
import Batch210
import Batch235
import Batch248
import Batch256
import Batch277
import Batch307
import Batch309
import Batch312
import Batch313
import Batch314
import Batch315
import Batch316
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x18
def keys : List Nat := [19330294443856135243, 609626104802561786955, 1790217725519973090379, 2380513535878678742091, 2970809346237384393803, 7102880018748323955787, 7693175829107029607499, 9464063260183146562635, 11825246501617969169483, 16547612984487614383179, 19499092036281142641739, 21860275277715965248587, 26582641760585610462283, 28353529191661727417419, 30714712433096550024267, 35437078915966195237963, 37798262157401017844811, 38388557967759723496523, 39569149588477134799947, 40159445398835840451659, 40749741209194546103371, 44881811881705485665355, 45472107692064191317067, 47242995123140308272203, 49604178364575130879051, 54326544847444776092747, 57278023899238304351307, 59639207140673126958155, 64361573623542772171851, 66132461054618889126987, 68493644296053711733835, 73216010778923356947531, 75577194020358179554379, 77938377261793002161227, 82660743744662647374923, 85021926986097469981771, 87383110227532292588619, 92105476710401937802315, 103911392917576050836555, 106272576159010873443403, 110994942641880518657099, 226692921472186826392651, 229054104713621648999499, 233776471196491294213195, 236137654437926116820043, 238498837679360939426891, 243221204162230584640587, 255027120369404697674827, 257388303610839520281675, 262110670093709165495371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 5 (v := 19330294443856135243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 124 (v := 609626104802561786955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 50 (v := 1790217725519973090379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 178 (v := 2380513535878678742091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 142 (v := 2970809346237384393803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 186 (v := 7102880018748323955787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 133 (v := 7693175829107029607499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 7 (v := 9464063260183146562635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 189 (v := 11825246501617969169483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 42 (v := 16547612984487614383179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 126 (v := 19499092036281142641739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 60 (v := 21860275277715965248587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 89 (v := 26582641760585610462283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 67 (v := 28353529191661727417419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 79 (v := 30714712433096550024267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 29 (v := 35437078915966195237963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 93 (v := 37798262157401017844811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 83 (v := 38388557967759723496523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 40 (v := 39569149588477134799947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 159 (v := 40159445398835840451659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 70 (v := 40749741209194546103371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 56 (v := 44881811881705485665355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 26 (v := 45472107692064191317067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 180 (v := 47242995123140308272203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 92 (v := 49604178364575130879051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 99 (v := 54326544847444776092747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 183 (v := 57278023899238304351307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 168 (v := 59639207140673126958155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 124 (v := 64361573623542772171851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 39 (v := 66132461054618889126987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 69 (v := 68493644296053711733835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 181 (v := 73216010778923356947531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 120 (v := 75577194020358179554379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 182 (v := 77938377261793002161227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 149 (v := 82660743744662647374923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 125 (v := 85021926986097469981771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 23 (v := 87383110227532292588619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 178 (v := 92105476710401937802315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 181 (v := 103911392917576050836555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 0 (v := 106272576159010873443403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 155 (v := 110994942641880518657099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 2 (v := 226692921472186826392651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 158 (v := 229054104713621648999499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 89 (v := 233776471196491294213195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 185 (v := 236137654437926116820043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 152 (v := 238498837679360939426891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 115 (v := 243221204162230584640587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 25 (v := 255027120369404697674827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 110 (v := 257388303610839520281675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 186 (v := 262110670093709165495371) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (7, 8)]), (48, [(3, 4), (7, 8)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (112, [(3, 4), (7, 8)]), (120, [(11, 12)]), (144, [(3, 4), (7, 8)]), (176, [(3, 4), (7, 8)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 8)]), (256, [(3, 4), (7, 8)]), (288, [(3, 4), (7, 8)]), (320, [(5, 6)]), (328, [(5, 6)]), (352, [(3, 4), (7, 8)]), (448, [(5, 6)]), (528, [(3, 4), (7, 8)]), (560, [(3, 4), (7, 8)]), (568, [(11, 12)]), (576, [(5, 6)]), (584, [(5, 6)]), (592, [(5, 6)]), (600, [(11, 12)]), (624, [(3, 4), (7, 8)]), (632, [(11, 12)]), (656, [(3, 4), (7, 8)]), (688, [(3, 4), (7, 8)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8)]), (768, [(3, 4), (7, 8)]), (800, [(3, 4), (7, 8)]), (832, [(5, 6)]), (840, [(5, 6)]), (864, [(3, 4), (7, 8)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1280, [(3, 4), (7, 8)]), (1312, [(3, 4), (7, 8)]), (1344, [(5, 6)]), (1376, [(3, 4), (7, 8)]), (1472, [(5, 6)]), (2048, [(10, 11)]), (2080, [(10, 11)]), (2112, [(10, 11)]), (2144, [(10, 11)]), (2176, [(10, 11)]), (2208, [(10, 11)]), (2240, [(10, 11)]), (2272, [(10, 11)]), (2304, [(10, 11)]), (2336, [(10, 11)]), (2368, [(10, 11)]), (2400, [(10, 11)]), (2432, [(10, 11)]), (2464, [(10, 11)]), (2496, [(10, 11)]), (2528, [(10, 11)]), (3136, [(5, 6)]), (3264, [(5, 6)]), (3328, [(3, 4), (7, 8)]), (3360, [(3, 4), (7, 8)]), (3392, [(5, 6)]), (3424, [(3, 4), (7, 8)]), (3520, [(5, 6)])]
theorem walked : RowMask.check 19330294443856135243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19330294443856135243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19330294443856135243 keys moves eq walked)
end EmberLeaf5x18
namespace EmberLeaf5x19
def keys : List Nat := [19618524820007846987, 2380801766254830453835, 4741985007689653060683, 9464351490559298274379, 28353817422037879129163, 37798550387777169556555, 40159733629211992163403, 42520916870646814770251, 47243283353516459983947, 66132749284995040838731, 75577482250734331266123, 77938665492169153872971, 80299848733603976479819, 85022215216473621693515, 103911681147952202548299, 151135345976648654685259, 155857712459518299898955, 160580078942387945112651, 179469544873866525967435, 226693209702562978104395, 231415576185432623318091, 236137942668302268531787, 255027408599780849386571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 25 (v := 19618524820007846987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 6 (v := 2380801766254830453835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 82 (v := 4741985007689653060683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 25 (v := 9464351490559298274379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 81 (v := 28353817422037879129163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 110 (v := 37798550387777169556555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 175 (v := 40159733629211992163403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 141 (v := 42520916870646814770251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 1 (v := 47243283353516459983947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 45 (v := 66132749284995040838731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 138 (v := 75577482250734331266123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 188 (v := 77938665492169153872971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 8 (v := 80299848733603976479819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 136 (v := 85022215216473621693515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 189 (v := 103911681147952202548299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 95 (v := 151135345976648654685259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 121 (v := 155857712459518299898955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 109 (v := 160580078942387945112651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 0 (v := 179469544873866525967435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 20 (v := 226693209702562978104395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 65 (v := 231415576185432623318091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 3 (v := 236137942668302268531787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 33 (v := 255027408599780849386571) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8)]), (288, [(11, 12)]), (320, [(5, 6), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (768, [(3, 4), (7, 8)]), (800, [(11, 12)]), (832, [(5, 6), (11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(5, 6), (11, 12)]), (1248, [(11, 12)]), (1280, [(3, 4), (7, 8)]), (1312, [(11, 12)]), (1344, [(5, 6), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(5, 6), (11, 12)]), (1504, [(11, 12)]), (2240, [(5, 6), (11, 12)]), (2304, [(3, 4), (7, 8)]), (2368, [(5, 6), (11, 12)]), (2496, [(5, 6), (11, 12)]), (3264, [(5, 6), (11, 12)]), (3328, [(3, 4), (7, 8)]), (3392, [(5, 6), (11, 12)]), (3520, [(5, 6), (11, 12)])]
theorem walked : RowMask.check 19618524820007846987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19618524820007846987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19618524820007846987 keys moves eq walked)
end EmberLeaf5x19
