import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch026
import Batch028
import Batch036
import Batch039
import Batch040
import Batch044
import Batch070
import Batch078
import Batch081
import Batch109
import Batch110
import Batch118
import Batch119
import Batch121
import Batch125
import Batch126
import Batch131
import Batch132
import Batch135
import Batch147
import Batch150
import Batch151
import Batch162
import Batch171
import Batch177
import Batch183
import Batch228
import Batch229
import Batch239
import Batch240
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch251
import Batch252
import Batch264
import Batch269
import Batch270
import Batch280
import Batch281
import Batch287
import Batch289
import Batch292
import Batch297
import Batch298
import Batch299
import Batch301
import Batch308
import Batch310
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x0
def keys : List Nat := [28288377460032587, 151115755740206106870859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 58 (v := 28288377460032587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 188 (v := 151115755740206106870859) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 28288377460032587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28288377460032587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28288377460032587 keys moves eq walked)
end CedarLeaf1x0
namespace CedarLeaf1x1
def keys : List Nat := [172403565535888459, 590468213924241540171, 1180764024282947191883, 2361355645000358495307, 3541947265717769798731, 4722538886435181102155, 5903130507152592405579, 7083722127870003709003, 8264313748587415012427, 18889638335044116743243, 19479934145402822394955, 21250821576478939350091, 37779104266522697598027, 38369400076881403249739, 38959695887240108901451, 40140287507957520204875, 41320879128674931508299, 42501470749392342811723, 43682062370109754115147, 44862653990827165418571, 46043245611544576721995, 56668570198001278452811, 57258866008359984104523, 59029753439436101059659, 75558036129479859307595, 76148331939838564959307, 76738627750197270611019, 151115899855394182726731, 151706195665752888378443, 152296491476111594030155, 153477083096829005333579, 154657674717546416637003, 155838266338263827940427, 157018857958981239243851, 158199449579698650547275, 159380041200416061850699, 170005365786872763581515, 170595661597231469233227, 172366549028307586188363, 188894831718351344436299, 189485127528710050088011, 190075423339068755739723, 191256014959786167043147, 192436606580503578346571, 193617198201220989649995, 194797789821938400953419, 195978381442655812256843, 197158973063373223560267, 207784297649829925291083, 208374593460188630942795, 210145480891264747897931, 226673763581308506145867, 227264059391667211797579, 227854355202025917449291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 66 (v := 172403565535888459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 150 (v := 590468213924241540171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 31 (v := 1180764024282947191883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 70 (v := 2361355645000358495307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 184 (v := 3541947265717769798731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 151 (v := 4722538886435181102155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 142 (v := 5903130507152592405579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 167 (v := 7083722127870003709003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 155 (v := 8264313748587415012427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 104 (v := 18889638335044116743243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 72 (v := 19479934145402822394955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 51 (v := 21250821576478939350091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 169 (v := 37779104266522697598027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 151 (v := 38369400076881403249739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 141 (v := 38959695887240108901451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 43 (v := 40140287507957520204875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 92 (v := 41320879128674931508299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 14 (v := 42501470749392342811723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 159 (v := 43682062370109754115147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 118 (v := 44862653990827165418571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 36 (v := 46043245611544576721995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 169 (v := 56668570198001278452811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 158 (v := 57258866008359984104523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 141 (v := 59029753439436101059659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 33 (v := 75558036129479859307595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 34 (v := 76148331939838564959307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 112 (v := 76738627750197270611019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 4 (v := 151115899855394182726731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 149 (v := 151706195665752888378443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 190 (v := 152296491476111594030155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 120 (v := 153477083096829005333579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 155 (v := 154657674717546416637003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 127 (v := 155838266338263827940427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 178 (v := 157018857958981239243851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 183 (v := 158199449579698650547275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 134 (v := 159380041200416061850699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 36 (v := 170005365786872763581515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 120 (v := 170595661597231469233227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 66 (v := 172366549028307586188363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 172 (v := 188894831718351344436299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 67 (v := 189485127528710050088011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 89 (v := 190075423339068755739723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 158 (v := 191256014959786167043147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 54 (v := 192436606580503578346571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 78 (v := 193617198201220989649995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 6 (v := 194797789821938400953419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 46 (v := 195978381442655812256843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 182 (v := 197158973063373223560267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 83 (v := 207784297649829925291083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 164 (v := 208374593460188630942795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 13 (v := 210145480891264747897931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 140 (v := 226673763581308506145867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 90 (v := 227264059391667211797579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 103 (v := 227854355202025917449291) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(2, 3), (10, 12), (11, 12)]), (40, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (56, [(2, 3), (10, 12), (11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (296, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (536, [(2, 3), (10, 12), (11, 12)]), (552, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (568, [(2, 3), (10, 12), (11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (808, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1048, [(2, 3), (10, 12), (11, 12)]), (1088, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (1104, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2072, [(2, 3), (10, 12), (11, 12)]), (2088, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (2104, [(2, 3), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2288, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2344, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2584, [(2, 3), (10, 12), (11, 12)]), (2600, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (2616, [(2, 3), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2704, [(6, 7)]), (2720, [(6, 7)]), (2736, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2768, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2856, [(1, 2), (2, 3), (4, 5), (8, 10), (9, 11), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2912, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2944, [(6, 7)]), (2976, [(6, 7)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3096, [(2, 3), (10, 12), (11, 12)]), (3136, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (3152, [(0, 2), (1, 2), (2, 6), (3, 7), (4, 10), (5, 11), (8, 11), (9, 10), (10, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 172403565535888459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 172403565535888459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 172403565535888459 keys moves eq walked)
end CedarLeaf1x1
namespace CedarLeaf1x2
def keys : List Nat := [316518753611744331, 590612329112317396043, 1180908139471023047755, 2361499760188434351179, 3542091380905845654603, 4722683001623256958027, 5903274622340668261451, 7083866243058079564875, 8264457863775490868299, 18889782450232192599115, 21250965691667015205963, 37779248381710773453899, 38959840002428184757323, 40140431623145596060747, 41321023243863007364171, 42501614864580418667595, 43682206485297829971019, 44862798106015241274443, 46043389726732652577867, 56668714313189354308683, 59029897554624176915531, 75558180244667935163467, 76738771865385346466891, 80280546727537580377163, 81461138348254991680587, 151116043970582258582603, 152296635591299669886027, 153477227212017081189451, 154657818832734492492875, 155838410453451903796299, 157019002074169315099723, 158199593694886726403147, 159380185315604137706571, 170005509902060839437387, 172366693143495662044235, 188894975833539420292171, 190075567454256831595595, 191256159074974242899019, 192436750695691654202443, 193617342316409065505867, 194797933937126476809291, 195978525557843888112715, 197159117178561299416139, 207784441765018001146955, 210145625006452823753803, 226673907696496582001739, 227854499317213993305163, 231396274179366227215435, 232576865800083638518859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 107 (v := 316518753611744331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 172 (v := 590612329112317396043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 71 (v := 1180908139471023047755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 105 (v := 2361499760188434351179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 24 (v := 3542091380905845654603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 188 (v := 4722683001623256958027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 170 (v := 5903274622340668261451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 9 (v := 7083866243058079564875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 183 (v := 8264457863775490868299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 134 (v := 18889782450232192599115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 75 (v := 21250965691667015205963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 14 (v := 37779248381710773453899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 151 (v := 38959840002428184757323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 65 (v := 40140431623145596060747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 98 (v := 41321023243863007364171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 45 (v := 42501614864580418667595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 167 (v := 43682206485297829971019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 139 (v := 44862798106015241274443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 42 (v := 46043389726732652577867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 179 (v := 56668714313189354308683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 148 (v := 59029897554624176915531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 65 (v := 75558180244667935163467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 134 (v := 76738771865385346466891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 102 (v := 80280546727537580377163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 66 (v := 81461138348254991680587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 45 (v := 151116043970582258582603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 38 (v := 152296635591299669886027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 155 (v := 153477227212017081189451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 187 (v := 154657818832734492492875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 164 (v := 155838410453451903796299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 14 (v := 157019002074169315099723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 25 (v := 158199593694886726403147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 162 (v := 159380185315604137706571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 66 (v := 170005509902060839437387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 90 (v := 172366693143495662044235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 17 (v := 188894975833539420292171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 99 (v := 190075567454256831595595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 180 (v := 191256159074974242899019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 60 (v := 192436750695691654202443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 109 (v := 193617342316409065505867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 14 (v := 194797933937126476809291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 67 (v := 195978525557843888112715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 188 (v := 197159117178561299416139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 93 (v := 207784441765018001146955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 20 (v := 210145625006452823753803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 172 (v := 226673907696496582001739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 125 (v := 227854499317213993305163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 31 (v := 231396274179366227215435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 151 (v := 232576865800083638518859) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (520, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (776, [(11, 12)]), (808, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1032, [(11, 12)]), (1048, [(11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2288, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2704, [(6, 7)]), (2720, [(6, 7)]), (2736, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2768, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2880, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2912, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2944, [(6, 7)]), (2976, [(6, 7)]), (3008, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 316518753611744331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 316518753611744331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 316518753611744331 keys moves eq walked)
end CedarLeaf1x2
