import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch026
import Batch029
import Batch036
import Batch040
import Batch045
import Batch046
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch069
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
import Batch119
import Batch121
import Batch125
import Batch126
import Batch131
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
import Batch147
import Batch155
import Batch158
import Batch159
import Batch160
import Batch161
import Batch162
import Batch177
import Batch186
import Batch192
import Batch205
import Batch209
import Batch229
import Batch242
import Batch246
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
import Batch288
import Batch289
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
import Batch316
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x2
def keys : List Nat := [596445891754230859, 1181188066609165534283, 2361779687326576837707, 4722962928761399444555, 9445329411631044658251, 14167695894500689871947, 28334795343109625513035, 33057161825979270726731, 37779528308848915940427, 42501894791718561154123, 47224261274588206367819, 51946627757457851581515, 66113727206066787222603, 70836093688936432436299, 75558460171806077649995, 80280826654675722863691, 85003193137545368077387, 89725559620415013291083, 103892659069023948932171, 108615025551893594145867, 151116323897720401069131, 153477507139155223675979, 155838690380590046282827, 160561056863459691496523, 165283423346329336710219, 179450522794938272351307, 184172889277807917565003, 188895255760677562778699, 193617622243547207992395, 198339988726416853206091, 203062355209286498419787, 217229454657895434060875, 221951821140765079274571, 226674187623634724488267, 231396554106504369701963, 236118920589374014915659, 240841287072243660129355, 255008386520852595770443, 259730753003722240984139]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 148 (v := 596445891754230859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 109 (v := 1181188066609165534283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 145 (v := 2361779687326576837707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 33 (v := 4722962928761399444555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 150 (v := 9445329411631044658251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 38 (v := 14167695894500689871947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 32 (v := 28334795343109625513035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 83 (v := 33057161825979270726731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 47 (v := 37779528308848915940427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 75 (v := 42501894791718561154123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 150 (v := 47224261274588206367819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 143 (v := 51946627757457851581515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 159 (v := 66113727206066787222603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 185 (v := 70836093688936432436299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 100 (v := 75558460171806077649995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 135 (v := 80280826654675722863691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 140 (v := 85003193137545368077387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 148 (v := 89725559620415013291083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 119 (v := 103892659069023948932171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 60 (v := 108615025551893594145867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 85 (v := 151116323897720401069131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 2 (v := 153477507139155223675979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 8 (v := 155838690380590046282827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 120 (v := 160561056863459691496523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 90 (v := 165283423346329336710219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 64 (v := 179450522794938272351307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 136 (v := 184172889277807917565003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 50 (v := 188895255760677562778699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 138 (v := 193617622243547207992395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 54 (v := 198339988726416853206091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 139 (v := 203062355209286498419787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 27 (v := 217229454657895434060875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 64 (v := 221951821140765079274571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 15 (v := 226674187623634724488267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 64 (v := 231396554106504369701963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 143 (v := 236118920589374014915659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 184 (v := 240841287072243660129355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 84 (v := 255008386520852595770443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 125 (v := 259730753003722240984139) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (528, [(11, 12)]), (544, [(4, 5), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (608, [(4, 5), (11, 12)]), (624, [(11, 12)]), (656, [(11, 12)]), (672, [(4, 5), (11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (736, [(4, 5), (11, 12)]), (752, [(11, 12)]), (768, [(7, 8)]), (784, [(11, 12)]), (800, [(7, 8)]), (816, [(11, 12)]), (832, [(7, 8)]), (848, [(11, 12)]), (864, [(7, 8)]), (880, [(11, 12)]), (912, [(11, 12)]), (928, [(4, 5), (11, 12)]), (944, [(11, 12)]), (976, [(11, 12)]), (992, [(4, 5), (11, 12)]), (1008, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2144, [(4, 5), (11, 12)]), (2208, [(4, 5), (11, 12)]), (2272, [(4, 5), (11, 12)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2464, [(4, 5), (11, 12)]), (2528, [(4, 5), (11, 12)]), (2592, [(4, 5), (11, 12)]), (2656, [(4, 5), (11, 12)]), (2720, [(4, 5), (11, 12)]), (2784, [(4, 5), (11, 12)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (2976, [(4, 5), (11, 12)]), (3040, [(4, 5), (11, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 596445891754230859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 596445891754230859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 596445891754230859 keys moves eq walked)
end EmberLeaf7x2
namespace EmberLeaf7x3
def keys : List Nat := [884676267905942603, 591180486626611594315, 1181476296985317246027, 2362067917702728549451, 2952363728061434201163, 3542659538420139852875, 4723251159137551156299, 5313546969496256808011, 5903842779854962459723, 7084434400572373763147, 8265026021289785066571, 9445617642007196369995, 10626209262724607673419, 11806800883442018976843, 12987392504159430280267, 14167984124876841583691, 15348575745594252887115, 16529167366311664190539, 17709758987029075493963, 28335083573485777224779, 29515675194203188528203, 30696266814920599831627, 31876858435638011135051, 33057450056355422438475, 34238041677072833741899, 35418633297790245045323, 36599224918507656348747, 37779816539225067652171, 38370112349583773303883, 38960408159942478955595, 40140999780659890259019, 41321591401377301562443, 42502183022094712865867, 43092478832453418517579, 43682774642812124169291, 44863366263529535472715, 46043957884246946776139, 47224549504964358079563, 48405141125681769382987, 49585732746399180686411, 50766324367116591989835, 51946915987834003293259, 53127507608551414596683, 54308099229268825900107, 55488690849986237203531, 66114015436442938934347, 67294607057160350237771, 68475198677877761541195, 69655790298595172844619, 70836381919312584148043, 72016973540029995451467, 73197565160747406754891, 74378156781464818058315, 75558748402182229361739, 80281114885051874575435, 85003481367921519789131, 89725847850791165002827, 103892947299400100643915, 108615313782269745857611, 151116612128096552780875, 153477795369531375387723, 155838978610966197994571, 158200161852401020601419, 160561345093835843208267, 162922528335270665815115, 165283711576705488421963, 167644894818140311028811, 179450811025314424063051, 181811994266749246669899, 184173177508184069276747, 186534360749618891883595, 188895543991053714490443, 191256727232488537097291, 193617910473923359704139, 195979093715358182310987, 198340276956793004917835, 200701460198227827524683, 203062643439662650131531, 205423826681097472738379, 217229742888271585772619, 219590926129706408379467, 221952109371141230986315, 226674475854010876200011, 231396842336880521413707, 236119208819750166627403, 240841575302619811841099, 255008674751228747482187, 259731041234098392695883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 178 (v := 884676267905942603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 187 (v := 591180486626611594315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 133 (v := 1181476296985317246027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 175 (v := 2362067917702728549451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 85 (v := 2952363728061434201163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 38 (v := 3542659538420139852875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 59 (v := 4723251159137551156299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 50 (v := 5313546969496256808011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 183 (v := 5903842779854962459723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 62 (v := 7084434400572373763147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 4 (v := 8265026021289785066571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 176 (v := 9445617642007196369995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 128 (v := 10626209262724607673419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 59 (v := 11806800883442018976843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 143 (v := 12987392504159430280267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 58 (v := 14167984124876841583691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 129 (v := 15348575745594252887115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 3 (v := 16529167366311664190539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 191 (v := 17709758987029075493963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 56 (v := 28335083573485777224779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 6 (v := 29515675194203188528203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 138 (v := 30696266814920599831627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 101 (v := 31876858435638011135051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 100 (v := 33057450056355422438475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 111 (v := 34238041677072833741899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 86 (v := 35418633297790245045323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 109 (v := 36599224918507656348747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 70 (v := 37779816539225067652171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 163 (v := 38370112349583773303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 154 (v := 38960408159942478955595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 97 (v := 40140999780659890259019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 100 (v := 41321591401377301562443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 93 (v := 42502183022094712865867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 107 (v := 43092478832453418517579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 168 (v := 43682774642812124169291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 167 (v := 44863366263529535472715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 43 (v := 46043957884246946776139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 170 (v := 47224549504964358079563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 44 (v := 48405141125681769382987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 187 (v := 49585732746399180686411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 82 (v := 50766324367116591989835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 153 (v := 51946915987834003293259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 116 (v := 53127507608551414596683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 174 (v := 54308099229268825900107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 162 (v := 55488690849986237203531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 173 (v := 66114015436442938934347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 68 (v := 67294607057160350237771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 130 (v := 68475198677877761541195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 154 (v := 69655790298595172844619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 2 (v := 70836381919312584148043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 65 (v := 72016973540029995451467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 100 (v := 73197565160747406754891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 24 (v := 74378156781464818058315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 126 (v := 75558748402182229361739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 157 (v := 80281114885051874575435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 155 (v := 85003481367921519789131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 158 (v := 89725847850791165002827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 131 (v := 103892947299400100643915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 69 (v := 108615313782269745857611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 113 (v := 151116612128096552780875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 30 (v := 153477795369531375387723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 33 (v := 155838978610966197994571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 76 (v := 158200161852401020601419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 144 (v := 160561345093835843208267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 102 (v := 162922528335270665815115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 107 (v := 165283711576705488421963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 114 (v := 167644894818140311028811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 86 (v := 179450811025314424063051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 149 (v := 181811994266749246669899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 149 (v := 184173177508184069276747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 127 (v := 186534360749618891883595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 73 (v := 188895543991053714490443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 20 (v := 191256727232488537097291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 156 (v := 193617910473923359704139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 95 (v := 195979093715358182310987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 74 (v := 198340276956793004917835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 11 (v := 200701460198227827524683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 148 (v := 203062643439662650131531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 68 (v := 205423826681097472738379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 40 (v := 217229742888271585772619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 16 (v := 219590926129706408379467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 72 (v := 221952109371141230986315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 40 (v := 226674475854010876200011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 84 (v := 231396842336880521413707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 158 (v := 236119208819750166627403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 1 (v := 240841575302619811841099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 96 (v := 255008674751228747482187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 134 (v := 259731041234098392695883) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(4, 5), (11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (536, [(11, 12)]), (552, [(4, 5), (11, 12)]), (568, [(11, 12)]), (600, [(11, 12)]), (616, [(4, 5), (11, 12)]), (632, [(11, 12)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3040, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 11), (10, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 884676267905942603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 884676267905942603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 884676267905942603 keys moves eq walked)
end EmberLeaf7x3
