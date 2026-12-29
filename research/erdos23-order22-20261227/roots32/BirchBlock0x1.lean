import Batch000
import Batch011
import Batch018
import Batch039
import Batch067
import Batch070
import Batch081
import Batch091
import Batch108
import Batch147
import Batch151
import Batch155
import Batch161
import Batch224
import Batch225
import Batch226
import Batch228
import Batch239
import Batch241
import Batch250
import Batch263
import Batch264
import Batch270
import Batch274
import Batch280
import Batch297
import Batch299
import Batch301
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x0
def keys : List Nat := [1057600802161739, 151115728509429449000011]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 8 (v := 1057600802161739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 134 (v := 151115728509429449000011) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 1057600802161739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1057600802161739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1057600802161739 keys moves eq walked)
end BirchLeaf0x0
namespace BirchLeaf0x1
def keys : List Nat := [73115194840089675, 147647067784516502603, 295221020374192915531, 2361256356629662696523, 7083622839499307910219, 16528355805238598337611, 18889539046673420944459, 21250722288108243551307, 25973088770977888765003, 35417821736717179192395, 56668470909630582654027, 59029654151065405260875, 63752020633935050474571, 73196753599674340901963, 132226334635544906073163, 134587517876979728680011, 139309884359849373893707, 148754617325588664321099, 151115800567023486927947, 151410948472202839753803, 153476983808458309534795, 158199350291327954748491, 167644083257067245175883, 170005266498502067782731, 172366449739936890389579, 177088816222806535603275, 186533549188545826030667, 207784198361459229492299, 210145381602894052099147, 214867748085763697312843, 224312481051502987740235, 283342062087373552911435, 285703245328808375518283, 290425611811678020731979, 299870344777417311159371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 60 (v := 73115194840089675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 123 (v := 147647067784516502603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 131 (v := 295221020374192915531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 65 (v := 2361256356629662696523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 162 (v := 7083622839499307910219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 134 (v := 16528355805238598337611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 100 (v := 18889539046673420944459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 50 (v := 21250722288108243551307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 130 (v := 25973088770977888765003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 45 (v := 35417821736717179192395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 167 (v := 56668470909630582654027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 140 (v := 59029654151065405260875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 19 (v := 63752020633935050474571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 79 (v := 73196753599674340901963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 88 (v := 132226334635544906073163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 94 (v := 134587517876979728680011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 47 (v := 139309884359849373893707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 123 (v := 148754617325588664321099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 190 (v := 151115800567023486927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 140 (v := 151410948472202839753803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 115 (v := 153476983808458309534795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 178 (v := 158199350291327954748491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 57 (v := 167644083257067245175883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 32 (v := 170005266498502067782731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 65 (v := 172366449739936890389579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 58 (v := 177088816222806535603275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 101 (v := 186533549188545826030667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 81 (v := 207784198361459229492299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 12 (v := 210145381602894052099147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 176 (v := 214867748085763697312843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 117 (v := 224312481051502987740235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 40 (v := 283342062087373552911435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 116 (v := 285703245328808375518283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 148 (v := 290425611811678020731979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 50 (v := 299870344777417311159371) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(6, [(11, 12)]), (8, [(2, 3)]), (10, [(11, 12)]), (12, [(1, 2), (11, 12)]), (14, [(11, 12)]), (16, [(3, 4)]), (18, [(11, 12)]), (20, [(3, 4)]), (22, [(11, 12)]), (24, [(2, 3)]), (26, [(11, 12)]), (28, [(1, 2), (11, 12)]), (30, [(11, 12)]), (34, [(11, 12)]), (36, [(1, 2), (11, 12)]), (38, [(11, 12)]), (40, [(2, 3)]), (42, [(11, 12)]), (44, [(1, 2), (11, 12)]), (46, [(11, 12)]), (48, [(3, 4)]), (50, [(11, 12)]), (52, [(3, 4)]), (54, [(11, 12)]), (56, [(2, 3)]), (58, [(11, 12)]), (60, [(1, 2), (11, 12)]), (62, [(11, 12)]), (64, [(5, 6)]), (66, [(11, 12)]), (68, [(5, 6)]), (70, [(11, 12)]), (72, [(5, 6)]), (74, [(11, 12)]), (76, [(5, 6)]), (78, [(11, 12)]), (80, [(5, 6)]), (82, [(11, 12)]), (84, [(5, 6)]), (86, [(11, 12)]), (88, [(5, 6)]), (90, [(11, 12)]), (92, [(5, 6)]), (94, [(11, 12)]), (98, [(11, 12)]), (100, [(1, 2), (11, 12)]), (102, [(11, 12)]), (104, [(2, 3)]), (106, [(11, 12)]), (108, [(1, 2), (11, 12)]), (110, [(11, 12)]), (112, [(3, 4)]), (114, [(11, 12)]), (116, [(3, 4)]), (118, [(11, 12)]), (120, [(2, 3)]), (122, [(11, 12)]), (124, [(1, 2), (11, 12)]), (126, [(11, 12)]), (128, [(6, 7)]), (130, [(11, 12)]), (132, [(6, 7)]), (134, [(11, 12)]), (136, [(6, 7)]), (138, [(11, 12)]), (140, [(6, 7)]), (142, [(11, 12)]), (144, [(6, 7)]), (146, [(11, 12)]), (148, [(6, 7)]), (150, [(11, 12)]), (152, [(6, 7)]), (154, [(11, 12)]), (156, [(6, 7)]), (158, [(11, 12)]), (160, [(6, 7)]), (162, [(11, 12)]), (164, [(6, 7)]), (166, [(11, 12)]), (168, [(6, 7)]), (170, [(11, 12)]), (172, [(6, 7)]), (174, [(11, 12)]), (176, [(6, 7)]), (178, [(11, 12)]), (180, [(6, 7)]), (182, [(11, 12)]), (184, [(6, 7)]), (186, [(11, 12)]), (188, [(6, 7)]), (190, [(11, 12)]), (192, [(5, 6)]), (194, [(11, 12)]), (196, [(5, 6)]), (198, [(11, 12)]), (200, [(5, 6)]), (202, [(11, 12)]), (204, [(5, 6)]), (206, [(11, 12)]), (208, [(5, 6)]), (210, [(11, 12)]), (212, [(5, 6)]), (214, [(11, 12)]), (216, [(5, 6)]), (218, [(11, 12)]), (220, [(5, 6)]), (222, [(11, 12)]), (226, [(11, 12)]), (228, [(1, 2), (11, 12)]), (230, [(11, 12)]), (232, [(2, 3)]), (234, [(11, 12)]), (236, [(1, 2), (11, 12)]), (238, [(11, 12)]), (240, [(3, 4)]), (242, [(11, 12)]), (244, [(3, 4)]), (246, [(11, 12)]), (248, [(2, 3)]), (250, [(11, 12)]), (252, [(1, 2), (11, 12)]), (254, [(11, 12)]), (320, [(5, 6)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (832, [(5, 6)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1760, [(8, 9)]), (1856, [(5, 6)]), (1920, [(6, 7)]), (1952, [(6, 7)]), (1984, [(5, 6)]), (2056, [(2, 3)]), (2060, [(1, 2), (11, 12)]), (2064, [(3, 4)]), (2068, [(3, 4)]), (2072, [(2, 3)]), (2076, [(1, 2), (11, 12)]), (2084, [(1, 2), (11, 12)]), (2088, [(2, 3)]), (2092, [(1, 2), (11, 12)]), (2096, [(3, 4)]), (2100, [(3, 4)]), (2104, [(2, 3)]), (2108, [(1, 2), (11, 12)]), (2112, [(5, 6)]), (2116, [(5, 6)]), (2120, [(5, 6)]), (2124, [(5, 6)]), (2128, [(5, 6)]), (2132, [(5, 6)]), (2136, [(5, 6)]), (2140, [(5, 6)]), (2148, [(1, 2), (11, 12)]), (2152, [(2, 3)]), (2156, [(1, 2), (11, 12)]), (2160, [(3, 4)]), (2164, [(3, 4)]), (2168, [(2, 3)]), (2172, [(1, 2), (11, 12)]), (2176, [(6, 7)]), (2180, [(6, 7)]), (2184, [(6, 7)]), (2188, [(6, 7)]), (2192, [(6, 7)]), (2196, [(6, 7)]), (2200, [(6, 7)]), (2204, [(6, 7)]), (2208, [(6, 7)]), (2212, [(6, 7)]), (2216, [(6, 7)]), (2220, [(6, 7)]), (2224, [(6, 7)]), (2228, [(6, 7)]), (2232, [(6, 7)]), (2236, [(6, 7)]), (2240, [(5, 6)]), (2244, [(5, 6)]), (2248, [(5, 6)]), (2252, [(5, 6)]), (2256, [(5, 6)]), (2260, [(5, 6)]), (2264, [(5, 6)]), (2268, [(5, 6)]), (2276, [(1, 2), (11, 12)]), (2280, [(2, 3)]), (2284, [(1, 2), (11, 12)]), (2288, [(3, 4)]), (2292, [(3, 4)]), (2296, [(2, 3)]), (2300, [(1, 2), (11, 12)]), (2368, [(5, 6)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(5, 6)]), (2560, [(8, 9)]), (2592, [(8, 9)]), (2624, [(8, 9)]), (2656, [(8, 9)]), (2688, [(8, 9)]), (2720, [(8, 9)]), (2752, [(8, 9)]), (2784, [(8, 9)]), (2880, [(5, 6)]), (2944, [(6, 7)]), (2976, [(6, 7)]), (3008, [(5, 6)]), (3072, [(9, 10)]), (3104, [(9, 10)]), (3136, [(9, 10)]), (3168, [(9, 10)]), (3200, [(9, 10)]), (3232, [(9, 10)]), (3264, [(9, 10)]), (3296, [(9, 10)]), (3328, [(9, 10)]), (3360, [(9, 10)]), (3392, [(9, 10)]), (3424, [(9, 10)]), (3456, [(9, 10)]), (3488, [(9, 10)]), (3520, [(9, 10)]), (3552, [(9, 10)]), (3584, [(8, 9)]), (3616, [(8, 9)]), (3648, [(8, 9)]), (3680, [(8, 9)]), (3712, [(8, 9)]), (3744, [(8, 9)]), (3776, [(8, 9)]), (3808, [(8, 9)]), (3904, [(5, 6)]), (3968, [(6, 7)]), (4000, [(6, 7)]), (4032, [(5, 6)])]
theorem walked : RowMask.check 73115194840089675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 73115194840089675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 73115194840089675 keys moves eq walked)
end BirchLeaf0x1
