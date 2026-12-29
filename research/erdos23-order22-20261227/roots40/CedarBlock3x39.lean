import Batch010
import Batch017
import Batch024
import Batch025
import Batch053
import Batch061
import Batch118
import Batch125
import Batch170
import Batch174
import Batch176
import Batch215
import Batch217
import Batch238
import Batch244
import Batch287
import Batch289
import Group00
import Group01
import Group02
import Group03
import Group06
import Group07
import Group13
import Group17
import Group18
import Group21
import Group22
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x36
def keys : List Nat := [48427516307261817931, 37827359379264423527499, 75606291242221585237067, 113385223105178746946635, 151164154968135908656203, 188943086831093070365771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 123 (v := 48427516307261817931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 22 (v := 37827359379264423527499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 103 (v := 75606291242221585237067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 168 (v := 113385223105178746946635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 158 (v := 151164154968135908656203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 18 (v := 188943086831093070365771) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (192, [(11, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)])]
theorem walked : RowMask.check 48427516307261817931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48427516307261817931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48427516307261817931 keys moves eq walked)
end CedarLeaf3x36
namespace CedarLeaf3x37
def keys : List Nat := [49003977059565241419, 1229595597776976544843, 2410187218494387848267, 9493736942798855668811, 11854920184233678275659, 37827935840016726950987, 40189119081451549557835, 75606867702973888660555, 76787459323691299963979, 77968050944408711267403, 113385799565931050370123, 115746982807365872976971, 151164731428888212079691, 153525914670323034686539, 188943663291845373789259, 191304846533280196396107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 139 (v := 49003977059565241419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 159 (v := 1229595597776976544843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 187 (v := 2410187218494387848267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 109 (v := 9493736942798855668811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 62 (v := 11854920184233678275659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 35 (v := 37827935840016726950987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 13 (v := 40189119081451549557835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 112 (v := 75606867702973888660555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 43 (v := 76787459323691299963979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 142 (v := 77968050944408711267403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 175 (v := 113385799565931050370123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 69 (v := 115746982807365872976971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 173 (v := 151164731428888212079691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 101 (v := 153525914670323034686539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 29 (v := 188943663291845373789259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 36 (v := 191304846533280196396107) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (272, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (288, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1072, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1136, [(11, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1296, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1312, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)])]
theorem walked : RowMask.check 49003977059565241419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49003977059565241419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49003977059565241419 keys moves eq walked)
end CedarLeaf3x37
namespace CedarLeaf3x38
def keys : List Nat := [49580437811868664907, 2410763679246691271755, 37828512300769030374475, 40189695542203852981323, 75607444163726192084043, 77968627405161014690891, 113386376026683353793611, 115747559268118176400459, 151165307889640515503179, 188944239752597677212747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 145 (v := 49580437811868664907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 1 (v := 2410763679246691271755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 40 (v := 37828512300769030374475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 17 (v := 40189695542203852981323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 115 (v := 75607444163726192084043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 144 (v := 77968627405161014690891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 178 (v := 113386376026683353793611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 70 (v := 115747559268118176400459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 178 (v := 151165307889640515503179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 34 (v := 188944239752597677212747) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (160, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (288, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1312, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)])]
theorem walked : RowMask.check 49580437811868664907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49580437811868664907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49580437811868664907 keys moves eq walked)
end CedarLeaf3x38
namespace CedarLeaf3x39
def keys : List Nat := [50156898564172088395, 1230748519281583391819, 2411340139998994695243, 3591931760716405998667, 9494889864303462515787, 11856073105738285122635, 37829088761521333797963, 40190272002956156404811, 75608020624478495507531, 76788612245195906810955, 77969203865913318114379, 79149795486630729417803, 113386952487435657217099, 115748135728870479823947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 72 (v := 50156898564172088395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 73 (v := 1230748519281583391819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 56 (v := 2411340139998994695243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 35 (v := 3591931760716405998667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 22 (v := 9494889864303462515787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 10 (v := 11856073105738285122635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 17 (v := 37829088761521333797963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 91 (v := 40190272002956156404811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 93 (v := 75608020624478495507531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 41 (v := 76788612245195906810955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 63 (v := 77969203865913318114379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 77 (v := 79149795486630729417803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 83 (v := 113386952487435657217099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 5 (v := 115748135728870479823947) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (112, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (256, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (272, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (288, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (304, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (608, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1136, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1280, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1296, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1312, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1328, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 50156898564172088395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50156898564172088395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50156898564172088395 keys moves eq walked)
end CedarLeaf3x39
