import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch026
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch067
import Batch069
import Batch094
import Batch099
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
import Batch131
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
import Batch155
import Batch158
import Batch159
import Batch161
import Batch162
import Batch171
import Batch177
import Batch183
import Batch186
import Batch190
import Batch192
import Batch194
import Batch205
import Batch208
import Batch209
import Batch210
import Batch211
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch229
import Batch239
import Batch241
import Batch242
import Batch244
import Batch245
import Batch246
import Batch249
import Batch251
import Batch253
import Batch259
import Batch261
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch288
import Batch289
import Batch291
import Batch292
import Batch293
import Batch296
import Batch297
import Batch300
import Batch301
import Batch302
import Batch310
import Batch313
import Batch315
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x3
def keys : List Nat := [577940011547133003, 1181169560728958436427, 2361761181446369739851, 4722944422881192346699, 9445310905750837560395, 14167677388620482774091, 28334776837229418415179, 33057143320099063628875, 37779509802968708842571, 42501876285838354056267, 47224242768707999269963, 51946609251577644483659, 66113708700186580124747, 70836075183056225338443, 75558441665925870552139, 80280808148795515765835, 85003174631665160979531, 89725541114534806193227, 103892640563143741834315, 108615007046013387048011, 113337373528883032261707, 118059740011752677475403, 122782106494622322689099, 127504472977491967902795, 141671572426100903543883, 146393938908970548757579, 151116305391840193971275, 153477488633275016578123, 155838671874709839184971, 160561038357579484398667, 165283404840449129612363, 179450504289058065253451, 184172870771927710467147, 188895237254797355680843, 193617603737667000894539, 198339970220536646108235, 203062336703406291321931, 217229436152015226963019, 221951802634884872176715, 226674169117754517390411, 231396535600624162604107, 236118902083493807817803, 240841268566363453031499, 255008368014972388672587, 259730734497842033886283, 264453100980711679099979, 269175467463581324313675, 273897833946450969527371, 278620200429320614741067, 292787299877929550382155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 120 (v := 577940011547133003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 84 (v := 1181169560728958436427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 117 (v := 2361761181446369739851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 7 (v := 4722944422881192346699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 130 (v := 9445310905750837560395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 23 (v := 14167677388620482774091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 16 (v := 28334776837229418415179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 76 (v := 33057143320099063628875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 23 (v := 37779509802968708842571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 52 (v := 42501876285838354056267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 136 (v := 47224242768707999269963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 137 (v := 51946609251577644483659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 155 (v := 66113708700186580124747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 181 (v := 70836075183056225338443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 76 (v := 75558441665925870552139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 112 (v := 80280808148795515765835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 133 (v := 85003174631665160979531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 143 (v := 89725541114534806193227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 115 (v := 103892640563143741834315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 57 (v := 108615007046013387048011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 3 (v := 113337373528883032261707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 108 (v := 118059740011752677475403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 150 (v := 122782106494622322689099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 97 (v := 127504472977491967902795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 65 (v := 141671572426100903543883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 149 (v := 146393938908970548757579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 57 (v := 151116305391840193971275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 166 (v := 153477488633275016578123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 174 (v := 155838671874709839184971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 100 (v := 160561038357579484398667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 75 (v := 165283404840449129612363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 48 (v := 179450504289058065253451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 129 (v := 184172870771927710467147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 26 (v := 188895237254797355680843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 115 (v := 193617603737667000894539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 40 (v := 198339970220536646108235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 133 (v := 203062336703406291321931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 23 (v := 217229436152015226963019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 61 (v := 221951802634884872176715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 183 (v := 226674169117754517390411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 41 (v := 231396535600624162604107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 136 (v := 236118902083493807817803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 180 (v := 240841268566363453031499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 80 (v := 255008368014972388672587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 122 (v := 259730734497842033886283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 24 (v := 264453100980711679099979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 44 (v := 269175467463581324313675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 48 (v := 273897833946450969527371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 9 (v := 278620200429320614741067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 162 (v := 292787299877929550382155) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(2, 3), (4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(2, 3), (4, 5), (9, 10), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(2, 3), (4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(2, 3), (4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (544, [(2, 3), (4, 5), (9, 10), (11, 12)]), (608, [(2, 3), (4, 5), (9, 10), (11, 12)]), (672, [(2, 3), (4, 5), (9, 10), (11, 12)]), (736, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(2, 3), (4, 5), (9, 10), (11, 12)]), (992, [(2, 3), (4, 5), (9, 10), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1232, [(11, 12)]), (1280, [(7, 8)]), (1296, [(11, 12)]), (1344, [(7, 8)]), (1360, [(11, 12)]), (1424, [(11, 12)]), (1488, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2144, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2208, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2272, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2464, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2528, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2592, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2656, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2720, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2784, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (2976, [(2, 3), (4, 5), (9, 10), (11, 12)]), (3040, [(2, 3), (4, 5), (9, 10), (11, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 577940011547133003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 577940011547133003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 577940011547133003 keys moves eq walked)
end FjordLeaf2x3
namespace FjordLeaf2x4
def keys : List Nat := [722055199622988875, 591017865558328640587, 1181313675917034292299, 1771609486275739944011, 2361905296634445595723, 2952201106993151247435, 3542496917351856899147, 4723088538069268202571, 5313384348427973854283, 5903680158786679505995, 6493975969145385157707, 7084271779504090809419, 8264863400221502112843, 9445455020938913416267, 10626046641656324719691, 11806638262373736023115, 12987229883091147326539, 14167821503808558629963, 15348413124525969933387, 16529004745243381236811, 17709596365960792540235, 28334920952417494271051, 29515512573134905574475, 30696104193852316877899, 31876695814569728181323, 33057287435287139484747, 34237879056004550788171, 35418470676721962091595, 36599062297439373395019, 37779653918156784698443, 38369949728515490350155, 40140837159591607305291, 42502020401026429912139, 43092316211385135563851, 44863203642461252518987, 47224386883896075125835, 49585570125330897732683, 51946753366765720339531, 54307936608200542946379, 66113852815374655980619, 68475036056809478587467, 70836219298244301194315, 73197402539679123801163, 75558585781113946408011, 76739177401831357711435, 80280952263983591621707, 81461543884701002925131, 85003318746853236835403, 86183910367570648138827, 89725685229722882049099, 90906276850440293352523, 103892784678331817690187, 105073376299049228993611, 108615151161201462903883, 109795742781918874207307, 113337517644071108117579, 118059884126940753331275, 122782250609810398544971, 127504617092680043758667, 141671716541288979399755, 146394083024158624613451, 151116449507028269827147, 151706745317386975478859, 153477632748463092433995, 154067928558821798085707, 155838815989897915040843, 156429111800256620692555, 158199999231332737647691, 160561182472767560254539, 162922365714202382861387, 165283548955637205468235, 167644732197072028075083, 179450648404246141109323, 181811831645680963716171, 184173014887115786323019, 186534198128550608929867, 188895381369985431536715, 189485677180344137188427, 191256564611420254143563, 193617747852855076750411, 194208043663213782402123, 195978931094289899357259, 198340114335724721964107, 200701297577159544570955, 203062480818594367177803, 205423664060029189784651, 217229580267203302818891, 219590763508638125425739, 221951946750072948032587, 226674313232942593246283, 231396679715812238459979, 236119046198681883673675, 240841412681551528887371, 255008512130160464528459, 259730878613030109742155, 264453245095899754955851, 269175611578769400169547, 273897978061639045383243, 278620344544508690596939, 292787443993117626238027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 164 (v := 722055199622988875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 175 (v := 591017865558328640587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 123 (v := 1181313675917034292299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 12 (v := 1771609486275739944011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 161 (v := 2361905296634445595723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 73 (v := 2952201106993151247435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 28 (v := 3542496917351856899147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 47 (v := 4723088538069268202571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 43 (v := 5313384348427973854283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 173 (v := 5903680158786679505995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 131 (v := 6493975969145385157707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 48 (v := 7084271779504090809419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 186 (v := 8264863400221502112843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 163 (v := 9445455020938913416267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 119 (v := 10626046641656324719691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 46 (v := 11806638262373736023115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 134 (v := 12987229883091147326539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 46 (v := 14167821503808558629963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 120 (v := 15348413124525969933387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 181 (v := 16529004745243381236811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 183 (v := 17709596365960792540235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 44 (v := 28334920952417494271051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 190 (v := 29515512573134905574475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 127 (v := 30696104193852316877899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 93 (v := 31876695814569728181323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 89 (v := 33057287435287139484747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 103 (v := 34237879056004550788171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 74 (v := 35418470676721962091595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 102 (v := 36599062297439373395019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 60 (v := 37779653918156784698443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 152 (v := 38369949728515490350155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 89 (v := 40140837159591607305291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 84 (v := 42502020401026429912139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 102 (v := 43092316211385135563851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 159 (v := 44863203642461252518987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 159 (v := 47224386883896075125835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 178 (v := 49585570125330897732683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 147 (v := 51946753366765720339531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 166 (v := 54307936608200542946379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 165 (v := 66113852815374655980619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 123 (v := 68475036056809478587467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 188 (v := 70836219298244301194315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 93 (v := 73197402539679123801163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 114 (v := 75558585781113946408011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 137 (v := 76739177401831357711435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 147 (v := 80280952263983591621707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 69 (v := 81461543884701002925131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 144 (v := 85003318746853236835403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 127 (v := 86183910367570648138827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 151 (v := 89725685229722882049099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 80 (v := 90906276850440293352523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 123 (v := 103892784678331817690187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 52 (v := 105073376299049228993611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 63 (v := 108615151161201462903883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 118 (v := 109795742781918874207307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 26 (v := 113337517644071108117579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 128 (v := 118059884126940753331275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 157 (v := 122782250609810398544971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 100 (v := 127504617092680043758667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 69 (v := 141671716541288979399755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 153 (v := 146394083024158624613451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 100 (v := 151116449507028269827147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 152 (v := 151706745317386975478859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 17 (v := 153477632748463092433995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 134 (v := 154067928558821798085707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 21 (v := 155838815989897915040843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 158 (v := 156429111800256620692555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 62 (v := 158199999231332737647691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 132 (v := 160561182472767560254539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 90 (v := 162922365714202382861387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 95 (v := 165283548955637205468235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 100 (v := 167644732197072028075083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 75 (v := 179450648404246141109323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 139 (v := 181811831645680963716171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 140 (v := 184173014887115786323019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 120 (v := 186534198128550608929867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 63 (v := 188895381369985431536715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 68 (v := 189485677180344137188427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 12 (v := 191256564611420254143563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 147 (v := 193617747852855076750411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 190 (v := 194208043663213782402123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 87 (v := 195978931094289899357259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 63 (v := 198340114335724721964107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 2 (v := 200701297577159544570955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 143 (v := 203062480818594367177803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 61 (v := 205423664060029189784651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 32 (v := 217229580267203302818891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 9 (v := 219590763508638125425739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 66 (v := 221951946750072948032587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 29 (v := 226674313232942593246283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 75 (v := 231396679715812238459979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 147 (v := 236119046198681883673675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 187 (v := 240841412681551528887371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 88 (v := 255008512130160464528459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 128 (v := 259730878613030109742155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 47 (v := 264453245095899754955851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 62 (v := 269175611578769400169547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 55 (v := 273897978061639045383243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 12 (v := 278620344544508690596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 166 (v := 292787443993117626238027) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (92, [(11, 12)]), (100, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(2, 3), (4, 5), (9, 10), (11, 12)]), (616, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1108, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2152, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2600, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2664, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (9, 12), (10, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 722055199622988875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 722055199622988875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 722055199622988875 keys moves eq walked)
end FjordLeaf2x4
