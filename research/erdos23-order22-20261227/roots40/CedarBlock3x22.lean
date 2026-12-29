import Batch005
import Batch006
import Batch007
import Batch015
import Batch022
import Batch027
import Batch033
import Batch050
import Batch059
import Batch075
import Batch088
import Batch114
import Batch123
import Batch166
import Batch167
import Batch173
import Batch175
import Batch177
import Batch181
import Batch197
import Batch203
import Batch213
import Batch217
import Batch234
import Batch235
import Batch248
import Batch256
import Batch267
import Batch273
import Batch285
import Batch305
import Batch306
import Batch307
import Batch312
import Batch318
import Batch319
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x18
def keys : List Nat := [12686949664449561675, 2373870191099272168523, 9457419915403739989067, 11818603156838562595915, 37791618812621611271243, 40152802054056433878091, 75570550675578772980811, 77931733917013595587659, 113349482538535934690379, 115710665779970757297227, 151128414401493096399947, 160573147367232386827339, 188907346264450258109515, 226686278127407419819083, 264465209990364581528651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 98 (v := 12686949664449561675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 12 (v := 2373870191099272168523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 44 (v := 9457419915403739989067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 82 (v := 11818603156838562595915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 46 (v := 37791618812621611271243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 49 (v := 40152802054056433878091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 77 (v := 75570550675578772980811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 120 (v := 77931733917013595587659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 137 (v := 113349482538535934690379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 25 (v := 115710665779970757297227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 0 (v := 151128414401493096399947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 36 (v := 160573147367232386827339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 17 (v := 188907346264450258109515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 168 (v := 226686278127407419819083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 102 (v := 264465209990364581528651) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (288, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1312, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 12686949664449561675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12686949664449561675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12686949664449561675 keys moves eq walked)
end CedarLeaf3x18
namespace CedarLeaf3x19
def keys : List Nat := [13263410416752985163, 1193855031134164288587, 2374446651851575592011, 3555038272568986895435, 9457996376156043412555, 11819179617590866019403, 37792195273373914694731, 40153378514808737301579, 75571127136331076404299, 76751718757048487707723, 77932310377765899011147, 79112901998483310314571, 113350058999288238113867, 115711242240723060720715, 151128990862245399823435, 160573723827984690250827, 188907922725202561533003, 226686854588159723242571, 264465786451116884952139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 124 (v := 13263410416752985163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 190 (v := 1193855031134164288587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 37 (v := 2374446651851575592011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 124 (v := 3555038272568986895435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 66 (v := 9457996376156043412555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 103 (v := 11819179617590866019403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 68 (v := 37792195273373914694731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 64 (v := 40153378514808737301579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 98 (v := 75571127136331076404299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 35 (v := 76751718757048487707723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 131 (v := 77932310377765899011147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 33 (v := 79112901998483310314571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 153 (v := 113350058999288238113867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 29 (v := 115711242240723060720715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 24 (v := 151128990862245399823435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 58 (v := 160573723827984690250827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 37 (v := 188907922725202561533003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 189 (v := 226686854588159723242571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 115 (v := 264465786451116884952139) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (272, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (288, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (304, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1136, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1296, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1312, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1328, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 13263410416752985163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13263410416752985163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13263410416752985163 keys moves eq walked)
end CedarLeaf3x19
namespace CedarLeaf3x20
def keys : List Nat := [18451557187483796555, 75576315283101807215691, 151134179009016130634827, 226692042734930454053963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 124 (v := 18451557187483796555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 51 (v := 75576315283101807215691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 3 (v := 151134179009016130634827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 128 (v := 226692042734930454053963) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18451557187483796555 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18451557187483796555) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18451557187483796555 keys moves eq walked)
end CedarLeaf3x20
namespace CedarLeaf3x21
def keys : List Nat := [19604478692090643531, 2380787720126913250379, 4741970961561735857227, 18909070410170671498315, 23631436893040316712011, 75577468204606414062667, 77938651446041236669515, 80299834687476059276363, 94466934136084994917451, 99189300618954640131147, 151135331930520737481803, 155857698413390382695499, 170024797861999318336587, 174747164344868963550283, 226693195656435060900939, 231415562139304706114635, 245582661587913641755723, 250305028070783286969419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 17 (v := 19604478692090643531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 190 (v := 2380787720126913250379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 74 (v := 4741970961561735857227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 27 (v := 18909070410170671498315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 164 (v := 23631436893040316712011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 130 (v := 75577468204606414062667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 186 (v := 77938651446041236669515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 0 (v := 80299834687476059276363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 155 (v := 94466934136084994917451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 126 (v := 99189300618954640131147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 87 (v := 151135331930520737481803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 113 (v := 155857698413390382695499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 85 (v := 170024797861999318336587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 58 (v := 174747164344868963550283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 12 (v := 226693195656435060900939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 57 (v := 231415562139304706114635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 75 (v := 245582661587913641755723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 191 (v := 250305028070783286969419) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (160, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19604478692090643531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19604478692090643531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19604478692090643531 keys moves eq walked)
end CedarLeaf3x21
namespace CedarLeaf3x22
def keys : List Nat := [20757400196697490507, 4743123883066342704203, 18910223331675278345291, 75578621126111020909643, 94468087057589601764427, 151136484852025344328779, 170025950783503925183563, 226694348577939667747915, 245583814509418248602699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 72 (v := 20757400196697490507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 123 (v := 4743123883066342704203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 69 (v := 18910223331675278345291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 181 (v := 75578621126111020909643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 180 (v := 94468087057589601764427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 138 (v := 151136484852025344328779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 124 (v := 170025950783503925183563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 57 (v := 226694348577939667747915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 94 (v := 245583814509418248602699) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12)]), (1344, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 20757400196697490507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20757400196697490507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20757400196697490507 keys moves eq walked)
end CedarLeaf3x22
