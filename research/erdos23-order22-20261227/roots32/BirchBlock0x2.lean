import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch039
import Batch044
import Batch067
import Batch069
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
import Batch229
import Batch239
import Batch241
import Batch244
import Batch250
import Batch252
import Batch263
import Batch264
import Batch270
import Batch274
import Batch280
import Batch297
import Batch299
import Batch301
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x2
def keys : List Nat := [217230382915945547, 147791182972592358475, 442939088151945184331, 590513040741621597259, 738086993331298010187, 1771104661459032900683, 2361400471817738552395, 2508974424407414965323, 2951696282176444204107, 7083766954687383766091, 7231340907277060179019, 7674062765046089417803, 16528499920426674193483, 16676073873016350606411, 17118795730785379845195, 18889683161861496800331, 21250866403296319407179, 25973232886165964620875, 35417965851905255048267, 56668615024818658509899, 59029798266253481116747, 63752164749123126330443, 73196897714862416757835, 132226478750732981929035, 134587661992167804535883, 139310028475037449749579, 148754761440776740176971, 151115944682211562783819, 151706240492570268435531, 152886832113287679738955, 153477127923646385390667, 154067423734005091042379, 158199494406516030604363, 158789790216874736256075, 167644227372255321031755, 168234523182614026683467, 170005410613690143638603, 172366593855124966245451, 177088960337994611459147, 186533693303733901886539, 207784342476647305348171, 210145525718082127955019, 214867892200951773168715, 224312625166691063596107, 283342206202561628767307, 285703389443996451374155, 290425755926866096587851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 67 (v := 217230382915945547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 124 (v := 147791182972592358475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 141 (v := 442939088151945184331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 151 (v := 590513040741621597259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 22 (v := 738086993331298010187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 9 (v := 1771104661459032900683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 71 (v := 2361400471817738552395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 51 (v := 2508974424407414965323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 70 (v := 2951696282176444204107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 168 (v := 7083766954687383766091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 83 (v := 7231340907277060179019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 95 (v := 7674062765046089417803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 138 (v := 16528499920426674193483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 157 (v := 16676073873016350606411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 163 (v := 17118795730785379845195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 105 (v := 18889683161861496800331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 52 (v := 21250866403296319407179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 131 (v := 25973232886165964620875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 48 (v := 35417965851905255048267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 170 (v := 56668615024818658509899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 142 (v := 59029798266253481116747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 20 (v := 63752164749123126330443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 82 (v := 73196897714862416757835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 90 (v := 132226478750732981929035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 95 (v := 134587661992167804535883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 48 (v := 139310028475037449749579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 124 (v := 148754761440776740176971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 5 (v := 151115944682211562783819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 150 (v := 151706240492570268435531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 96 (v := 152886832113287679738955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 121 (v := 153477127923646385390667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 132 (v := 154067423734005091042379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 184 (v := 158199494406516030604363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 123 (v := 158789790216874736256075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 61 (v := 167644227372255321031755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 187 (v := 168234523182614026683467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 37 (v := 170005410613690143638603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 67 (v := 172366593855124966245451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 59 (v := 177088960337994611459147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 104 (v := 186533693303733901886539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 84 (v := 207784342476647305348171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 14 (v := 210145525718082127955019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 177 (v := 214867892200951773168715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 118 (v := 224312625166691063596107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 42 (v := 283342206202561628767307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 117 (v := 285703389443996451374155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 149 (v := 290425755926866096587851) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(1, 2)]), (12, [(1, 2)]), (14, [(11, 12)]), (16, [(3, 4)]), (18, [(3, 4)]), (20, [(3, 4)]), (22, [(11, 12)]), (26, [(2, 3), (11, 12)]), (28, [(1, 2)]), (30, [(11, 12)]), (36, [(1, 2)]), (38, [(11, 12)]), (42, [(2, 3), (11, 12)]), (44, [(1, 2)]), (46, [(11, 12)]), (48, [(3, 4)]), (50, [(3, 4)]), (52, [(3, 4)]), (54, [(11, 12)]), (56, [(1, 3), (2, 4), (11, 12)]), (58, [(2, 3), (11, 12)]), (60, [(1, 2)]), (62, [(11, 12)]), (64, [(5, 6)]), (66, [(5, 6)]), (68, [(5, 6)]), (70, [(11, 12)]), (72, [(5, 6)]), (74, [(5, 6)]), (76, [(5, 6)]), (78, [(11, 12)]), (80, [(5, 6)]), (82, [(5, 6)]), (84, [(5, 6)]), (86, [(11, 12)]), (88, [(5, 6)]), (90, [(5, 6)]), (92, [(5, 6)]), (94, [(11, 12)]), (100, [(1, 2)]), (102, [(11, 12)]), (106, [(2, 3), (11, 12)]), (108, [(1, 2)]), (110, [(11, 12)]), (112, [(3, 4)]), (114, [(3, 4)]), (116, [(3, 4)]), (118, [(11, 12)]), (120, [(1, 3), (2, 4), (11, 12)]), (122, [(2, 3), (11, 12)]), (124, [(1, 2)]), (126, [(11, 12)]), (128, [(6, 7)]), (130, [(6, 7)]), (132, [(6, 7)]), (134, [(11, 12)]), (136, [(6, 7)]), (138, [(6, 7)]), (140, [(6, 7)]), (142, [(11, 12)]), (144, [(6, 7)]), (146, [(6, 7)]), (148, [(6, 7)]), (150, [(11, 12)]), (152, [(6, 7)]), (154, [(6, 7)]), (156, [(6, 7)]), (158, [(11, 12)]), (160, [(6, 7)]), (162, [(6, 7)]), (164, [(6, 7)]), (166, [(11, 12)]), (168, [(6, 7)]), (170, [(6, 7)]), (172, [(6, 7)]), (174, [(11, 12)]), (176, [(6, 7)]), (178, [(6, 7)]), (180, [(6, 7)]), (182, [(11, 12)]), (184, [(6, 7)]), (186, [(6, 7)]), (188, [(6, 7)]), (190, [(11, 12)]), (192, [(5, 6)]), (194, [(5, 6)]), (196, [(5, 6)]), (198, [(11, 12)]), (200, [(5, 6)]), (202, [(5, 6)]), (204, [(5, 6)]), (206, [(11, 12)]), (208, [(5, 6)]), (210, [(5, 6)]), (212, [(5, 6)]), (214, [(11, 12)]), (216, [(5, 6)]), (218, [(5, 6)]), (220, [(5, 6)]), (222, [(11, 12)]), (228, [(1, 2)]), (230, [(11, 12)]), (234, [(2, 3), (11, 12)]), (236, [(1, 2)]), (238, [(11, 12)]), (240, [(3, 4)]), (242, [(3, 4)]), (244, [(3, 4)]), (246, [(11, 12)]), (248, [(1, 3), (2, 4), (11, 12)]), (250, [(2, 3), (11, 12)]), (252, [(1, 2)]), (320, [(5, 6)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (832, [(5, 6)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1760, [(8, 9)]), (1856, [(5, 6)]), (1920, [(6, 7)]), (1952, [(6, 7)]), (1984, [(5, 6)]), (2064, [(3, 4)]), (2096, [(3, 4)]), (2104, [(1, 3), (2, 4), (11, 12)]), (2112, [(5, 6)]), (2120, [(5, 6)]), (2128, [(5, 6)]), (2136, [(5, 6)]), (2160, [(3, 4)]), (2168, [(1, 3), (2, 4), (11, 12)]), (2176, [(6, 7)]), (2184, [(6, 7)]), (2192, [(6, 7)]), (2200, [(6, 7)]), (2208, [(6, 7)]), (2216, [(6, 7)]), (2224, [(6, 7)]), (2232, [(6, 7)]), (2240, [(5, 6)]), (2248, [(5, 6)]), (2256, [(5, 6)]), (2264, [(5, 6)]), (2288, [(3, 4)]), (2296, [(1, 3), (2, 4), (11, 12)]), (2368, [(5, 6)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(5, 6)]), (2560, [(8, 9)]), (2592, [(8, 9)]), (2624, [(8, 9)]), (2656, [(8, 9)]), (2688, [(8, 9)]), (2720, [(8, 9)]), (2752, [(8, 9)]), (2784, [(8, 9)]), (2880, [(5, 6)]), (2944, [(6, 7)]), (2976, [(6, 7)]), (3008, [(5, 6)]), (3072, [(9, 10)]), (3104, [(9, 10)]), (3136, [(9, 10)]), (3168, [(9, 10)]), (3200, [(9, 10)]), (3232, [(9, 10)]), (3264, [(9, 10)]), (3296, [(9, 10)]), (3328, [(9, 10)]), (3360, [(9, 10)]), (3392, [(9, 10)]), (3424, [(9, 10)]), (3456, [(9, 10)]), (3488, [(9, 10)]), (3520, [(9, 10)]), (3552, [(9, 10)]), (3584, [(8, 9)]), (3616, [(8, 9)]), (3648, [(8, 9)]), (3680, [(8, 9)]), (3712, [(8, 9)]), (3744, [(8, 9)]), (3776, [(8, 9)]), (3808, [(8, 9)]), (3904, [(5, 6)]), (3968, [(6, 7)]), (4000, [(6, 7)]), (4032, [(5, 6)])]
theorem walked : RowMask.check 217230382915945547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 217230382915945547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 217230382915945547 keys moves eq walked)
end BirchLeaf0x2
