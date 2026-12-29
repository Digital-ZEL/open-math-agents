import Batch000
import Batch001
import Batch002
import Batch013
import Batch018
import Batch019
import Batch026
import Batch046
import Batch047
import Batch048
import Batch054
import Batch057
import Batch070
import Batch071
import Batch072
import Batch079
import Batch081
import Batch094
import Batch100
import Batch101
import Batch110
import Batch111
import Batch121
import Batch135
import Batch136
import Batch141
import Batch142
import Batch162
import Batch163
import Batch164
import Batch171
import Batch174
import Batch186
import Batch190
import Batch191
import Batch195
import Batch196
import Batch199
import Batch200
import Batch201
import Batch205
import Batch208
import Batch210
import Batch211
import Batch212
import Batch216
import Batch220
import Batch223
import Batch228
import Batch229
import Batch230
import Batch231
import Batch241
import Batch253
import Batch254
import Batch259
import Batch264
import Batch265
import Batch270
import Batch275
import Batch278
import Batch281
import Batch282
import Batch287
import Batch293
import Batch295
import Batch301
import Batch302
import Batch303
import Batch309
import Batch313
import Batch315
import Batch316
import Batch317
import Batch319
import Batch320
import Batch321
import Batch322
import Batch323
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf1x0
def keys : List Nat := [300718072202315, 151115727752546719040587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 1 (v := 300718072202315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 127 (v := 151115727752546719040587) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 300718072202315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 300718072202315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 300718072202315 keys moves eq walked)
end DeltaLeaf1x0
namespace DeltaLeaf1x1
def keys : List Nat := [576761470375625803, 1181168382187786929227, 2361760002905198232651, 9445309727209666053195, 11806492968644488660043, 18890042692948956480587, 21251225934383779087435, 28334775658688246907979, 30695958900123069514827, 37779508624427537335371, 40140691865862359942219, 47224241590166827762763, 49585424831601650369611, 75558440487384699044939, 77919623728819521651787, 85003173453123989472331, 87364356694558812079179, 94447906418863279899723, 96809089660298102506571, 103892639384602570327115, 106253822626037392933963, 113337372350341860754507, 115698555591776683361355, 122782105316081151181899, 125143288557515973788747, 151116304213299022464075, 153477487454733845070923, 160561037179038312891467, 162922220420473135498315, 170005770144777603318859, 172366953386212425925707, 179450503110516893746251, 181811686351951716353099, 188895236076256184173643, 191256419317691006780491, 198339969041995474601035, 200701152283430297207883, 226674167939213345883211, 229035351180648168490059, 236118900904952636310603, 238480084146387458917451, 245563633870691926737995, 247924817112126749344843, 255008366836431217165387, 257369550077866039772235, 264453099802170507592779, 266814283043605330199627, 273897832767909798020171, 276259016009344620627019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 112 (v := 576761470375625803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 76 (v := 1181168382187786929227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 109 (v := 2361760002905198232651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 122 (v := 9445309727209666053195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 15 (v := 11806492968644488660043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 138 (v := 18890042692948956480587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 77 (v := 21251225934383779087435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 9 (v := 28334775658688246907979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 106 (v := 30695958900123069514827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 17 (v := 37779508624427537335371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 67 (v := 40140691865862359942219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 132 (v := 47224241590166827762763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 162 (v := 49585424831601650369611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 68 (v := 75558440487384699044939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 89 (v := 77919623728819521651787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 125 (v := 85003173453123989472331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 120 (v := 87364356694558812079179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 45 (v := 94447906418863279899723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 175 (v := 96809089660298102506571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 108 (v := 103892639384602570327115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 150 (v := 106253822626037392933963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 189 (v := 113337372350341860754507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 166 (v := 115698555591776683361355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 146 (v := 122782105316081151181899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 52 (v := 125143288557515973788747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 49 (v := 151116304213299022464075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 158 (v := 153477487454733845070923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 92 (v := 160561037179038312891467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 60 (v := 162922220420473135498315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 69 (v := 170005770144777603318859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 92 (v := 172366953386212425925707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 41 (v := 179450503110516893746251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 119 (v := 181811686351951716353099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 20 (v := 188895236076256184173643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 182 (v := 191256419317691006780491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 36 (v := 198339969041995474601035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 178 (v := 200701152283430297207883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 175 (v := 226674167939213345883211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 34 (v := 229035351180648168490059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 128 (v := 236118900904952636310603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 120 (v := 238480084146387458917451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 141 (v := 245563633870691926737995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 23 (v := 247924817112126749344843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 73 (v := 255008366836431217165387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 101 (v := 257369550077866039772235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 18 (v := 264453099802170507592779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 17 (v := 266814283043605330199627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 44 (v := 273897832767909798020171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 0 (v := 276259016009344620627019) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (1040, [(11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1296, [(11, 12)]), (1328, [(11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 576761470375625803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 576761470375625803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 576761470375625803 keys moves eq walked)
end DeltaLeaf1x1
namespace DeltaLeaf1x2
def keys : List Nat := [1153222222679049291, 2362336463657501656139, 9445886187961969476683, 18890619153701259904075, 28335352119440550331467, 37780085085179840758859, 47224818050919131186251, 75559016948137002468427, 85003749913876292895819, 94448482879615583323211, 103893215845354873750603, 113337948811094164177995, 122782681776833454605387, 151116880674051325887563, 160561613639790616314955, 170006346605529906742347, 179451079571269197169739, 188895812537008487597131, 198340545502747778024523, 226674744399965649306699, 236119477365704939734091, 245564210331444230161483, 255008943297183520588875, 264453676262922811016267, 273898409228662101443659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 185 (v := 1153222222679049291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 182 (v := 2362336463657501656139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 182 (v := 9445886187961969476683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 187 (v := 18890619153701259904075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 61 (v := 28335352119440550331467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 76 (v := 37780085085179840758859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 176 (v := 47224818050919131186251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 132 (v := 75559016948137002468427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 158 (v := 85003749913876292895819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 74 (v := 94448482879615583323211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 133 (v := 103893215845354873750603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 34 (v := 113337948811094164177995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 165 (v := 122782681776833454605387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 120 (v := 151116880674051325887563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 150 (v := 160561613639790616314955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 117 (v := 170006346605529906742347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 91 (v := 179451079571269197169739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 79 (v := 188895812537008487597131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 80 (v := 198340545502747778024523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 46 (v := 226674744399965649306699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 161 (v := 236119477365704939734091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 167 (v := 245564210331444230161483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 98 (v := 255008943297183520588875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 55 (v := 264453676262922811016267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 63 (v := 273898409228662101443659) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(160, [(11, 12)]), (288, [(11, 12)]), (416, [(11, 12)]), (544, [(11, 12)]), (672, [(11, 12)]), (1056, [(11, 12)]), (1184, [(11, 12)]), (1312, [(11, 12)]), (1440, [(11, 12)]), (1568, [(11, 12)]), (1696, [(11, 12)])]
theorem walked : RowMask.check 1153222222679049291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1153222222679049291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1153222222679049291 keys moves eq walked)
end DeltaLeaf1x2
namespace DeltaLeaf1x3
def keys : List Nat := [1729682974982472779, 1182321303692393776203, 2362912924409805079627, 3543504545127216383051, 9446462648714272900171, 10627054269431684203595, 11807645890149095507019, 18891195614453563327563, 20071787235170974630987, 21252378855888385934411, 28335928580192853754955, 29516520200910265058379, 30697111821627676361803, 37780661545932144182347, 40141844787366966789195, 47225394511671434609739, 49586577753106257216587, 75559593408889305891915, 76740185029606717195339, 77920776650324128498763, 85004326374628596319307, 86184917995346007622731, 87365509616063418926155, 94449059340367886746699, 95629650961085298050123, 96810242581802709353547, 103893792306107177174091, 105074383926824588477515, 106254975547541999780939, 113338525271846467601483, 115699708513281290208331, 122783258237585758028875, 125144441479020580635723, 151117457134803629311051, 160562190100542919738443, 170006923066282210165835, 179451656032021500593227, 188896388997760791020619, 198341121963500081448011, 226675320860717952730187, 236120053826457243157579, 245564786792196533584971, 255009519757935824012363, 264454252723675114439755, 273898985689414404867147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 82 (v := 1729682974982472779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 176 (v := 1182321303692393776203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 74 (v := 2362912924409805079627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 78 (v := 3543504545127216383051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 59 (v := 9446462648714272900171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 153 (v := 10627054269431684203595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 93 (v := 11807645890149095507019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 64 (v := 18891195614453563327563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 10 (v := 20071787235170974630987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 137 (v := 21252378855888385934411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 120 (v := 28335928580192853754955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 20 (v := 29516520200910265058379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 166 (v := 30697111821627676361803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 146 (v := 37780661545932144182347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 126 (v := 40141844787366966789195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 35 (v := 47225394511671434609739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 19 (v := 49586577753106257216587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 11 (v := 75559593408889305891915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 161 (v := 76740185029606717195339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 124 (v := 77920776650324128498763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 188 (v := 85004326374628596319307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 137 (v := 86184917995346007622731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 136 (v := 87365509616063418926155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 111 (v := 94449059340367886746699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 165 (v := 95629650961085298050123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 0 (v := 96810242581802709353547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 157 (v := 103893792306107177174091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 58 (v := 105074383926824588477515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 158 (v := 106254975547541999780939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 76 (v := 113338525271846467601483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 173 (v := 115699708513281290208331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 182 (v := 122783258237585758028875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 55 (v := 125144441479020580635723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 17 (v := 151117457134803629311051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 27 (v := 160562190100542919738443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 186 (v := 170006923066282210165835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 150 (v := 179451656032021500593227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 149 (v := 188896388997760791020619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 131 (v := 198341121963500081448011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 116 (v := 226675320860717952730187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 191 (v := 236120053826457243157579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 10 (v := 245564786792196533584971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 122 (v := 255009519757935824012363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 93 (v := 264454252723675114439755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 80 (v := 273898985689414404867147) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (304, [(11, 12)]), (432, [(11, 12)]), (1072, [(11, 12)]), (1200, [(11, 12)]), (1328, [(11, 12)]), (1456, [(11, 12)])]
theorem walked : RowMask.check 1729682974982472779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1729682974982472779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1729682974982472779 keys moves eq walked)
end DeltaLeaf1x3
namespace DeltaLeaf1x4
def keys : List Nat := [4611986736499590219, 9449344952475790017611, 18894077918215080445003, 37783543849693661299787, 75562475712650823009355, 94451941644129403864139, 113341407575607984718923, 151120339438565146428491, 170009805370043727283275, 188899271301522308138059, 226678203164479469847627, 245567669095958050702411, 264457135027436631557195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 167 (v := 4611986736499590219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 111 (v := 9449344952475790017611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 59 (v := 18894077918215080445003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 175 (v := 37783543849693661299787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 43 (v := 75562475712650823009355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 29 (v := 94451941644129403864139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 36 (v := 113341407575607984718923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 91 (v := 151120339438565146428491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 178 (v := 170009805370043727283275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 163 (v := 188899271301522308138059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 146 (v := 226678203164479469847627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 118 (v := 245567669095958050702411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 45 (v := 264457135027436631557195) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)]), (1152, [(11, 12)]), (1408, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 4611986736499590219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4611986736499590219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4611986736499590219 keys moves eq walked)
end DeltaLeaf1x4
