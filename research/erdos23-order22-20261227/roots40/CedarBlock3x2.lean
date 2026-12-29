import Batch000
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch056
import Batch057
import Batch070
import Batch078
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch109
import Batch110
import Batch121
import Batch126
import Batch132
import Batch162
import Batch171
import Batch174
import Batch176
import Batch177
import Batch183
import Batch184
import Batch186
import Batch195
import Batch199
import Batch200
import Batch202
import Batch204
import Batch205
import Batch210
import Batch211
import Batch216
import Batch217
import Batch220
import Batch228
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch249
import Batch251
import Batch252
import Batch253
import Batch259
import Batch264
import Batch269
import Batch270
import Batch271
import Batch272
import Batch273
import Batch274
import Batch280
import Batch281
import Batch287
import Batch289
import Batch292
import Batch301
import Batch308
import Batch309
import Batch310
import Batch312
import Batch313
import Batch316
import Batch318
import Batch319
import Batch320
import Batch322
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x0
def keys : List Nat := [4813113774244939, 151115732264942421083211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 18 (v := 4813113774244939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 145 (v := 151115732264942421083211) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 4813113774244939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4813113774244939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4813113774244939 keys moves eq walked)
end CedarLeaf3x0
namespace CedarLeaf3x1
def keys : List Nat := [293043489925956683, 1180884664207337260107, 2361476284924748563531, 3542067905642159866955, 4722659526359571170379, 5903251147076982473803, 7083842767794393777227, 8264434388511805080651, 9445026009229216384075, 11806209250664038990923, 18889758974968506811467, 20070350595685918114891, 21250942216403329418315, 22431533837120740721739, 23612125457838152025163, 24792717078555563328587, 25973308699272974632011, 27153900319990385935435, 37779224906447087666251, 40140408147881910273099, 42501591389316732879947, 44862774630751555486795, 75558156769404249375819, 76738748390121660679243, 77919340010839071982667, 79099931631556483286091, 80280523252273894589515, 81461114872991305892939, 82641706493708717196363, 83822298114426128499787, 94447622700882830230603, 95628214321600241534027, 96808805942317652837451, 97989397563035064140875, 99169989183752475444299, 100350580804469886747723, 101531172425187298051147, 102711764045904709354571, 113337088632361411085387, 115698271873796233692235, 118059455115231056299083, 120420638356665878905931, 151116020495318572794955, 152296612116035984098379, 153477203736753395401803, 154657795357470806705227, 155838386978188218008651, 157018978598905629312075, 158199570219623040615499, 159380161840340451918923, 160560753461057863222347, 162921936702492685829195, 170005486426797153649739, 171186078047514564953163, 172366669668231976256587, 173547261288949387560011, 174727852909666798863435, 175908444530384210166859, 177089036151101621470283, 178269627771819032773707, 188894952358275734504523, 191256135599710557111371, 193617318841145379718219, 195978502082580202325067, 226673884221232896214091, 227854475841950307517515, 229035067462667718820939, 230215659083385130124363, 231396250704102541427787, 232576842324819952731211, 233757433945537364034635, 234938025566254775338059, 245563350152711477068875, 246743941773428888372299, 247924533394146299675723, 249105125014863710979147, 250285716635581122282571, 251466308256298533585995, 252646899877015944889419, 264452816084190057923659, 266813999325624880530507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 79 (v := 293043489925956683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 43 (v := 1180884664207337260107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 81 (v := 2361476284924748563531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 2 (v := 3542067905642159866955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 162 (v := 4722659526359571170379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 152 (v := 5903251147076982473803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 178 (v := 7083842767794393777227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 165 (v := 8264434388511805080651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 93 (v := 9445026009229216384075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 185 (v := 11806209250664038990923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 111 (v := 18889758974968506811467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 159 (v := 20070350595685918114891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 56 (v := 21250942216403329418315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 68 (v := 22431533837120740721739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 60 (v := 23612125457838152025163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 84 (v := 24792717078555563328587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 135 (v := 25973308699272974632011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 93 (v := 27153900319990385935435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 179 (v := 37779224906447087666251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 49 (v := 40140408147881910273099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 23 (v := 42501591389316732879947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 124 (v := 44862774630751555486795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 43 (v := 75558156769404249375819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 118 (v := 76738748390121660679243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 79 (v := 77919340010839071982667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 179 (v := 79099931631556483286091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 83 (v := 80280523252273894589515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 53 (v := 81461114872991305892939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 164 (v := 82641706493708717196363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 58 (v := 83822298114426128499787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 30 (v := 94447622700882830230603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 146 (v := 95628214321600241534027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 168 (v := 96808805942317652837451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 5 (v := 97989397563035064140875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 32 (v := 99169989183752475444299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 100 (v := 100350580804469886747723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 14 (v := 101531172425187298051147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 90 (v := 102711764045904709354571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 175 (v := 113337088632361411085387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 163 (v := 115698271873796233692235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 92 (v := 118059455115231056299083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 96 (v := 120420638356665878905931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 17 (v := 151116020495318572794955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 10 (v := 152296612116035984098379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 131 (v := 153477203736753395401803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 165 (v := 154657795357470806705227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 138 (v := 155838386978188218008651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 188 (v := 157018978598905629312075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 2 (v := 158199570219623040615499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 144 (v := 159380161840340451918923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 64 (v := 160560753461057863222347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 39 (v := 162921936702492685829195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 43 (v := 170005486426797153649739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 140 (v := 171186078047514564953163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 71 (v := 172366669668231976256587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 130 (v := 173547261288949387560011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 178 (v := 174727852909666798863435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 184 (v := 175908444530384210166859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 63 (v := 177089036151101621470283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 179 (v := 178269627771819032773707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 182 (v := 188894952358275734504523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 164 (v := 191256135599710557111371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 87 (v := 193617318841145379718219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 52 (v := 195978502082580202325067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 150 (v := 226673884221232896214091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 109 (v := 227854475841950307517515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 24 (v := 229035067462667718820939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 175 (v := 230215659083385130124363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 13 (v := 231396250704102541427787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 138 (v := 232576842324819952731211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 16 (v := 233757433945537364034635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 98 (v := 234938025566254775338059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 126 (v := 245563350152711477068875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 177 (v := 246743941773428888372299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 16 (v := 247924533394146299675723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 53 (v := 249105125014863710979147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 62 (v := 250285716635581122282571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 25 (v := 251466308256298533585995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 43 (v := 252646899877015944889419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 5 (v := 264452816084190057923659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 14 (v := 266813999325624880530507) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2256, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2272, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2288, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2512, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3680, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 293043489925956683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 293043489925956683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 293043489925956683 keys moves eq walked)
end CedarLeaf3x1
namespace CedarLeaf3x2
def keys : List Nat := [581273866077668427, 1181172894583488971851, 2361764515300900275275, 4722947756735722882123, 7084130998170545488971, 9445314239605368095819, 11806497481040190702667, 18890047205344658523211, 21251230446779481130059, 23612413688214303736907, 25973596929649126343755, 37779513136823239377995, 40140696378258061984843, 42501879619692884591691, 44863062861127707198539, 75558444999780401087563, 77919628241215223694411, 80280811482650046301259, 82641994724084868908107, 94447910931258981942347, 96809094172693804549195, 99170277414128627156043, 101531460655563449762891, 113337376862737562797131, 115698560104172385403979, 118059743345607208010827, 120420926587042030617675, 151116308725694724506699, 153477491967129547113547, 155838675208564369720395, 158199858449999192327243, 160561041691434014934091, 162922224932868837540939, 170005774657173305361483, 172366957898608127968331, 174728141140042950575179, 177089324381477773182027, 188895240588651886216267, 191256423830086708823115, 193617607071521531429963, 195978790312956354036811, 226674172451609047925835, 229035355693043870532683, 231396538934478693139531, 233757722175913515746379, 245563638383087628780619, 247924821624522451387467, 250286004865957273994315, 252647188107392096601163, 264453104314566209635403, 266814287556001032242251, 269175470797435854849099, 271536654038870677455947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 126 (v := 581273866077668427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 89 (v := 1181172894583488971851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 123 (v := 2361764515300900275275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 13 (v := 4722947756735722882123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 22 (v := 7084130998170545488971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 135 (v := 9445314239605368095819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 25 (v := 11806497481040190702667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 146 (v := 18890047205344658523211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 81 (v := 21251230446779481130059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 88 (v := 23612413688214303736907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 154 (v := 25973596929649126343755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 29 (v := 37779513136823239377995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 73 (v := 40140696378258061984843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 58 (v := 42501879619692884591691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 145 (v := 44863062861127707198539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 82 (v := 75558444999780401087563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 95 (v := 77919628241215223694411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 118 (v := 80280811482650046301259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 178 (v := 82641994724084868908107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 53 (v := 94447910931258981942347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 177 (v := 96809094172693804549195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 49 (v := 99170277414128627156043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 20 (v := 101531460655563449762891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 9 (v := 113337376862737562797131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 168 (v := 115698560104172385403979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 114 (v := 118059743345607208010827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 98 (v := 120420926587042030617675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 63 (v := 151116308725694724506699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 172 (v := 153477491967129547113547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 180 (v := 155838675208564369720395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 37 (v := 158199858449999192327243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 105 (v := 160561041691434014934091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 70 (v := 162922224932868837540939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 77 (v := 170005774657173305361483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 96 (v := 172366957898608127968331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 13 (v := 174728141140042950575179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 82 (v := 177089324381477773182027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 32 (v := 188895240588651886216267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 188 (v := 191256423830086708823115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 121 (v := 193617607071521531429963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 73 (v := 195978790312956354036811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 189 (v := 226674172451609047925835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 40 (v := 229035355693043870532683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 47 (v := 231396538934478693139531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 30 (v := 233757722175913515746379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 149 (v := 245563638383087628780619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 25 (v := 247924821624522451387467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 78 (v := 250286004865957273994315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 48 (v := 252647188107392096601163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 30 (v := 264453104314566209635403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 19 (v := 266814287556001032242251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 50 (v := 269175470797435854849099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 29 (v := 271536654038870677455947) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(11, 12)]), (1040, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1296, [(11, 12)]), (1328, [(11, 12)]), (1360, [(11, 12)]), (1392, [(11, 12)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2272, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 581273866077668427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 581273866077668427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 581273866077668427 keys moves eq walked)
end CedarLeaf3x2
