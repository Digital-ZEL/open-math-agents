import Batch002
import Batch012
import Batch014
import Batch018
import Batch019
import Batch025
import Batch026
import Batch030
import Batch036
import Batch037
import Batch039
import Batch041
import Batch044
import Batch045
import Batch048
import Batch055
import Batch057
import Batch058
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch095
import Batch100
import Batch102
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch111
import Batch119
import Batch121
import Batch122
import Batch125
import Batch127
import Batch131
import Batch133
import Batch135
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch171
import Batch178
import Batch183
import Batch187
import Batch193
import Batch206
import Batch209
import Batch211
import Batch216
import Batch218
import Batch220
import Batch221
import Batch223
import Batch226
import Batch228
import Batch230
import Batch231
import Batch242
import Batch254
import Batch259
import Batch276
import Batch278
import Batch282
import Batch288
import Batch294
import Batch296
import Batch300
import Batch301
import Batch303
import Batch314
import Batch320
import Batch322
import Batch323
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x17
def keys : List Nat := [3172294871889249355, 593468105230594901067, 1183763915589300552779, 1774059725948006204491, 2364355536306711856203, 2954651346665417507915, 3544947157024123159627, 4725538777741534463051, 5315834588100240114763, 5906130398458945766475, 6496426208817651418187, 7086722019176357069899, 7677017829535062721611, 8267313639893768373323, 9447905260611179676747, 10628496881328590980171, 11809088502046002283595, 12989680122763413587019, 14170271743480824890443, 15350863364198236193867, 16531454984915647497291, 17712046605633058800715, 28337371192089760531531, 29517962812807171834955, 30698554433524583138379, 31879146054241994441803, 33059737674959405745227, 34240329295676817048651, 35420920916394228352075, 36601512537111639655499, 37782104157829050958923, 38372399968187756610635, 40143287399263873565771, 40733583209622579217483, 42504470640698696172619, 43094766451057401824331, 44865653882133518779467, 45455949692492224431179, 47226837123568341386315, 49588020365003163993163, 51949203606437986600011, 54310386847872809206859, 66116303055046922241099, 68477486296481744847947, 70838669537916567454795, 73199852779351390061643, 75561036020786212668491, 76151331831144918320203, 80283402503655857882187, 80873698314014563533899, 85005768986525503095883, 89728135469395148309579, 103895234918004083950667, 108617601400873729164363, 113339967883743374378059, 113930263694102080029771, 118062334366613019591755, 118652630176971725243467, 122784700849482664805451, 127507067332352310019147, 141674166780961245660235, 146396533263830890873931, 151118899746700536087627, 153480082988135358694475, 160563632712439826515019, 162924815953874649121867, 179453098643918407369803, 181814281885353229976651, 188897831609657697797195, 191259014851092520404043, 198342564575396988224587, 200703747816831810831435, 217232030506875569079371, 219593213748310391686219, 226676763472614859506763, 236121496438354149934155, 255010962369832730788939, 264455695335572021216331, 273900428301311311643723, 292789894232789892498507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 59 (v := 3172294871889249355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 44 (v := 593468105230594901067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 93 (v := 1183763915589300552779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 40 (v := 1774059725948006204491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 171 (v := 2364355536306711856203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 113 (v := 2954651346665417507915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 138 (v := 3544947157024123159627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 108 (v := 4725538777741534463051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 86 (v := 5315834588100240114763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 124 (v := 5906130398458945766475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 147 (v := 6496426208817651418187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 1 (v := 7086722019176357069899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 119 (v := 7677017829535062721611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 50 (v := 8267313639893768373323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 15 (v := 9447905260611179676747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 21 (v := 10628496881328590980171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 180 (v := 11809088502046002283595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 177 (v := 12989680122763413587019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 180 (v := 14170271743480824890443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 176 (v := 15350863364198236193867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 77 (v := 16531454984915647497291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 27 (v := 17712046605633058800715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 49 (v := 28337371192089760531531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 64 (v := 29517962812807171834955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 33 (v := 30698554433524583138379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 128 (v := 31879146054241994441803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 186 (v := 33059737674959405745227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 144 (v := 34240329295676817048651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 138 (v := 35420920916394228352075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 129 (v := 36601512537111639655499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 92 (v := 37782104157829050958923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 12 (v := 38372399968187756610635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 186 (v := 40143287399263873565771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 55 (v := 40733583209622579217483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 55 (v := 42504470640698696172619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 126 (v := 43094766451057401824331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 49 (v := 44865653882133518779467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 22 (v := 45455949692492224431179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 134 (v := 47226837123568341386315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 69 (v := 49588020365003163993163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 31 (v := 51949203606437986600011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 22 (v := 54310386847872809206859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 60 (v := 66116303055046922241099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 171 (v := 68477486296481744847947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 60 (v := 70838669537916567454795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 133 (v := 73199852779351390061643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 148 (v := 75561036020786212668491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 53 (v := 76151331831144918320203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 124 (v := 80283402503655857882187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 31 (v := 80873698314014563533899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 60 (v := 85005768986525503095883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 26 (v := 89728135469395148309579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 16 (v := 103895234918004083950667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 120 (v := 108617601400873729164363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 173 (v := 113339967883743374378059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 76 (v := 113930263694102080029771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 30 (v := 118062334366613019591755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 70 (v := 118652630176971725243467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 35 (v := 122784700849482664805451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 136 (v := 127507067332352310019147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 121 (v := 141674166780961245660235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 6 (v := 146396533263830890873931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 181 (v := 151118899746700536087627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 90 (v := 153480082988135358694475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 169 (v := 160563632712439826515019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 156 (v := 162924815953874649121867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 74 (v := 179453098643918407369803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 184 (v := 181814281885353229976651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 87 (v := 188897831609657697797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 56 (v := 191259014851092520404043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 32 (v := 198342564575396988224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 42 (v := 200703747816831810831435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 115 (v := 217232030506875569079371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 33 (v := 219593213748310391686219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 60 (v := 226676763472614859506763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 63 (v := 236121496438354149934155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 173 (v := 255010962369832730788939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 186 (v := 264455695335572021216331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 124 (v := 273900428301311311643723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 26 (v := 292789894232789892498507) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3172294871889249355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3172294871889249355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3172294871889249355 keys moves eq walked)
end FjordLeaf6x17
namespace FjordLeaf6x18
def keys : List Nat := [3460525248040961099, 2364643766682863567947, 4725827008117686174795, 7087010249552508781643, 9448193490987331388491, 11809376732422153995339, 14170559973856976602187, 28337659422465912243275, 30698842663900734850123, 33060025905335557456971, 37782392388205202670667, 40143575629640025277515, 42504758871074847884363, 47227125353944493098059, 49588308595379315704907, 51949491836814138311755, 66116591285423073952843, 68477774526857896559691, 70838957768292719166539, 75561324251162364380235, 80283690734032009593931, 85006057216901654807627, 89728423699771300021323, 103895523148380235662411, 108617889631249880876107, 113340256114119526089803, 118062622596989171303499, 122784989079858816517195, 127507355562728461730891, 141674455011337397371979, 146396821494207042585675, 151119187977076687799371, 160563920942815978226763, 179453386874294559081547, 188898119840033849508939, 198342852805773139936331, 217232318737251720791115, 226677051702991011218507, 236121784668730301645899, 255011250600208882500683, 264455983565948172928075, 273900716531687463355467, 292790182463166044210251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 76 (v := 3460525248040961099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 188 (v := 2364643766682863567947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 119 (v := 4725827008117686174795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 15 (v := 7087010249552508781643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 30 (v := 9448193490987331388491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 3 (v := 11809376732422153995339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 186 (v := 14170559973856976602187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 63 (v := 28337659422465912243275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 43 (v := 30698842663900734850123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 191 (v := 33060025905335557456971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 102 (v := 37782392388205202670667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 1 (v := 40143575629640025277515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 62 (v := 42504758871074847884363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 143 (v := 47227125353944493098059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 76 (v := 49588308595379315704907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 36 (v := 51949491836814138311755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 67 (v := 66116591285423073952843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 176 (v := 68477774526857896559691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 64 (v := 70838957768292719166539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 161 (v := 75561324251162364380235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 134 (v := 80283690734032009593931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 72 (v := 85006057216901654807627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 31 (v := 89728423699771300021323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 27 (v := 103895523148380235662411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 124 (v := 108617889631249880876107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 181 (v := 113340256114119526089803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 34 (v := 118062622596989171303499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 41 (v := 122784989079858816517195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 138 (v := 127507355562728461730891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 126 (v := 141674455011337397371979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 8 (v := 146396821494207042585675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 3 (v := 151119187977076687799371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 183 (v := 160563920942815978226763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 87 (v := 179453386874294559081547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 96 (v := 188898119840033849508939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 40 (v := 198342852805773139936331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 121 (v := 217232318737251720791115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 73 (v := 226677051702991011218507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 75 (v := 236121784668730301645899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 184 (v := 255011250600208882500683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 2 (v := 264455983565948172928075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 130 (v := 273900716531687463355467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 31 (v := 292790182463166044210251) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3460525248040961099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3460525248040961099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3460525248040961099 keys moves eq walked)
end FjordLeaf6x18
