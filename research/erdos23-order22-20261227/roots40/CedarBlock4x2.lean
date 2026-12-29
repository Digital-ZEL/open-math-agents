import Batch000
import Batch013
import Batch018
import Batch028
import Batch029
import Batch039
import Batch046
import Batch056
import Batch062
import Batch063
import Batch067
import Batch070
import Batch081
import Batch086
import Batch091
import Batch093
import Batch101
import Batch105
import Batch108
import Batch109
import Batch110
import Batch126
import Batch135
import Batch144
import Batch162
import Batch174
import Batch177
import Batch184
import Batch186
import Batch191
import Batch192
import Batch194
import Batch195
import Batch200
import Batch202
import Batch205
import Batch208
import Batch209
import Batch210
import Batch211
import Batch217
import Batch220
import Batch223
import Batch228
import Batch229
import Batch240
import Batch241
import Batch245
import Batch246
import Batch250
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch270
import Batch271
import Batch272
import Batch274
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch289
import Batch293
import Batch296
import Batch301
import Batch302
import Batch309
import Batch310
import Batch313
import Batch315
import Batch316
import Batch319
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf4x0
def keys : List Nat := [865867064083531, 151115728317695710921803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 5 (v := 865867064083531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 131 (v := 151115728317695710921803) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 865867064083531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 865867064083531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 865867064083531 keys moves eq walked)
end CedarLeaf4x0
namespace CedarLeaf4x1
def keys : List Nat := [289096243215795275, 1180880716960627098699, 2361472337678038402123, 4722655579112861008971, 7083838820547683615819, 9445022061982506222667, 11806205303417328829515, 14167388544852151436363, 16528571786286974043211, 18889755027721796650059, 21250938269156619256907, 23612121510591441863755, 25973304752026264470603, 28334487993461087077451, 30695671234895909684299, 33056854476330732291147, 35418037717765554897995, 37779220959200377504843, 42501587442070022718539, 47223953924939667932235, 51946320407809313145931, 75558152822157539214411, 77919336063592361821259, 80280519305027184428107, 82641702546462007034955, 85002885787896829641803, 87364069029331652248651, 89725252270766474855499, 92086435512201297462347, 94447618753636120069195, 96808801995070942676043, 99169985236505765282891, 101531168477940587889739, 103892351719375410496587, 106253534960810233103435, 108614718202245055710283, 113337084685114700923979, 118059451167984346137675, 122781817650853991351371, 127504184133723636565067, 151116016548071862633547, 152296608168789273936971, 153477199789506685240395, 155838383030941507847243, 158199566272376330454091, 160560749513811153060939, 162921932755245975667787, 165283115996680798274635, 167644299238115620881483, 170005482479550443488331, 172366665720985266095179, 174727848962420088702027, 177089032203854911308875, 179450215445289733915723, 181811398686724556522571, 184172581928159379129419, 188894948411029024343115, 193617314893898669556811, 198339681376768314770507, 203062047859637959984203, 226673880273986186052683, 229035063515421008659531, 231396246756855831266379, 233757429998290653873227, 236118613239725476480075, 238479796481160299086923, 240840979722595121693771, 243202162964029944300619, 245563346205464766907467, 247924529446899589514315, 250285712688334412121163, 252646895929769234728011, 255008079171204057334859, 257369262412638879941707, 264452812136943347762251, 273897545102682638189643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 70 (v := 289096243215795275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 34 (v := 1180880716960627098699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 74 (v := 2361472337678038402123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 153 (v := 4722655579112861008971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 171 (v := 7083838820547683615819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 84 (v := 9445022061982506222667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 178 (v := 11806205303417328829515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 183 (v := 14167388544852151436363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 141 (v := 16528571786286974043211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 107 (v := 18889755027721796650059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 53 (v := 21250938269156619256907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 56 (v := 23612121510591441863755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 132 (v := 25973304752026264470603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 168 (v := 28334487993461087077451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 84 (v := 30695671234895909684299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 53 (v := 33056854476330732291147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 50 (v := 35418037717765554897995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 171 (v := 37779220959200377504843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 15 (v := 42501587442070022718539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 105 (v := 47223953924939667932235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 120 (v := 51946320407809313145931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 35 (v := 75558152822157539214411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 76 (v := 77919336063592361821259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 75 (v := 80280519305027184428107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 161 (v := 82641702546462007034955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 110 (v := 85002885787896829641803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 114 (v := 87364069029331652248651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 129 (v := 89725252270766474855499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 124 (v := 92086435512201297462347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 26 (v := 94447618753636120069195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 167 (v := 96808801995070942676043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 28 (v := 99169985236505765282891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 13 (v := 101531168477940587889739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 97 (v := 103892351719375410496587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 146 (v := 106253534960810233103435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 45 (v := 108614718202245055710283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 167 (v := 113337084685114700923979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 85 (v := 118059451167984346137675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 136 (v := 122781817650853991351371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 90 (v := 127504184133723636565067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 8 (v := 151116016548071862633547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 1 (v := 152296608168789273936971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 124 (v := 153477199789506685240395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 129 (v := 155838383030941507847243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 187 (v := 158199566272376330454091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 55 (v := 160560749513811153060939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 32 (v := 162921932755245975667787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 44 (v := 165283115996680798274635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 64 (v := 167644299238115620881483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 39 (v := 170005482479550443488331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 68 (v := 172366665720985266095179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 174 (v := 174727848962420088702027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 60 (v := 177089032203854911308875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 9 (v := 179450215445289733915723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 98 (v := 181811398686724556522571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 109 (v := 184172581928159379129419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 174 (v := 188894948411029024343115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 79 (v := 193617314893898669556811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 9 (v := 198339681376768314770507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 116 (v := 203062047859637959984203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 142 (v := 226673880273986186052683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 21 (v := 229035063515421008659531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 5 (v := 231396246756855831266379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 13 (v := 233757429998290653873227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 113 (v := 236118613239725476480075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 114 (v := 238479796481160299086923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 167 (v := 240840979722595121693771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 93 (v := 243202162964029944300619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 122 (v := 245563346205464766907467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 15 (v := 247924529446899589514315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 58 (v := 250285712688334412121163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 42 (v := 252646895929769234728011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 62 (v := 255008079171204057334859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 97 (v := 257369262412638879941707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 190 (v := 264452812136943347762251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 34 (v := 273897545102682638189643) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(3, 4), (6, 7), (11, 12)]), (80, [(3, 4), (6, 7), (11, 12)]), (112, [(3, 4), (6, 7), (11, 12)]), (272, [(3, 4), (6, 7), (11, 12)]), (304, [(3, 4), (6, 7), (11, 12)]), (336, [(3, 4), (6, 7), (11, 12)]), (368, [(3, 4), (6, 7), (11, 12)]), (1504, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 10), (8, 12), (9, 12), (11, 12)]), (2096, [(3, 4), (6, 7), (11, 12)]), (2128, [(3, 4), (6, 7), (11, 12)]), (2160, [(3, 4), (6, 7), (11, 12)]), (2320, [(3, 4), (6, 7), (11, 12)]), (2352, [(3, 4), (6, 7), (11, 12)]), (2384, [(3, 4), (6, 7), (11, 12)]), (2416, [(3, 4), (6, 7), (11, 12)]), (2528, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 11), (8, 12), (9, 12), (10, 11), (11, 12)]), (3520, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11), (8, 12), (9, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3776, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 289096243215795275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 289096243215795275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 289096243215795275 keys moves eq walked)
end CedarLeaf4x1
namespace CedarLeaf4x2
def keys : List Nat := [1153787371670930507, 2362337028806493537355, 4723520270241316144203, 14168253235980606571595, 18890619718850251785291, 23612986201719896998987, 33057719167459187426379, 37780085650328832640075, 42502452133198477853771, 51947185098937768281163, 75559017513285994349643, 80281383996155639563339, 89726116961894929990731, 94448483444764575204427, 99170849927634220418123, 108615582893373510845515, 113337949376243156059211, 118060315859112801272907, 127505048824852091700299, 151116881239200317768779, 155839247722069962982475, 165283980687809253409867, 170006347170678898623563, 174728713653548543837259, 184173446619287834264651, 188895813102157479478347, 193618179585027124692043, 203062912550766415119435, 226674744965114641187915, 231397111447984286401611, 240841844413723576829003, 245564210896593222042699, 250286577379462867256395, 264453676828071802897483, 269176043310941448111179, 278620776276680738538571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 189 (v := 1153787371670930507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 186 (v := 2362337028806493537355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 68 (v := 4723520270241316144203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 64 (v := 14168253235980606571595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 190 (v := 18890619718850251785291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 124 (v := 23612986201719896998987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 105 (v := 33057719167459187426379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 78 (v := 37780085650328832640075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 99 (v := 42502452133198477853771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 157 (v := 51947185098937768281163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 135 (v := 75559017513285994349643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 165 (v := 80281383996155639563339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 162 (v := 89726116961894929990731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 77 (v := 94448483444764575204427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 67 (v := 99170849927634220418123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 72 (v := 108615582893373510845515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 36 (v := 113337949376243156059211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 136 (v := 118060315859112801272907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 105 (v := 127505048824852091700299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 124 (v := 151116881239200317768779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 42 (v := 155839247722069962982475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 113 (v := 165283980687809253409867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 120 (v := 170006347170678898623563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 48 (v := 174728713653548543837259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 154 (v := 184173446619287834264651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 81 (v := 188895813102157479478347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 162 (v := 193618179585027124692043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 152 (v := 203062912550766415119435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 49 (v := 226674744965114641187915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 90 (v := 231397111447984286401611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 5 (v := 240841844413723576829003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 170 (v := 245564210896593222042699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 92 (v := 250286577379462867256395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 57 (v := 264453676828071802897483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 70 (v := 269176043310941448111179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 17 (v := 278620776276680738538571) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(3, 4), (6, 7)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(3, 4), (6, 7)]), (416, [(11, 12)]), (480, [(11, 12)]), (640, [(3, 4), (6, 7)]), (1056, [(11, 12)]), (1120, [(11, 12)]), (1152, [(3, 4), (6, 7)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (1408, [(3, 4), (6, 7)]), (1440, [(11, 12)]), (1504, [(11, 12)]), (1664, [(3, 4), (6, 7)]), (2176, [(3, 4), (6, 7)]), (2432, [(3, 4), (6, 7)]), (2688, [(3, 4), (6, 7)]), (3200, [(3, 4), (6, 7)]), (3456, [(3, 4), (6, 7)]), (3520, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11), (8, 12), (9, 12)]), (3712, [(3, 4), (6, 7)])]
theorem walked : RowMask.check 1153787371670930507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1153787371670930507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1153787371670930507 keys moves eq walked)
end CedarLeaf4x2
