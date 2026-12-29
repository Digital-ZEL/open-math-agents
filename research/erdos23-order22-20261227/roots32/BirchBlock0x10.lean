import Batch002
import Batch011
import Batch019
import Batch020
import Batch025
import Batch041
import Batch044
import Batch048
import Batch054
import Batch057
import Batch058
import Batch061
import Batch068
import Batch071
import Batch072
import Batch082
import Batch092
import Batch095
import Batch102
import Batch108
import Batch148
import Batch151
import Batch155
import Batch156
import Batch158
import Batch161
import Batch224
import Batch225
import Batch226
import Batch227
import Batch230
import Batch231
import Batch239
import Batch254
import Batch255
import Batch258
import Batch265
import Batch276
import Batch297
import Batch298
import Batch300
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x9
def keys : List Nat := [3459822114622702667, 2364643063549445309515, 7087009546419090523211, 9448192787853913130059, 11809376029288735736907, 18892925753593203557451, 21254108995028026164299, 28337658719332493984843, 56671857616550365267019, 59033040857985187873867, 66116590582289655694411, 132229721342464688686155, 134590904583899511293003, 141674454308203979113547, 151119187273943269540939, 160563920239682559968331, 170008653205421850395723, 179453386171161140823115, 207787585068379012105291, 217232318034118302532683, 283345448794293335524427, 292790181760032625951819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 72 (v := 3459822114622702667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 184 (v := 2364643063549445309515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 12 (v := 7087009546419090523211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 26 (v := 9448192787853913130059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 191 (v := 11809376029288735736907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 183 (v := 18892925753593203557451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 2 (v := 21254108995028026164299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 60 (v := 28337658719332493984843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 80 (v := 56671857616550365267019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 183 (v := 59033040857985187873867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 66 (v := 66116590582289655694411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 116 (v := 132229721342464688686155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 99 (v := 134590904583899511293003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 125 (v := 141674454308203979113547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 191 (v := 151119187273943269540939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 179 (v := 160563920239682559968331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 111 (v := 170008653205421850395723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 84 (v := 179453386171161140823115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 182 (v := 207787585068379012105291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 120 (v := 217232318034118302532683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 67 (v := 283345448794293335524427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 30 (v := 292790181760032625951819) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (320, [(5, 6)]), (352, [(11, 12)]), (416, [(6, 7), (11, 12)]), (448, [(5, 6)]), (480, [(11, 12)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(11, 12)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(11, 12)]), (832, [(5, 6)]), (864, [(11, 12)]), (928, [(6, 7), (11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(11, 12)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(11, 12)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1760, [(11, 12)]), (1856, [(5, 6)]), (1888, [(11, 12)]), (1952, [(6, 7), (11, 12)]), (1984, [(5, 6)]), (2016, [(11, 12)]), (2560, [(8, 9)]), (2688, [(8, 9)]), (3072, [(9, 10)]), (3200, [(9, 10)]), (3328, [(9, 10)]), (3456, [(9, 10)]), (3584, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 3459822114622702667 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3459822114622702667) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3459822114622702667 keys moves eq walked)
end BirchLeaf0x9
namespace BirchLeaf0x10
def keys : List Nat := [3531879708660630603, 151105832298337043531, 298679784888013456459, 2364715121143483237451, 2512289073733159650379, 2659863026322836063307, 7087081604013128451147, 7234655556602804864075, 7382229509192481277003, 9448264845447951057995, 9595838798037627470923, 9743412750627303883851, 11809448086882773664843, 11957022039472450077771, 12104595992062126490699, 16531814569752418878539, 18892997811187241485387, 21254181052622064092235, 25976547535491709305931, 28337730776926531912779, 30698914018361354519627, 35421280501230999733323, 56671929674144403194955, 59033112915579225801803, 63755479398448871015499, 66116662639883693622347, 68477845881318516229195, 73200212364188161442891, 132229793400058726614091, 134590976641493549220939, 139313343124363194434635, 141674526365798017041483, 144035709607232839648331, 151119259331537307468875, 151414407236716660294731, 160563992297276597896267, 160859140202455950722123, 170008725263015888323659, 179453458228755178751051, 207787657125973050033227, 217232390091712340460619, 283345520851887373452363, 292790253817626663879755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 112 (v := 3531879708660630603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 128 (v := 151105832298337043531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 135 (v := 298679784888013456459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 31 (v := 2364715121143483237451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 55 (v := 2512289073733159650379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 60 (v := 2659863026322836063307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 45 (v := 7087081604013128451147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 86 (v := 7234655556602804864075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 89 (v := 7382229509192481277003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 62 (v := 9448264845447951057995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 26 (v := 9595838798037627470923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 29 (v := 9743412750627303883851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 32 (v := 11809448086882773664843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 99 (v := 11957022039472450077771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 101 (v := 12104595992062126490699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 82 (v := 16531814569752418878539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 23 (v := 18892997811187241485387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 30 (v := 21254181052622064092235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 44 (v := 25976547535491709305931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 88 (v := 28337730776926531912779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 61 (v := 30698914018361354519627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 143 (v := 35421280501230999733323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 90 (v := 56671929674144403194955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 189 (v := 59033112915579225801803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 50 (v := 63755479398448871015499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 74 (v := 66116662639883693622347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 182 (v := 68477845881318516229195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 137 (v := 73200212364188161442891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 117 (v := 132229793400058726614091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 100 (v := 134590976641493549220939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 51 (v := 139313343124363194434635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 128 (v := 141674526365798017041483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 129 (v := 144035709607232839648331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 38 (v := 151119259331537307468875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 142 (v := 151414407236716660294731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 22 (v := 160563992297276597896267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 78 (v := 160859140202455950722123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 143 (v := 170008725263015888323659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 112 (v := 179453458228755178751051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 0 (v := 207787657125973050033227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 128 (v := 217232390091712340460619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 68 (v := 283345520851887373452363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 33 (v := 292790253817626663879755) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(6, [(11, 12)]), (8, [(2, 3)]), (10, [(11, 12)]), (12, [(1, 2), (11, 12)]), (14, [(11, 12)]), (16, [(3, 4)]), (18, [(11, 12)]), (20, [(3, 4)]), (22, [(11, 12)]), (24, [(2, 3)]), (26, [(11, 12)]), (28, [(1, 2), (11, 12)]), (30, [(11, 12)]), (38, [(11, 12)]), (40, [(2, 3)]), (42, [(11, 12)]), (44, [(1, 2), (11, 12)]), (46, [(11, 12)]), (48, [(3, 4)]), (50, [(11, 12)]), (52, [(3, 4)]), (54, [(11, 12)]), (56, [(2, 3)]), (58, [(11, 12)]), (60, [(1, 2), (11, 12)]), (62, [(11, 12)]), (64, [(5, 6)]), (66, [(5, 6)]), (68, [(5, 6)]), (70, [(11, 12)]), (72, [(5, 6)]), (74, [(11, 12)]), (76, [(5, 6)]), (78, [(11, 12)]), (80, [(5, 6)]), (82, [(11, 12)]), (84, [(5, 6)]), (86, [(11, 12)]), (88, [(5, 6)]), (90, [(11, 12)]), (92, [(5, 6)]), (94, [(11, 12)]), (102, [(11, 12)]), (104, [(2, 3)]), (106, [(11, 12)]), (108, [(1, 2), (11, 12)]), (110, [(11, 12)]), (112, [(3, 4)]), (114, [(11, 12)]), (116, [(3, 4)]), (118, [(11, 12)]), (120, [(2, 3)]), (122, [(11, 12)]), (124, [(1, 2), (11, 12)]), (134, [(11, 12)]), (136, [(2, 3)]), (138, [(11, 12)]), (140, [(1, 2), (11, 12)]), (142, [(11, 12)]), (144, [(3, 4)]), (146, [(11, 12)]), (148, [(3, 4)]), (150, [(11, 12)]), (152, [(2, 3)]), (154, [(11, 12)]), (156, [(1, 2), (11, 12)]), (158, [(11, 12)]), (166, [(11, 12)]), (168, [(2, 3)]), (170, [(11, 12)]), (172, [(1, 2), (11, 12)]), (174, [(11, 12)]), (176, [(3, 4)]), (178, [(11, 12)]), (180, [(3, 4)]), (182, [(11, 12)]), (184, [(2, 3)]), (186, [(11, 12)]), (188, [(1, 2), (11, 12)]), (192, [(5, 6)]), (194, [(5, 6)]), (196, [(5, 6)]), (198, [(11, 12)]), (200, [(5, 6)]), (202, [(11, 12)]), (204, [(5, 6)]), (206, [(11, 12)]), (208, [(5, 6)]), (210, [(11, 12)]), (212, [(5, 6)]), (214, [(11, 12)]), (216, [(5, 6)]), (218, [(11, 12)]), (220, [(5, 6)]), (226, [(11, 12)]), (228, [(1, 2), (11, 12)]), (230, [(11, 12)]), (232, [(2, 3)]), (234, [(11, 12)]), (236, [(1, 2), (11, 12)]), (240, [(3, 4)]), (242, [(11, 12)]), (244, [(3, 4)]), (248, [(2, 3)]), (320, [(5, 6)]), (448, [(5, 6)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(8, 9)]), (832, [(5, 6)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1760, [(8, 9)]), (1856, [(5, 6)]), (1984, [(5, 6)]), (2056, [(2, 3)]), (2060, [(1, 2), (11, 12)]), (2064, [(3, 4)]), (2068, [(3, 4)]), (2072, [(2, 3)]), (2076, [(1, 2), (11, 12)]), (2184, [(2, 3)]), (2188, [(1, 2), (11, 12)]), (2192, [(3, 4)]), (2196, [(3, 4)]), (2200, [(2, 3)]), (2204, [(1, 2), (11, 12)]), (2560, [(8, 9)]), (2688, [(8, 9)]), (3072, [(9, 10)]), (3200, [(9, 10)]), (3328, [(9, 10)]), (3456, [(9, 10)]), (3584, [(8, 9)]), (3712, [(8, 9)])]
theorem walked : RowMask.check 3531879708660630603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3531879708660630603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3531879708660630603 keys moves eq walked)
end BirchLeaf0x10
