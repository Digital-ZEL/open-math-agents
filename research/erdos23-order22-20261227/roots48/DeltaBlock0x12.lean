import Batch002
import Batch003
import Batch014
import Batch020
import Batch027
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch064
import Batch068
import Batch072
import Batch073
import Batch079
import Batch082
import Batch085
import Batch087
import Batch090
import Batch092
import Batch111
import Batch112
import Batch127
import Batch128
import Batch145
import Batch164
import Batch165
import Batch172
import Batch178
import Batch179
import Batch183
import Batch196
import Batch200
import Batch202
import Batch204
import Batch212
import Batch218
import Batch231
import Batch232
import Batch240
import Batch242
import Batch245
import Batch246
import Batch247
import Batch250
import Batch251
import Batch252
import Batch266
import Batch269
import Batch270
import Batch271
import Batch272
import Batch274
import Batch282
import Batch283
import Batch290
import Batch303
import Batch304
import Batch308
import Batch311
import Batch312
import Batch317
import Batch318
import Batch319
import Batch320
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf0x8
def keys : List Nat := [4041157682768839755, 2365224399117591446603, 4726407640552414053451, 7087590881987236660299, 14171140606291704480843, 16532323847726527087691, 18893507089161349694539, 21254690330596172301387, 23615873572030994908235, 25977056813465817515083, 37782973020639930549323, 42505339503509575763019, 51950072469248866190411, 75561904883597092258891, 80284271366466737472587, 94451370815075673113675, 99173737297945318327371, 113340836746554253968459, 118063203229423899182155, 226677632335425739097163, 245567098266904319951947, 264456564198382900806731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 142 (v := 4041157682768839755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 56 (v := 2365224399117591446603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 170 (v := 4726407640552414053451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 69 (v := 7087590881987236660299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 18 (v := 14171140606291704480843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 98 (v := 16532323847726527087691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 40 (v := 18893507089161349694539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 41 (v := 21254690330596172301387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 77 (v := 23615873572030994908235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 51 (v := 25977056813465817515083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 152 (v := 37782973020639930549323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 102 (v := 42505339503509575763019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 54 (v := 51950072469248866190411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 22 (v := 75561904883597092258891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 177 (v := 80284271366466737472587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 22 (v := 94451370815075673113675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 147 (v := 99173737297945318327371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 24 (v := 113340836746554253968459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 58 (v := 118063203229423899182155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 125 (v := 226677632335425739097163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 111 (v := 245567098266904319951947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 35 (v := 264456564198382900806731) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (6, 7), (10, 11)]), (48, [(3, 4), (6, 7), (10, 11)]), (80, [(3, 4), (6, 7), (10, 11)]), (112, [(3, 4), (6, 7), (10, 11)]), (128, [(3, 4), (6, 7), (10, 11)]), (160, [(3, 4), (6, 7), (10, 11)]), (272, [(3, 4), (6, 7), (10, 11)]), (304, [(3, 4), (6, 7), (10, 11)]), (336, [(3, 4), (6, 7), (10, 11)]), (368, [(11, 12)]), (384, [(3, 4), (6, 7), (10, 11)]), (416, [(3, 4), (6, 7), (10, 11)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (640, [(3, 4), (6, 7), (10, 11)]), (1040, [(3, 4), (6, 7), (10, 11)]), (1104, [(3, 4), (6, 7), (10, 11)]), (1296, [(3, 4), (6, 7), (10, 11)]), (1360, [(3, 4), (6, 7), (10, 11)]), (2048, [(3, 4), (6, 7), (10, 11)]), (2176, [(3, 4), (6, 7), (10, 11)]), (2304, [(3, 4), (6, 7), (10, 11)]), (2432, [(3, 4), (6, 7), (10, 11)]), (2560, [(3, 4), (6, 7), (10, 11)]), (2688, [(3, 4), (6, 7), (10, 11)])]
theorem walked : RowMask.check 4041157682768839755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4041157682768839755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4041157682768839755 keys moves eq walked)
end DeltaLeaf0x8
namespace DeltaLeaf0x9
def keys : List Nat := [4617618435072263243, 18894083549913653118027, 37783549481392233972811, 75562481344349395682379, 94451947275827976537163, 113341413207306557391947, 151120345070263719101515, 170009811001742299956299, 188899276933220880811083, 226678208796178042520651, 245567674727656623375435, 264457140659135204230219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 187 (v := 4617618435072263243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 78 (v := 18894083549913653118027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 191 (v := 37783549481392233972811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 59 (v := 75562481344349395682379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 38 (v := 94451947275827976537163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 49 (v := 113341413207306557391947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 110 (v := 151120345070263719101515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 5 (v := 170009811001742299956299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 179 (v := 188899276933220880811083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 162 (v := 226678208796178042520651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 127 (v := 245567674727656623375435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 58 (v := 264457140659135204230219) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4617618435072263243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4617618435072263243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4617618435072263243 keys moves eq walked)
end DeltaLeaf0x9
namespace DeltaLeaf0x10
def keys : List Nat := [4905848811223974987, 1185497469528635278411, 2366089090246046581835, 3546680710963457885259, 4727272331680869188683, 5907863952398280492107, 7088455573115691795531, 8269047193833103098955, 18894371780289804829771, 20074963401007216133195, 21255555021724627436619, 22436146642442038740043, 23616738263159450043467, 24797329883876861346891, 25977921504594272650315, 37783837711768385684555, 42506204194638030898251, 75562769574725547394123, 76743361195442958697547, 80285136057595192607819, 81465727678312603911243, 94452235506204128248907, 95632827126921539552331, 99174601989073773462603, 100355193609791184766027, 113341701437682709103691, 118064067920552354317387, 151120633300639870813259, 152301224921357282116683, 153481816542074693420107, 154662408162792104723531, 155842999783509516026955, 157023591404226927330379, 158204183024944338633803, 159384774645661749937227, 170010099232118451668043, 171190690852835862971467, 172371282473553274274891, 173551874094270685578315, 174732465714988096881739, 175913057335705508185163, 177093648956422919488587, 188899565163597032522827, 193621931646466677736523, 226678497026554194232395, 227859088647271605535819, 231400863509423839446091, 232581455130141250749515, 245567962958032775087179, 246748554578750186390603, 250290329440902420300875, 251470921061619831604299, 264457428889511355941963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 28 (v := 4905848811223974987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 152 (v := 1185497469528635278411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 79 (v := 2366089090246046581835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 0 (v := 3546680710963457885259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 9 (v := 4727272331680869188683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 177 (v := 5907863952398280492107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 92 (v := 7088455573115691795531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 100 (v := 8269047193833103098955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 111 (v := 18894371780289804829771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 97 (v := 20074963401007216133195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 59 (v := 21255555021724627436619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 117 (v := 22436146642442038740043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 98 (v := 23616738263159450043467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 166 (v := 24797329883876861346891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 68 (v := 25977921504594272650315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 30 (v := 37783837711768385684555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 129 (v := 42506204194638030898251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 88 (v := 75562769574725547394123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 78 (v := 76743361195442958697547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 13 (v := 80285136057595192607819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 162 (v := 81465727678312603911243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 53 (v := 94452235506204128248907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 17 (v := 95632827126921539552331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 161 (v := 99174601989073773462603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 140 (v := 100355193609791184766027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 67 (v := 113341701437682709103691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 70 (v := 118064067920552354317387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 142 (v := 151120633300639870813259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 107 (v := 152301224921357282116683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 100 (v := 153481816542074693420107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 14 (v := 154662408162792104723531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 182 (v := 155842999783509516026955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 53 (v := 157023591404226927330379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 87 (v := 158204183024944338633803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 170 (v := 159384774645661749937227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 37 (v := 170010099232118451668043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 189 (v := 171190690852835862971467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 160 (v := 172371282473553274274891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 147 (v := 173551874094270685578315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 138 (v := 174732465714988096881739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 23 (v := 175913057335705508185163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 111 (v := 177093648956422919488587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 17 (v := 188899565163597032522827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 74 (v := 193621931646466677736523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 191 (v := 226678497026554194232395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 157 (v := 227859088647271605535819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 3 (v := 231400863509423839446091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 167 (v := 232581455130141250749515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 142 (v := 245567962958032775087179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 7 (v := 246748554578750186390603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 140 (v := 250290329440902420300875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 38 (v := 251470921061619831604299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 72 (v := 264457428889511355941963) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(368, [(3, 4), (6, 7), (10, 12), (11, 12)]), (2416, [(3, 4), (6, 7), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4905848811223974987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4905848811223974987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4905848811223974987 keys moves eq walked)
end DeltaLeaf0x10
namespace DeltaLeaf0x11
def keys : List Nat := [5770539939679110219, 2366953781374501717067, 4728137022809324323915, 18895236471418259965003, 21256419712853082571851, 23617602954287905178699, 37784702402896840819787, 42507068885766486033483, 75563634265854002529355, 80286000748723647743051, 94453100197332583384139, 99175466680202228597835, 113342566128811164238923, 118064932611680809452619, 151121497991768325948491, 155843864474637971162187, 170010963923246906803275, 174733330406116552016971, 188900429854725487658059, 193622796337595132871755, 226679361717682649367627, 231401728200552294581323, 245568827649161230222411, 250291194132030875436107, 264458293580639811077195, 269180660063509456290891]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 91 (v := 5770539939679110219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 140 (v := 2366953781374501717067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 67 (v := 4728137022809324323915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 170 (v := 18895236471418259965003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 112 (v := 21256419712853082571851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 149 (v := 23617602954287905178699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 86 (v := 37784702402896840819787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 180 (v := 42507068885766486033483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 143 (v := 75563634265854002529355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 63 (v := 80286000748723647743051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 89 (v := 94453100197332583384139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 190 (v := 99175466680202228597835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 103 (v := 113342566128811164238923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 100 (v := 118064932611680809452619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 12 (v := 151121497991768325948491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 47 (v := 155843864474637971162187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 96 (v := 170010963923246906803275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 187 (v := 174733330406116552016971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 72 (v := 188900429854725487658059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 122 (v := 193622796337595132871755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 51 (v := 226679361717682649367627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 47 (v := 231401728200552294581323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 176 (v := 245568827649161230222411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 164 (v := 250291194132030875436107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 103 (v := 264458293580639811077195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 145 (v := 269180660063509456290891) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)])]
theorem walked : RowMask.check 5770539939679110219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5770539939679110219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5770539939679110219 keys moves eq walked)
end DeltaLeaf0x11
namespace DeltaLeaf0x12
def keys : List Nat := [6923461444285957195, 4729289944313931170891, 18896389392922866811979, 37785855324401447666763, 42508221807271092880459, 75564787187358609376331, 80287153670228254590027, 94454253118837190231115, 113343719050315771085899, 118066085533185416299595, 151122650913272932795467, 170012116844751513650251, 188901582776230094505035, 226680514639187256214603, 245569980570665837069387, 264459446502144417924171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 160 (v := 6923461444285957195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 127 (v := 4729289944313931170891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 47 (v := 18896389392922866811979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 149 (v := 37785855324401447666763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 40 (v := 42508221807271092880459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 8 (v := 75564787187358609376331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 109 (v := 80287153670228254590027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 133 (v := 94454253118837190231115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 142 (v := 113343719050315771085899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 128 (v := 118066085533185416299595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 81 (v := 151122650913272932795467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 165 (v := 170012116844751513650251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 133 (v := 188901582776230094505035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 103 (v := 226680514639187256214603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 22 (v := 245569980570665837069387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 135 (v := 264459446502144417924171) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 6923461444285957195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6923461444285957195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6923461444285957195 keys moves eq walked)
end DeltaLeaf0x12
