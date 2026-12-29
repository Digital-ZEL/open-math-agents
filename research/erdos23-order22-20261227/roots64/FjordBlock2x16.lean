import Batch002
import Batch003
import Batch014
import Batch020
import Batch026
import Batch030
import Batch031
import Batch037
import Batch045
import Batch048
import Batch055
import Batch058
import Batch062
import Batch064
import Batch066
import Batch072
import Batch079
import Batch082
import Batch087
import Batch095
import Batch100
import Batch104
import Batch106
import Batch107
import Batch111
import Batch112
import Batch122
import Batch127
import Batch136
import Batch137
import Batch145
import Batch148
import Batch153
import Batch156
import Batch160
import Batch164
import Batch172
import Batch179
import Batch183
import Batch187
import Batch190
import Batch193
import Batch194
import Batch196
import Batch202
import Batch206
import Batch208
import Batch209
import Batch210
import Batch212
import Batch218
import Batch221
import Batch223
import Batch224
import Batch225
import Batch226
import Batch228
import Batch231
import Batch242
import Batch247
import Batch255
import Batch265
import Batch266
import Batch270
import Batch272
import Batch276
import Batch282
import Batch283
import Batch288
import Batch290
import Batch294
import Batch298
import Batch299
import Batch300
import Batch304
import Batch311
import Batch317
import Batch319
import Batch323
import Batch325
import Batch326
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x14
def keys : List Nat := [4036704525367673931, 1184628325242778977355, 3545811566677601584203, 4726403187395012887627, 5906994808112424191051, 8268178049547246797899, 9448769670264658101323, 10629361290982069404747, 12990544532416892011595, 14171136153134303315019, 15351727773851714618443, 28338235601743238956107, 29518827222460650259531, 31880010463895472866379, 33060602084612884169803, 34241193705330295473227, 37782968567482529383499, 42505335050352174597195, 47227701533221819810891, 51950068016091465024587, 66117167464700400665675, 70839533947570045879371, 76742492051157102396491, 81464858534026747610187, 86187225016896392823883, 90909591499766038037579, 105076690948374973678667, 109799057431244618892363, 113340832293396852802635, 118063198776266498016331, 122785565259136143230027, 127507931742005788443723, 141675031190614724084811, 146397397673484369298507, 151119764156354014512203, 160564497122093304939595, 179453963053571885794379, 188898696019311176221771, 198343428985050466649163, 217232894916529047503947, 264456559745225499640907, 273901292710964790068299, 292790758642443370923083]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 133 (v := 4036704525367673931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 115 (v := 1184628325242778977355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 160 (v := 3545811566677601584203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 161 (v := 4726403187395012887627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 141 (v := 5906994808112424191051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 71 (v := 8268178049547246797899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 82 (v := 9448769670264658101323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 36 (v := 10629361290982069404747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 0 (v := 12990544532416892011595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 14 (v := 14171136153134303315019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 184 (v := 15351727773851714618443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 107 (v := 28338235601743238956107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 77 (v := 29518827222460650259531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 140 (v := 31880010463895472866379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 13 (v := 33060602084612884169803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 151 (v := 34241193705330295473227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 145 (v := 37782968567482529383499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 95 (v := 42505335050352174597195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 179 (v := 47227701533221819810891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 50 (v := 51950068016091465024587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 88 (v := 66117167464700400665675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 76 (v := 70839533947570045879371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 50 (v := 76742492051157102396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 135 (v := 81464858534026747610187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 162 (v := 86187225016896392823883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 95 (v := 90909591499766038037579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 78 (v := 105076690948374973678667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 131 (v := 109799057431244618892363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 17 (v := 113340832293396852802635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 52 (v := 118063198776266498016331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 54 (v := 122785565259136143230027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 146 (v := 127507931742005788443723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 139 (v := 141675031190614724084811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 18 (v := 146397397673484369298507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 59 (v := 151119764156354014512203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 42 (v := 160564497122093304939595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 131 (v := 179453963053571885794379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 138 (v := 188898696019311176221771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 76 (v := 198343428985050466649163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 142 (v := 217232894916529047503947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 29 (v := 264456559745225499640907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 143 (v := 273901292710964790068299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 43 (v := 292790758642443370923083) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(2, 3), (4, 5), (9, 10)]), (96, [(2, 3), (4, 5), (9, 10)]), (160, [(2, 3), (4, 5), (9, 10)]), (224, [(2, 3), (4, 5), (9, 10)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(2, 3), (4, 5), (9, 10)]), (480, [(2, 3), (4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(2, 3), (4, 5), (9, 10)]), (608, [(2, 3), (4, 5), (9, 10)]), (672, [(2, 3), (4, 5), (9, 10)]), (736, [(2, 3), (4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(2, 3), (4, 5), (9, 10)]), (992, [(2, 3), (4, 5), (9, 10)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(2, 3), (4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3072, [(2, 3), (4, 5), (9, 10)]), (3200, [(2, 3), (4, 5), (9, 10)]), (3328, [(7, 8)]), (3456, [(2, 3), (4, 5), (9, 10)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 4036704525367673931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4036704525367673931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4036704525367673931 keys moves eq walked)
end FjordLeaf2x14
namespace FjordLeaf2x15
def keys : List Nat := [4613165277671097419, 9449346131016961524811, 18894079096756251952203, 37783545028234832806987, 113341408754149156226123, 151120340617106317935691, 170009806548584898790475, 188899272480063479645259, 264457136205977803064395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 176 (v := 4613165277671097419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 119 (v := 9449346131016961524811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 68 (v := 18894079096756251952203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 182 (v := 37783545028234832806987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 42 (v := 113341408754149156226123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 100 (v := 151120340617106317935691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 187 (v := 170009806548584898790475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 170 (v := 188899272480063479645259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 51 (v := 264457136205977803064395) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (768, [(7, 8), (11, 12)]), (896, [(11, 12)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1152, [(11, 12)]), (1280, [(7, 8), (11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)]), (2816, [(7, 8), (11, 12)]), (3072, [(2, 3), (4, 5), (9, 10)]), (3328, [(7, 8), (11, 12)]), (3840, [(7, 8), (11, 12)])]
theorem walked : RowMask.check 4613165277671097419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4613165277671097419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4613165277671097419 keys moves eq walked)
end FjordLeaf2x15
namespace FjordLeaf2x16
def keys : List Nat := [5189626029974520907, 1185781246747385824331, 2366372867464797127755, 4727556108899619734603, 9449922591769264948299, 10630514212486676251723, 11811105833204087555147, 14172289074638910161995, 18894655557508555375691, 20075247178225966679115, 21255838798943377982539, 23617022040378200589387, 28339388523247845803083, 33061755006117491016779, 37784121488987136230475, 40145304730421958837323, 42506487971856781444171, 47228854454726426657867, 51951220937596071871563, 56673587420465717085259, 61395953903335362298955, 66118320386205007512651, 70840686869074652726347, 75563053351944297940043, 76743644972661709243467, 80285419834813943153739, 85007786317683588367435, 89730152800553233581131, 94452519283422878794827, 99174885766292524008523, 103897252249162169222219, 108619618732031814435915, 113341985214901459649611, 118064351697771104863307, 122786718180640750077003, 127509084663510395290699, 132231451146380040504395, 136953817629249685718091, 141676184112119330931787, 146398550594988976145483, 151120917077858621359179, 153482100319293443966027, 155843283560728266572875, 170010383009337202213963, 172371566250772024820811, 174732749492206847427659, 188899848940815783068747, 191261032182250605675595, 193622215423685428282443, 207789314872294363923531, 212511681355164009137227, 226678780803772944778315, 231401147286642589992011, 245568246735251525633099, 250290613218121170846795, 264457712666730106487883, 269180079149599751701579, 283347178598208687342667, 288069545081078332556363]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 52 (v := 5189626029974520907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 176 (v := 1185781246747385824331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 101 (v := 2366372867464797127755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 31 (v := 4727556108899619734603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 156 (v := 9449922591769264948299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 67 (v := 10630514212486676251723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 87 (v := 11811105833204087555147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 37 (v := 14172289074638910161995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 133 (v := 18894655557508555375691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 114 (v := 20075247178225966679115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 77 (v := 21255838798943377982539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 117 (v := 23617022040378200589387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 143 (v := 28339388523247845803083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 23 (v := 33061755006117491016779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 52 (v := 37784121488987136230475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 62 (v := 40145304730421958837323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 150 (v := 42506487971856781444171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 22 (v := 47228854454726426657867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 62 (v := 51951220937596071871563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 122 (v := 56673587420465717085259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 98 (v := 61395953903335362298955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 98 (v := 66118320386205007512651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 82 (v := 70840686869074652726347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 108 (v := 75563053351944297940043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 93 (v := 76743644972661709243467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 31 (v := 80285419834813943153739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 118 (v := 85007786317683588367435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 52 (v := 89730152800553233581131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 65 (v := 94452519283422878794827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 170 (v := 99174885766292524008523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 56 (v := 103897252249162169222219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 140 (v := 108619618732031814435915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 79 (v := 113341985214901459649611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 80 (v := 118064351697771104863307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 72 (v := 122786718180640750077003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 152 (v := 127509084663510395290699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 127 (v := 132231451146380040504395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 135 (v := 136953817629249685718091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 143 (v := 141676184112119330931787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 22 (v := 146398550594988976145483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 166 (v := 151120917077858621359179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 122 (v := 153482100319293443966027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 12 (v := 155843283560728266572875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 59 (v := 170010383009337202213963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 178 (v := 172371566250772024820811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 157 (v := 174732749492206847427659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 38 (v := 188899848940815783068747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 75 (v := 191261032182250605675595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 92 (v := 193622215423685428282443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 28 (v := 207789314872294363923531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 114 (v := 212511681355164009137227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 18 (v := 226678780803772944778315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 18 (v := 231401147286642589992011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 154 (v := 245568246735251525633099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 147 (v := 250290613218121170846795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 82 (v := 264457712666730106487883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 128 (v := 269180079149599751701579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 76 (v := 283347178598208687342667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 133 (v := 288069545081078332556363) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(2, 3), (4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(2, 3), (4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(2, 3), (4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(2, 3), (4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(2, 3), (4, 5), (9, 10), (11, 12)]), (672, [(2, 3), (4, 5), (9, 10), (11, 12)]), (736, [(2, 3), (4, 5), (9, 10), (11, 12)]), (800, [(2, 3), (4, 5), (7, 8), (9, 10), (11, 12)]), (864, [(2, 3), (4, 5), (9, 10), (11, 12)]), (928, [(2, 3), (4, 5), (9, 10), (11, 12)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1232, [(11, 12)]), (1296, [(7, 8), (11, 12)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1488, [(11, 12)]), (2144, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2400, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2656, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2848, [(2, 3), (4, 5), (7, 8), (9, 10), (11, 12)]), (2912, [(2, 3), (4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 5189626029974520907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5189626029974520907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5189626029974520907 keys moves eq walked)
end FjordLeaf2x16
