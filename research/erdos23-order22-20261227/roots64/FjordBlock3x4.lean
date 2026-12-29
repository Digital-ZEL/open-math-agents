import Batch000
import Batch001
import Batch011
import Batch013
import Batch018
import Batch019
import Batch025
import Batch026
import Batch029
import Batch036
import Batch040
import Batch044
import Batch045
import Batch046
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch067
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
import Batch121
import Batch125
import Batch126
import Batch131
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
import Batch155
import Batch158
import Batch160
import Batch161
import Batch162
import Batch177
import Batch186
import Batch192
import Batch205
import Batch209
import Batch211
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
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
import Batch316
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x3
def keys : List Nat := [866662968908088395, 591162473327613740107, 1181458283686319391819, 2362049904403730695243, 2952345714762436346955, 3542641525121141998667, 4723233145838553302091, 5313528956197258953803, 5903824766555964605515, 7084416387273375908939, 7674712197632081560651, 8265008007990787212363, 9445599628708198515787, 10626191249425609819211, 11806782870143021122635, 12987374490860432426059, 14167966111577843729483, 15348557732295255032907, 16529149353012666336331, 17709740973730077639755, 28335065560186779370571, 29515657180904190673995, 30696248801621601977419, 31876840422339013280843, 33057432043056424584267, 34238023663773835887691, 35418615284491247191115, 36599206905208658494539, 37779798525926069797963, 38370094336284775449675, 40140981767360892404811, 40731277577719598056523, 42502165008795715011659, 43092460819154420663371, 44863348250230537618507, 45453644060589243270219, 47224531491665360225355, 49585714733100182832203, 51946897974535005439051, 54308081215969828045899, 66113997423143941080139, 68475180664578763686987, 70836363906013586293835, 73197547147448408900683, 75558730388883231507531, 80281096871752876721227, 85003463354622521934923, 89725829837492167148619, 103892929286101102789707, 108615295768970748003403, 113337662251840393217099, 118060028734710038430795, 122782395217579683644491, 127504761700449328858187, 141671861149058264499275, 146394227631927909712971, 151116594114797554926667, 153477777356232377533515, 155838960597667200140363, 158200143839102022747211, 160561327080536845354059, 162922510321971667960907, 165283693563406490567755, 167644876804841313174603, 179450793012015426208843, 181811976253450248815691, 184173159494885071422539, 186534342736319894029387, 188895525977754716636235, 191256709219189539243083, 193617892460624361849931, 195979075702059184456779, 198340258943494007063627, 200701442184928829670475, 203062625426363652277323, 205423808667798474884171, 217229724874972587918411, 219590908116407410525259, 221952091357842233132107, 224313274599277055738955, 226674457840711878345803, 231396824323581523559499, 236119190806451168773195, 240841557289320813986891, 255008656737929749627979, 259731023220799394841675, 264453389703669040055371, 269175756186538685269067, 273898122669408330482763, 278620489152277975696459, 292787588600886911337547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 172 (v := 866662968908088395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 183 (v := 591162473327613740107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 130 (v := 1181458283686319391819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 169 (v := 2362049904403730695243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 81 (v := 2952345714762436346955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 35 (v := 3542641525121141998667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 54 (v := 4723233145838553302091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 49 (v := 5313528956197258953803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 180 (v := 5903824766555964605515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 56 (v := 7084416387273375908939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 102 (v := 7674712197632081560651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 1 (v := 8265008007990787212363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 171 (v := 9445599628708198515787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 125 (v := 10626191249425609819211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 54 (v := 11806782870143021122635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 140 (v := 12987374490860432426059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 53 (v := 14167966111577843729483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 126 (v := 15348557732295255032907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 189 (v := 16529149353012666336331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 188 (v := 17709740973730077639755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 51 (v := 28335065560186779370571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 3 (v := 29515657180904190673995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 133 (v := 30696248801621601977419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 98 (v := 31876840422339013280843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 95 (v := 33057432043056424584267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 108 (v := 34238023663773835887691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 80 (v := 35418615284491247191115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 106 (v := 36599206905208658494539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 66 (v := 37779798525926069797963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 159 (v := 38370094336284775449675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 94 (v := 40140981767360892404811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 42 (v := 40731277577719598056523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 90 (v := 42502165008795715011659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 106 (v := 43092460819154420663371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 164 (v := 44863348250230537618507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 12 (v := 45453644060589243270219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 166 (v := 47224531491665360225355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 184 (v := 49585714733100182832203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 151 (v := 51946897974535005439051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 171 (v := 54308081215969828045899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 171 (v := 66113997423143941080139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 128 (v := 68475180664578763686987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 1 (v := 70836363906013586293835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 98 (v := 73197547147448408900683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 121 (v := 75558730388883231507531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 154 (v := 80281096871752876721227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 151 (v := 85003463354622521934923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 157 (v := 89725829837492167148619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 129 (v := 103892929286101102789707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 68 (v := 108615295768970748003403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 31 (v := 113337662251840393217099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 133 (v := 118060028734710038430795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 162 (v := 122782395217579683644491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 104 (v := 127504761700449328858187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 75 (v := 141671861149058264499275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 158 (v := 146394227631927909712971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 108 (v := 151116594114797554926667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 25 (v := 153477777356232377533515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 28 (v := 155838960597667200140363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 70 (v := 158200143839102022747211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 140 (v := 160561327080536845354059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 98 (v := 162922510321971667960907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 102 (v := 165283693563406490567755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 108 (v := 167644876804841313174603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 82 (v := 179450793012015426208843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 145 (v := 181811976253450248815691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 146 (v := 184173159494885071422539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 125 (v := 186534342736319894029387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 69 (v := 188895525977754716636235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 17 (v := 191256709219189539243083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 153 (v := 193617892460624361849931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 92 (v := 195979075702059184456779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 70 (v := 198340258943494007063627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 8 (v := 200701442184928829670475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 147 (v := 203062625426363652277323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 66 (v := 205423808667798474884171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 38 (v := 217229724874972587918411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 14 (v := 219590908116407410525259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 71 (v := 221952091357842233132107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 131 (v := 224313274599277055738955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 36 (v := 226674457840711878345803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 81 (v := 231396824323581523559499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 154 (v := 236119190806451168773195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 0 (v := 240841557289320813986891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 94 (v := 255008656737929749627979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 133 (v := 259731023220799394841675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 52 (v := 264453389703669040055371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 67 (v := 269175756186538685269067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 60 (v := 273898122669408330482763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 16 (v := 278620489152277975696459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 172 (v := 292787588600886911337547) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 866662968908088395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 866662968908088395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 866662968908088395 keys moves eq walked)
end FjordLeaf3x3
namespace FjordLeaf3x4
def keys : List Nat := [1154893345059800139, 2362338134779882406987, 4723521376214705013835, 9445887859084350227531, 14168254341953995441227, 28335353790562931082315, 33057720273432576296011, 37780086756302221509707, 42502453239171866723403, 47224819722041511937099, 51947186204911157150795, 66114285653520092791883, 70836652136389738005579, 75559018619259383219275, 80281385102129028432971, 85003751584998673646667, 89726118067868318860363, 103893217516477254501451, 108615583999346899715147, 113337950482216544928843, 118060316965086190142539, 122782683447955835356235, 127505049930825480569931, 141672149379434416211019, 146394515862304061424715, 151116882345173706638411, 155839248828043351852107, 160561615310912997065803, 165283981793782642279499, 179451081242391577920587, 184173447725261223134283, 188895814208130868347979, 193618180691000513561675, 198340547173870158775371, 203062913656739803989067, 217230013105348739630155, 221952379588218384843851, 226674746071088030057547, 231397112553957675271243, 236119479036827320484939, 240841845519696965698635, 255008944968305901339723, 259731311451175546553419, 264453677934045191767115, 269176044416914836980811, 273898410899784482194507, 278620777382654127408203, 292787876831263063049291, 297510243314132708262987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 5 (v := 1154893345059800139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 2 (v := 2362338134779882406987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 76 (v := 4723521376214705013835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 0 (v := 9445887859084350227531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 69 (v := 14168254341953995441227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 70 (v := 28335353790562931082315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 110 (v := 33057720273432576296011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 84 (v := 37780086756302221509707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 105 (v := 42502453239171866723403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 182 (v := 47224819722041511937099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 159 (v := 51947186204911157150795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 179 (v := 66114285653520092791883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 6 (v := 70836652136389738005579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 142 (v := 75559018619259383219275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 172 (v := 80281385102129028432971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 167 (v := 85003751584998673646667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 166 (v := 89726118067868318860363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 141 (v := 103893217516477254501451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 76 (v := 108615583999346899715147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 42 (v := 113337950482216544928843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 142 (v := 118060316965086190142539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 170 (v := 122782683447955835356235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 107 (v := 127505049930825480569931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 79 (v := 141672149379434416211019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 161 (v := 146394515862304061424715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 132 (v := 151116882345173706638411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 50 (v := 155839248828043351852107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 160 (v := 160561615310912997065803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 118 (v := 165283981793782642279499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 100 (v := 179451081242391577920587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 159 (v := 184173447725261223134283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 87 (v := 188895814208130868347979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 168 (v := 193618180691000513561675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 86 (v := 198340547173870158775371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 154 (v := 203062913656739803989067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 46 (v := 217230013105348739630155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 76 (v := 221952379588218384843851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 56 (v := 226674746071088030057547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 97 (v := 231397112553957675271243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 170 (v := 236119479036827320484939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 9 (v := 240841845519696965698635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 106 (v := 255008944968305901339723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 138 (v := 259731311451175546553419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 63 (v := 264453677934045191767115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 76 (v := 269176044416914836980811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 68 (v := 273898410899784482194507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 19 (v := 278620777382654127408203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 176 (v := 292787876831263063049291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 47 (v := 297510243314132708262987) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(11, 12)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)])]
theorem walked : RowMask.check 1154893345059800139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1154893345059800139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1154893345059800139 keys moves eq walked)
end FjordLeaf3x4
