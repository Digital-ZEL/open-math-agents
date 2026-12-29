import Batch000
import Batch001
import Batch011
import Batch013
import Batch014
import Batch018
import Batch025
import Batch026
import Batch029
import Batch036
import Batch037
import Batch040
import Batch045
import Batch046
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch069
import Batch070
import Batch071
import Batch078
import Batch079
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch093
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch118
import Batch121
import Batch126
import Batch132
import Batch135
import Batch136
import Batch141
import Batch162
import Batch171
import Batch177
import Batch183
import Batch186
import Batch190
import Batch211
import Batch216
import Batch217
import Batch220
import Batch223
import Batch229
import Batch230
import Batch242
import Batch246
import Batch251
import Batch253
import Batch254
import Batch259
import Batch261
import Batch263
import Batch264
import Batch265
import Batch270
import Batch272
import Batch274
import Batch275
import Batch278
import Batch280
import Batch281
import Batch288
import Batch289
import Batch290
import Batch292
import Batch293
import Batch296
import Batch302
import Batch310
import Batch313
import Batch322
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x3
def keys : List Nat := [874983934378050635, 591170794293083702347, 1181466604651789354059, 1771762415010495005771, 2362058225369200657483, 2952354035727906309195, 3542649846086611960907, 4723241466804023264331, 5903833087521434567755, 7084424708238845871179, 8265016328956257174603, 9445607949673668478027, 10035903760032374129739, 10626199570391079781451, 11806791191108491084875, 12987382811825902388299, 14167974432543313691723, 15348566053260724995147, 16529157673978136298571, 17709749294695547601995, 18890340915412958905419, 20070932536130370208843, 21251524156847781512267, 22432115777565192815691, 23612707398282604119115, 24793299019000015422539, 25973890639717426725963, 27154482260434838029387, 28335073881152249332811, 29515665501869660636235, 30696257122587071939659, 31876848743304483243083, 33057440364021894546507, 34238031984739305849931, 35418623605456717153355, 36599215226174128456779, 37779806846891539760203, 38370102657250245411915, 40140990088326362367051, 42502173329761184973899, 44863356571196007580747, 47224539812630830187595, 47814835622989535839307, 49585723054065652794443, 75558738709848701469771, 76149034520207407121483, 76739330330566112773195, 80281105192718346683467, 81461696813435757986891, 85003471675587991897163, 85593767485946697548875, 86184063296305403200587, 113337670572805863179339, 113927966383164568831051, 118060037055675508393035, 122782403538545153606731, 123372699348903859258443, 151116602435763024888907, 153477785677197847495755, 155838968918632670102603, 158200152160067492709451, 160561335401502315316299, 162922518642937137923147, 165283701884371960529995, 167644885125806783136843, 170006068367241605743691, 172367251608676428350539, 174728434850111250957387, 177089618091546073564235, 179450801332980896171083, 181811984574415718777931, 188895534298720186598475, 191256717540155009205323, 193617900781589831812171, 195979084023024654419019, 198340267264459477025867, 200701450505894299632715, 226674466161677348308043, 231396832644546993521739, 236119199127416638735435, 264453398024634510017611, 269175764507504155231307, 273898130990373800445003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 176 (v := 874983934378050635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 185 (v := 591170794293083702347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 132 (v := 1181466604651789354059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 21 (v := 1771762415010495005771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 173 (v := 2362058225369200657483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 83 (v := 2952354035727906309195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 37 (v := 3542649846086611960907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 58 (v := 4723241466804023264331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 182 (v := 5903833087521434567755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 60 (v := 7084424708238845871179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 3 (v := 8265016328956257174603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 174 (v := 9445607949673668478027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 37 (v := 10035903760032374129739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 127 (v := 10626199570391079781451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 57 (v := 11806791191108491084875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 142 (v := 12987382811825902388299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 57 (v := 14167974432543313691723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 128 (v := 15348566053260724995147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 1 (v := 16529157673978136298571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 190 (v := 17709749294695547601995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 181 (v := 18890340915412958905419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 179 (v := 20070932536130370208843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 108 (v := 21251524156847781512267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 83 (v := 22432115777565192815691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 118 (v := 23612707398282604119115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 100 (v := 24793299019000015422539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 174 (v := 25973890639717426725963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 103 (v := 27154482260434838029387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 54 (v := 28335073881152249332811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 5 (v := 29515665501869660636235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 136 (v := 30696257122587071939659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 100 (v := 31876848743304483243083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 99 (v := 33057440364021894546507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 110 (v := 34238031984739305849931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 84 (v := 35418623605456717153355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 108 (v := 36599215226174128456779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 68 (v := 37779806846891539760203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 161 (v := 38370102657250245411915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 95 (v := 40140990088326362367051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 92 (v := 42502173329761184973899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 165 (v := 44863356571196007580747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 168 (v := 47224539812630830187595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 14 (v := 47814835622989535839307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 185 (v := 49585723054065652794443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 124 (v := 75558738709848701469771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 40 (v := 76149034520207407121483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 143 (v := 76739330330566112773195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 156 (v := 80281105192718346683467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 75 (v := 81461696813435757986891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 153 (v := 85003471675587991897163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 94 (v := 85593767485946697548875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 132 (v := 86184063296305403200587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 33 (v := 113337670572805863179339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 61 (v := 113927966383164568831051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 135 (v := 118060037055675508393035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 164 (v := 122782403538545153606731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 29 (v := 123372699348903859258443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 111 (v := 151116602435763024888907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 28 (v := 153477785677197847495755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 32 (v := 155838968918632670102603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 74 (v := 158200152160067492709451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 142 (v := 160561335401502315316299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 100 (v := 162922518642937137923147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 106 (v := 165283701884371960529995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 112 (v := 167644885125806783136843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 111 (v := 170006068367241605743691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 123 (v := 172367251608676428350539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 42 (v := 174728434850111250957387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 102 (v := 177089618091546073564235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 84 (v := 179450801332980896171083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 147 (v := 181811984574415718777931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 71 (v := 188895534298720186598475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 18 (v := 191256717540155009205323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 155 (v := 193617900781589831812171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 93 (v := 195979084023024654419019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 72 (v := 198340267264459477025867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 9 (v := 200701450505894299632715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 38 (v := 226674466161677348308043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 83 (v := 231396832644546993521739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 156 (v := 236119199127416638735435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 54 (v := 264453398024634510017611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 69 (v := 269175764507504155231307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 62 (v := 273898130990373800445003) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (152, [(11, 12)]), (168, [(4, 5), (9, 10), (11, 12)]), (184, [(11, 12)]), (552, [(4, 5), (9, 10), (11, 12)]), (680, [(4, 5), (9, 10), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 874983934378050635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 874983934378050635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 874983934378050635 keys moves eq walked)
end EmberLeaf1x3
namespace EmberLeaf1x4
def keys : List Nat := [1739675062833185867, 1182331295780244489291, 3543514537215067096139, 4724106157932478399563, 5904697778649889702987, 9446472640802123613259, 10627064261519534916683, 14168839123671768826955, 15349430744389180130379, 18891205606541414040651, 20071797227258825344075, 23613572089411059254347, 24794163710128470557771, 28335938572280704468043, 29516530192998115771467, 33058305055150349681739, 34238896675867760985163, 37780671538019994895435, 42503038020889640109131, 47225404503759285322827, 76740195021694567908427, 81462561504564213122123, 86184927987433858335819, 113338535263934318314571, 118060901746803963528267, 122783268229673608741963, 151117467126891480024139, 155839833609761125237835, 160562200092630770451531, 165284566575500415665227, 170006933058370060878923, 174729299541239706092619, 179451666024109351306315, 184174032506978996520011, 188896398989848641733707, 193618765472718286947403, 198341131955587932161099, 264454262715762965152843, 269176629198632610366539, 273898995681502255580235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 105 (v := 1739675062833185867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 3 (v := 1182331295780244489291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 94 (v := 3543514537215067096139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 169 (v := 4724106157932478399563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 43 (v := 5904697778649889702987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 77 (v := 9446472640802123613259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 163 (v := 10627064261519534916683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 130 (v := 14168839123671768826955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 155 (v := 15349430744389180130379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 79 (v := 18891205606541414040651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 21 (v := 20071797227258825344075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 190 (v := 23613572089411059254347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 126 (v := 24794163710128470557771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 136 (v := 28335938572280704468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 30 (v := 29516530192998115771467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 147 (v := 33058305055150349681739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 127 (v := 34238896675867760985163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 164 (v := 37780671538019994895435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 176 (v := 42503038020889640109131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 46 (v := 47225404503759285322827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 176 (v := 76740195021694567908427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 102 (v := 81462561504564213122123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 143 (v := 86184927987433858335819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 94 (v := 113338535263934318314571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 184 (v := 118060901746803963528267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 191 (v := 122783268229673608741963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 39 (v := 151117467126891480024139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 142 (v := 155839833609761125237835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 44 (v := 160562200092630770451531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 179 (v := 165284566575500415665227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 8 (v := 170006933058370060878923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 113 (v := 174729299541239706092619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 165 (v := 179451666024109351306315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 4 (v := 184174032506978996520011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 164 (v := 188896398989848641733707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 44 (v := 193618765472718286947403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 140 (v := 198341131955587932161099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 109 (v := 264454262715762965152843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 109 (v := 269176629198632610366539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 88 (v := 273898995681502255580235) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (112, [(11, 12)]), (160, [(4, 5), (9, 10)]), (176, [(11, 12)]), (224, [(4, 5), (9, 10)]), (240, [(11, 12)]), (288, [(4, 5), (9, 10)]), (304, [(11, 12)]), (352, [(4, 5), (9, 10)]), (368, [(11, 12)]), (416, [(4, 5), (9, 10)]), (432, [(11, 12)]), (480, [(4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3072, [(4, 5), (9, 10)]), (3136, [(4, 5), (9, 10)]), (3200, [(4, 5), (9, 10)]), (3264, [(4, 5), (9, 10)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 1739675062833185867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1739675062833185867) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1739675062833185867 keys moves eq walked)
end EmberLeaf1x4
