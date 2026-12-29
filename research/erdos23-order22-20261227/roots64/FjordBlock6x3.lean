import Batch000
import Batch011
import Batch013
import Batch018
import Batch025
import Batch028
import Batch029
import Batch036
import Batch039
import Batch040
import Batch044
import Batch046
import Batch054
import Batch056
import Batch057
import Batch061
import Batch062
import Batch063
import Batch066
import Batch067
import Batch069
import Batch093
import Batch094
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch121
import Batch126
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
import Batch177
import Batch186
import Batch192
import Batch205
import Batch209
import Batch210
import Batch211
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch229
import Batch240
import Batch241
import Batch244
import Batch245
import Batch249
import Batch251
import Batch252
import Batch253
import Batch258
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch289
import Batch292
import Batch293
import Batch295
import Batch296
import Batch297
import Batch300
import Batch301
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
namespace FjordLeaf6x2
def keys : List Nat := [289991110372131915, 590585801469077783627, 1180881611827783435339, 2361473232545194738763, 3542064853262606042187, 4722656473980017345611, 5903248094697428649035, 7083839715414839952459, 8264431336132251255883, 9445022956849662559307, 10625614577567073862731, 11806206198284485166155, 12986797819001896469579, 14167389439719307773003, 15347981060436719076427, 16528572681154130379851, 17709164301871541683275, 28334488888328243414091, 29515080509045654717515, 30695672129763066020939, 31876263750480477324363, 33056855371197888627787, 34237446991915299931211, 35418038612632711234635, 36598630233350122538059, 37779221854067533841483, 40140405095502356448331, 42501588336937179055179, 44862771578372001662027, 47223954819806824268875, 49585138061241646875723, 51946321302676469482571, 54307504544111292089419, 66113420751285405123659, 68474603992720227730507, 70835787234155050337355, 73196970475589872944203, 75558153717024695551051, 80280520199894340764747, 85002886682763985978443, 89725253165633631192139, 103892352614242566833227, 108614719097112212046923, 113337085579981857260619, 118059452062851502474315, 122781818545721147688011, 127504185028590792901707, 141671284477199728542795, 146393650960069373756491, 151116017442939018970187, 152296609063656430273611, 153477200684373841577035, 154657792305091252880459, 155838383925808664183883, 157018975546526075487307, 158199567167243486790731, 159380158787960898094155, 160560750408678309397579, 161741342029395720701003, 162921933650113132004427, 164102525270830543307851, 165283116891547954611275, 166463708512265365914699, 167644300132982777218123, 168824891753700188521547, 179450216340156890252363, 180630807960874301555787, 181811399581591712859211, 182991991202309124162635, 184172582823026535466059, 185353174443743946769483, 186533766064461358072907, 187714357685178769376331, 188894949305896180679755, 191256132547331003286603, 193617315788765825893451, 195978499030200648500299, 198339682271635471107147, 200700865513070293713995, 203062048754505116320843, 205423231995939938927691, 217229148203114051961931, 219590331444548874568779, 221951514685983697175627, 224312697927418519782475, 226673881168853342389323, 231396247651722987603019, 236118614134592632816715, 240840980617462278030411, 255008080066071213671499, 259730446548940858885195, 264452813031810504098891, 269175179514680149312587, 273897545997549794526283, 278619912480419439739979, 292787011929028375381067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 76 (v := 289991110372131915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 156 (v := 590585801469077783627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 40 (v := 1180881611827783435339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 79 (v := 2361473232545194738763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 191 (v := 3542064853262606042187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 159 (v := 4722656473980017345611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 149 (v := 5903248094697428649035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 176 (v := 7083839715414839952459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 162 (v := 8264431336132251255883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 90 (v := 9445022956849662559307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 103 (v := 10625614577567073862731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 183 (v := 11806206198284485166155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 119 (v := 12986797819001896469579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 188 (v := 14167389439719307773003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 109 (v := 15347981060436719076427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 145 (v := 16528572681154130379851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 171 (v := 17709164301871541683275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 173 (v := 28334488888328243414091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 178 (v := 29515080509045654717515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 88 (v := 30695672129763066020939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 82 (v := 31876263750480477324363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 58 (v := 33056855371197888627787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 97 (v := 34237446991915299931211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 54 (v := 35418038612632711234635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 95 (v := 36598630233350122538059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 176 (v := 37779221854067533841483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 47 (v := 40140405095502356448331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 20 (v := 42501588336937179055179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 122 (v := 44862771578372001662027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 108 (v := 47223954819806824268875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 147 (v := 49585138061241646875723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 122 (v := 51946321302676469482571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 150 (v := 54307504544111292089419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 142 (v := 66113420751285405123659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 110 (v := 68474603992720227730507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 172 (v := 70835787234155050337355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 84 (v := 73196970475589872944203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 40 (v := 75558153717024695551051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 80 (v := 80280520199894340764747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 115 (v := 85002886682763985978443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 132 (v := 89725253165633631192139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 101 (v := 103892352614242566833227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 48 (v := 108614719097112212046923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 172 (v := 113337085579981857260619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 89 (v := 118059452062851502474315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 139 (v := 122781818545721147688011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 92 (v := 127504185028590792901707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 59 (v := 141671284477199728542795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 143 (v := 146393650960069373756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 14 (v := 151116017442939018970187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 7 (v := 152296609063656430273611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 129 (v := 153477200684373841577035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 162 (v := 154657792305091252880459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 135 (v := 155838383925808664183883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 185 (v := 157018975546526075487307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 0 (v := 158199567167243486790731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 141 (v := 159380158787960898094155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 61 (v := 160560750408678309397579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 91 (v := 161741342029395720701003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 37 (v := 162921933650113132004427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 173 (v := 164102525270830543307851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 49 (v := 165283116891547954611275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 191 (v := 166463708512265365914699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 68 (v := 167644300132982777218123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 1 (v := 168824891753700188521547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 14 (v := 179450216340156890252363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 23 (v := 180630807960874301555787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 102 (v := 181811399581591712859211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 63 (v := 182991991202309124162635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 114 (v := 184172582823026535466059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 82 (v := 185353174443743946769483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 106 (v := 186533766064461358072907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 155 (v := 187714357685178769376331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 179 (v := 188894949305896180679755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 162 (v := 191256132547331003286603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 84 (v := 193617315788765825893451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 50 (v := 195978499030200648500299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 12 (v := 198339682271635471107147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 163 (v := 200700865513070293713995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 118 (v := 203062048754505116320843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 49 (v := 205423231995939938927691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 11 (v := 217229148203114051961931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 190 (v := 219590331444548874568779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 54 (v := 221951514685983697175627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 120 (v := 224312697927418519782475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 147 (v := 226673881168853342389323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 10 (v := 231396247651722987603019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 118 (v := 236118614134592632816715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 170 (v := 240840980617462278030411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 66 (v := 255008080066071213671499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 115 (v := 259730446548940858885195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 2 (v := 264452813031810504098891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 34 (v := 269175179514680149312587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 37 (v := 273897545997549794526283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 5 (v := 278619912480419439739979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 156 (v := 292787011929028375381067) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (520, [(11, 12)]), (552, [(11, 12)]), (584, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1032, [(11, 12)]), (1096, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1544, [(11, 12)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 289991110372131915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 289991110372131915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 289991110372131915 keys moves eq walked)
end FjordLeaf6x2
namespace FjordLeaf6x3
def keys : List Nat := [578221486523843659, 1181169842203935147083, 2361761462921346450507, 4722944704356169057355, 7084127945790991664203, 9445311187225814271051, 11806494428660636877899, 14167677670095459484747, 16528860911530282091595, 28334777118704395125835, 30695960360139217732683, 33057143601574040339531, 35418326843008862946379, 37779510084443685553227, 40140693325878508160075, 42501876567313330766923, 44863059808748153373771, 47224243050182975980619, 49585426291617798587467, 51946609533052621194315, 54307792774487443801163, 66113708981661556835403, 68474892223096379442251, 70836075464531202049099, 73197258705966024655947, 75558441947400847262795, 80280808430270492476491, 85003174913140137690187, 89725541396009782903883, 103892640844618718544971, 108615007327488363758667, 113337373810358008972363, 118059740293227654186059, 122782106776097299399755, 127504473258966944613451, 141671572707575880254539, 146393939190445525468235, 151116305673315170681931, 153477488914749993288779, 155838672156184815895627, 158199855397619638502475, 160561038639054461109323, 162922221880489283716171, 165283405121924106323019, 167644588363358928929867, 179450504570533041964107, 181811687811967864570955, 184172871053402687177803, 186534054294837509784651, 188895237536272332391499, 191256420777707154998347, 193617604019141977605195, 195978787260576800212043, 198339970502011622818891, 200701153743446445425739, 203062336984881268032587, 205423520226316090639435, 217229436433490203673675, 219590619674925026280523, 221951802916359848887371, 224312986157794671494219, 226674169399229494101067, 231396535882099139314763, 236118902364968784528459, 240841268847838429742155, 255008368296447365383243, 259730734779317010596939, 264453101262186655810635, 269175467745056301024331, 273897834227925946238027, 278620200710795591451723, 292787300159404527092811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 122 (v := 578221486523843659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 85 (v := 1181169842203935147083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 119 (v := 2361761462921346450507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 9 (v := 4722944704356169057355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 19 (v := 7084127945790991664203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 132 (v := 9445311187225814271051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 23 (v := 11806494428660636877899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 24 (v := 14167677670095459484747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 166 (v := 16528860911530282091595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 18 (v := 28334777118704395125835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 111 (v := 30695960360139217732683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 77 (v := 33057143601574040339531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 67 (v := 35418326843008862946379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 25 (v := 37779510084443685553227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 71 (v := 40140693325878508160075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 54 (v := 42501876567313330766923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 143 (v := 44863059808748153373771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 138 (v := 47224243050182975980619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 165 (v := 49585426291617798587467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 138 (v := 51946609533052621194315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 160 (v := 54307792774487443801163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 156 (v := 66113708981661556835403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 117 (v := 68474892223096379442251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 182 (v := 70836075464531202049099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 89 (v := 73197258705966024655947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 78 (v := 75558441947400847262795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 114 (v := 80280808430270492476491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 135 (v := 85003174913140137690187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 144 (v := 89725541396009782903883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 117 (v := 103892640844618718544971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 58 (v := 108615007327488363758667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 5 (v := 113337373810358008972363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 110 (v := 118059740293227654186059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 152 (v := 122782106776097299399755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 98 (v := 127504473258966944613451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 66 (v := 141671572707575880254539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 150 (v := 146393939190445525468235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 59 (v := 151116305673315170681931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 168 (v := 153477488914749993288779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 176 (v := 155838672156184815895627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 34 (v := 158199855397619638502475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 102 (v := 160561038639054461109323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 68 (v := 162922221880489283716171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 76 (v := 165283405121924106323019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 88 (v := 167644588363358928929867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 50 (v := 179450504570533041964107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 124 (v := 181811687811967864570955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 130 (v := 184172871053402687177803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 114 (v := 186534054294837509784651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 28 (v := 188895237536272332391499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 186 (v := 191256420777707154998347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 117 (v := 193617604019141977605195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 71 (v := 195978787260576800212043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 42 (v := 198339970502011622818891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 181 (v := 200701153743446445425739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 134 (v := 203062336984881268032587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 56 (v := 205423520226316090639435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 24 (v := 217229436433490203673675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 4 (v := 219590619674925026280523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 62 (v := 221951802916359848887371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 124 (v := 224312986157794671494219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 185 (v := 226674169399229494101067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 43 (v := 231396535882099139314763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 138 (v := 236118902364968784528459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 181 (v := 240841268847838429742155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 82 (v := 255008368296447365383243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 123 (v := 259730734779317010596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 26 (v := 264453101262186655810635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 46 (v := 269175467745056301024331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 50 (v := 273897834227925946238027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 10 (v := 278620200710795591451723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 163 (v := 292787300159404527092811) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(11, 12)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(11, 12)]), (352, [(7, 8)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 578221486523843659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 578221486523843659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 578221486523843659 keys moves eq walked)
end FjordLeaf6x3
