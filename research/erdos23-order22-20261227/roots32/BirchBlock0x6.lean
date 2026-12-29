import Batch001
import Batch011
import Batch018
import Batch019
import Batch025
import Batch029
import Batch036
import Batch040
import Batch063
import Batch068
import Batch070
import Batch071
import Batch081
import Batch086
import Batch091
import Batch105
import Batch108
import Batch148
import Batch151
import Batch153
import Batch155
import Batch160
import Batch161
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch229
import Batch239
import Batch246
import Batch249
import Batch261
import Batch264
import Batch272
import Batch279
import Batch297
import Batch299
import Batch301
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x5
def keys : List Nat := [1153979105409008715, 2362337220540231615563, 4723520461975054222411, 18890619910583989863499, 56669551773541151573067, 132227415499455474992203, 151116881430934055846987, 155839247913803701060683, 170006347362412636701771, 207785279225369798411339, 283343142951284121830475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 0 (v := 1153979105409008715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 189 (v := 2362337220540231615563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 71 (v := 4723520461975054222411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 191 (v := 18890619910583989863499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 9 (v := 56669551773541151573067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 99 (v := 132227415499455474992203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 127 (v := 151116881430934055846987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 45 (v := 155839247913803701060683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 121 (v := 170006347362412636701771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 113 (v := 207785279225369798411339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 51 (v := 283343142951284121830475) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(6, 7)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(5, 6), (11, 12)]), (352, [(11, 12)]), (384, [(6, 7)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (512, [(8, 9)]), (544, [(11, 12)]), (576, [(8, 9)]), (608, [(11, 12)]), (640, [(8, 9)]), (672, [(11, 12)]), (704, [(8, 9)]), (736, [(11, 12)]), (800, [(11, 12)]), (832, [(5, 6), (11, 12)]), (864, [(11, 12)]), (896, [(6, 7)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(11, 12)]), (1088, [(9, 10)]), (1120, [(11, 12)]), (1152, [(9, 10)]), (1184, [(11, 12)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(11, 12)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(11, 12)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1536, [(8, 9)]), (1568, [(11, 12)]), (1600, [(8, 9)]), (1632, [(11, 12)]), (1664, [(8, 9)]), (1696, [(11, 12)]), (1728, [(8, 9)]), (1760, [(11, 12)]), (1824, [(11, 12)]), (1856, [(5, 6), (11, 12)]), (1888, [(11, 12)]), (1920, [(6, 7)]), (1952, [(11, 12)]), (1984, [(5, 6), (11, 12)]), (2016, [(11, 12)]), (2176, [(6, 7)]), (2240, [(5, 6), (11, 12)]), (2368, [(5, 6), (11, 12)]), (2432, [(6, 7)]), (2496, [(5, 6), (11, 12)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (2880, [(5, 6), (11, 12)]), (2944, [(6, 7)]), (3008, [(5, 6), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3328, [(9, 10)]), (3392, [(9, 10)]), (3456, [(9, 10)]), (3520, [(9, 10)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (3904, [(5, 6), (11, 12)]), (3968, [(6, 7)]), (4032, [(5, 6), (11, 12)])]
theorem walked : RowMask.check 1153979105409008715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1153979105409008715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1153979105409008715 keys moves eq walked)
end BirchLeaf0x5
namespace BirchLeaf0x6
def keys : List Nat := [1226036699446936651, 148799989289123349579, 296373941878799762507, 2362409278134269543499, 2509983230723945956427, 2657557183313622369355, 4723592519569092150347, 4871166472158768563275, 5018740424748444976203, 7084775761003914757195, 14168325485308382577739, 16529508726743205184587, 18890691968178027791435, 21251875209612850398283, 23613058451047673005131, 25974241692482495611979, 33057791416786963432523, 35418974658221786039371, 56669623831135189501003, 59030807072570012107851, 61391990314004834714699, 63753173555439657321547, 70836723279744125142091, 73197906521178947748939, 132227487557049512920139, 134588670798484335526987, 136949854039919158133835, 139311037281353980740683, 146394587005658448561227, 148755770247093271168075, 151116953488528093774923, 151412101393707446600779, 155839319971397738988619, 156134467876577091814475, 165284052937137029416011, 170006419420006674629707, 174728785902876319843403, 184173518868615610270795, 207785351282963836339275, 212507717765833481552971, 221952450731572771980363, 283343215008878159758411, 288065581491747804972107, 297510314457487095399499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 43 (v := 1226036699446936651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 125 (v := 148799989289123349579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 134 (v := 296373941878799762507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 38 (v := 2362409278134269543499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 52 (v := 2509983230723945956427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 59 (v := 2657557183313622369355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 110 (v := 4723592519569092150347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 33 (v := 4871166472158768563275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 36 (v := 5018740424748444976203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 67 (v := 7084775761003914757195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 87 (v := 14168325485308382577739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 7 (v := 16529508726743205184587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 34 (v := 18890691968178027791435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 113 (v := 21251875209612850398283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 152 (v := 23613058451047673005131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 178 (v := 25974241692482495611979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 117 (v := 33057791416786963432523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 90 (v := 35418974658221786039371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 20 (v := 56669623831135189501003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 158 (v := 59030807072570012107851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 39 (v := 61391990314004834714699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 31 (v := 63753173555439657321547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 9 (v := 70836723279744125142091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 102 (v := 73197906521178947748939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 100 (v := 132227487557049512920139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 96 (v := 134588670798484335526987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 118 (v := 136949854039919158133835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 49 (v := 139311037281353980740683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 162 (v := 146394587005658448561227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 125 (v := 148755770247093271168075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 170 (v := 151116953488528093774923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 141 (v := 151412101393707446600779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 84 (v := 155839319971397738988619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 154 (v := 156134467876577091814475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 136 (v := 165284052937137029416011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 156 (v := 170006419420006674629707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 76 (v := 174728785902876319843403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 166 (v := 184173518868615610270795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 124 (v := 207785351282963836339275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 91 (v := 212507717765833481552971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 78 (v := 221952450731572771980363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 52 (v := 283343215008878159758411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 126 (v := 288065581491747804972107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 48 (v := 297510314457487095399499) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(6, [(11, 12)]), (8, [(2, 3)]), (10, [(11, 12)]), (12, [(1, 2), (11, 12)]), (14, [(11, 12)]), (16, [(3, 4)]), (18, [(11, 12)]), (20, [(3, 4)]), (22, [(11, 12)]), (24, [(2, 3)]), (26, [(11, 12)]), (28, [(1, 2), (11, 12)]), (30, [(11, 12)]), (38, [(11, 12)]), (40, [(2, 3)]), (42, [(11, 12)]), (44, [(1, 2), (11, 12)]), (46, [(11, 12)]), (48, [(3, 4)]), (50, [(11, 12)]), (52, [(3, 4)]), (54, [(11, 12)]), (56, [(2, 3)]), (58, [(11, 12)]), (60, [(1, 2), (11, 12)]), (62, [(11, 12)]), (70, [(11, 12)]), (72, [(2, 3)]), (74, [(11, 12)]), (76, [(1, 2), (11, 12)]), (78, [(11, 12)]), (80, [(3, 4)]), (82, [(11, 12)]), (84, [(3, 4)]), (86, [(11, 12)]), (88, [(2, 3)]), (90, [(11, 12)]), (92, [(1, 2), (11, 12)]), (94, [(11, 12)]), (98, [(11, 12)]), (100, [(1, 2), (11, 12)]), (102, [(11, 12)]), (104, [(2, 3)]), (106, [(11, 12)]), (108, [(1, 2), (11, 12)]), (110, [(11, 12)]), (112, [(3, 4)]), (114, [(11, 12)]), (116, [(3, 4)]), (118, [(11, 12)]), (120, [(2, 3)]), (122, [(11, 12)]), (124, [(1, 2), (11, 12)]), (126, [(11, 12)]), (128, [(6, 7)]), (130, [(6, 7)]), (132, [(6, 7)]), (134, [(11, 12)]), (136, [(6, 7)]), (138, [(11, 12)]), (140, [(6, 7)]), (142, [(11, 12)]), (144, [(6, 7)]), (146, [(11, 12)]), (148, [(6, 7)]), (150, [(11, 12)]), (152, [(6, 7)]), (154, [(11, 12)]), (156, [(6, 7)]), (158, [(11, 12)]), (160, [(6, 7)]), (162, [(11, 12)]), (164, [(6, 7)]), (166, [(11, 12)]), (168, [(6, 7)]), (170, [(11, 12)]), (172, [(6, 7)]), (174, [(11, 12)]), (176, [(6, 7)]), (178, [(11, 12)]), (180, [(6, 7)]), (182, [(11, 12)]), (184, [(6, 7)]), (186, [(11, 12)]), (188, [(6, 7)]), (190, [(11, 12)]), (194, [(5, 6), (11, 12)]), (196, [(1, 2), (5, 6), (11, 12)]), (198, [(11, 12)]), (200, [(2, 3)]), (202, [(11, 12)]), (204, [(1, 2), (11, 12)]), (206, [(11, 12)]), (208, [(3, 4)]), (210, [(11, 12)]), (212, [(3, 4)]), (214, [(11, 12)]), (216, [(2, 3)]), (218, [(11, 12)]), (220, [(1, 2), (11, 12)]), (222, [(11, 12)]), (226, [(11, 12)]), (228, [(1, 2), (11, 12)]), (230, [(11, 12)]), (232, [(2, 3)]), (234, [(11, 12)]), (236, [(1, 2), (11, 12)]), (238, [(11, 12)]), (240, [(3, 4)]), (242, [(11, 12)]), (244, [(3, 4)]), (246, [(11, 12)]), (248, [(2, 3)]), (250, [(11, 12)]), (252, [(1, 2), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (896, [(6, 7)]), (928, [(6, 7)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1760, [(8, 9)]), (1920, [(6, 7)]), (1952, [(6, 7)]), (2056, [(2, 3)]), (2060, [(1, 2), (11, 12)]), (2064, [(3, 4)]), (2068, [(3, 4)]), (2072, [(2, 3)]), (2076, [(1, 2), (11, 12)]), (2120, [(2, 3)]), (2124, [(1, 2), (11, 12)]), (2128, [(3, 4)]), (2132, [(3, 4)]), (2136, [(2, 3)]), (2140, [(1, 2), (11, 12)]), (2176, [(6, 7)]), (2180, [(6, 7)]), (2184, [(6, 7)]), (2188, [(6, 7)]), (2192, [(6, 7)]), (2196, [(6, 7)]), (2200, [(6, 7)]), (2204, [(6, 7)]), (2244, [(1, 2), (5, 6), (11, 12)]), (2248, [(2, 3)]), (2252, [(1, 2), (11, 12)]), (2256, [(3, 4)]), (2260, [(3, 4)]), (2264, [(2, 3)]), (2268, [(1, 2), (11, 12)]), (2432, [(6, 7)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (2944, [(6, 7)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3328, [(9, 10)]), (3392, [(9, 10)]), (3456, [(9, 10)]), (3520, [(9, 10)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (3968, [(6, 7)])]
theorem walked : RowMask.check 1226036699446936651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1226036699446936651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1226036699446936651 keys moves eq walked)
end BirchLeaf0x6
