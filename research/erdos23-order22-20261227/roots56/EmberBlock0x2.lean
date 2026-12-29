import Batch000
import Batch011
import Batch013
import Batch018
import Batch026
import Batch028
import Batch029
import Batch036
import Batch040
import Batch044
import Batch046
import Batch057
import Batch063
import Batch067
import Batch070
import Batch078
import Batch086
import Batch090
import Batch094
import Batch110
import Batch119
import Batch121
import Batch125
import Batch126
import Batch131
import Batch132
import Batch135
import Batch141
import Batch162
import Batch171
import Batch177
import Batch183
import Batch195
import Batch199
import Batch202
import Batch204
import Batch228
import Batch229
import Batch240
import Batch241
import Batch242
import Batch244
import Batch245
import Batch246
import Batch250
import Batch251
import Batch252
import Batch253
import Batch259
import Batch261
import Batch263
import Batch264
import Batch269
import Batch272
import Batch274
import Batch275
import Batch281
import Batch287
import Batch288
import Batch289
import Batch292
import Batch293
import Batch295
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch316
import Batch318
import Batch319
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x0
def keys : List Nat := [23943249257759819, 151115751395077904598091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 53 (v := 23943249257759819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 182 (v := 151115751395077904598091) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23943249257759819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23943249257759819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23943249257759819 keys moves eq walked)
end EmberLeaf0x0
namespace EmberLeaf0x1
def keys : List Nat := [312173625409471563, 590607983984115123275, 1180903794342820774987, 2361495415060232078411, 3542087035777643381835, 4722678656495054685259, 5903270277212465988683, 7083861897929877292107, 8264453518647288595531, 9445045139364699898955, 11806228380799522505803, 14167411622234345112651, 16528594863669167719499, 18889778105103990326347, 20070369725821401629771, 23612144587973635540043, 24792736208691046843467, 28334511070843280753739, 37779244036582571181131, 38959835657299982484555, 40140427278017393787979, 41321018898734805091403, 42501610519452216394827, 43682202140169627698251, 44862793760887039001675, 46043385381604450305099, 47223977002321861608523, 49585160243756684215371, 75558175899539732890699, 76738767520257144194123, 80280542382409378104395, 81461134003126789407819, 94447641831018313745483, 95628233451735725048907, 99170008313887958959179, 100350599934605370262603, 151116039625454056309835, 152296631246171467613259, 153477222866888878916683, 154657814487606290220107, 155838406108323701523531, 157018997729041112826955, 158199589349758524130379, 159380180970475935433803, 160560772591193346737227, 162921955832628169344075, 165283139074062991950923, 167644322315497814557771, 170005505556932637164619, 171186097177650048468043, 174727872039802282378315, 175908463660519693681739, 179450238522671927592011, 188894971488411218019403, 190075563109128629322827, 191256154729846040626251, 192436746350563451929675, 193617337971280863233099, 194797929591998274536523, 195978521212715685839947, 197159112833433097143371, 198339704454150508446795, 200700887695585331053643, 226673903351368379728971, 227854494972085791032395, 231396269834238024942667, 232576861454955436246091, 245563369282846960583755, 246743960903564371887179, 250285735765716605797451, 251466327386434017100875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 103 (v := 312173625409471563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 170 (v := 590607983984115123275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 67 (v := 1180903794342820774987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 101 (v := 2361495415060232078411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 20 (v := 3542087035777643381835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 184 (v := 4722678656495054685259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 168 (v := 5903270277212465988683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 5 (v := 7083861897929877292107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 181 (v := 8264453518647288595531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 115 (v := 9445045139364699898955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 10 (v := 11806228380799522505803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 15 (v := 14167411622234345112651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 160 (v := 16528594863669167719499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 131 (v := 18889778105103990326347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 171 (v := 20070369725821401629771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 78 (v := 23612144587973635540043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 94 (v := 24792736208691046843467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 3 (v := 28334511070843280753739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 10 (v := 37779244036582571181131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 149 (v := 38959835657299982484555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 62 (v := 40140427278017393787979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 97 (v := 41321018898734805091403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 42 (v := 42501610519452216394827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 166 (v := 43682202140169627698251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 137 (v := 44862793760887039001675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 41 (v := 46043385381604450305099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 128 (v := 47223977002321861608523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 159 (v := 49585160243756684215371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 61 (v := 75558175899539732890699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 131 (v := 76738767520257144194123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 98 (v := 80280542382409378104395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 64 (v := 81461134003126789407819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 40 (v := 94447641831018313745483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 151 (v := 95628233451735725048907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 40 (v := 99170008313887958959179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 105 (v := 100350599934605370262603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 41 (v := 151116039625454056309835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 34 (v := 152296631246171467613259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 151 (v := 153477222866888878916683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 183 (v := 154657814487606290220107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 160 (v := 155838406108323701523531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 12 (v := 157018997729041112826955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 21 (v := 158199589349758524130379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 160 (v := 159380180970475935433803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 86 (v := 160560772591193346737227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 56 (v := 162921955832628169344075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 68 (v := 165283139074062991950923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 83 (v := 167644322315497814557771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 63 (v := 170005505556932637164619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 152 (v := 171186097177650048468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 4 (v := 174727872039802282378315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 2 (v := 175908463660519693681739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 36 (v := 179450238522671927592011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 13 (v := 188894971488411218019403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 97 (v := 190075563109128629322827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 177 (v := 191256154729846040626251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 59 (v := 192436746350563451929675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 106 (v := 193617337971280863233099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 13 (v := 194797929591998274536523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 65 (v := 195978521212715685839947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 187 (v := 197159112833433097143371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 32 (v := 198339704454150508446795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 175 (v := 200700887695585331053643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 168 (v := 226673903351368379728971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 122 (v := 227854494972085791032395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 28 (v := 231396269834238024942667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 149 (v := 232576861454955436246091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 136 (v := 245563369282846960583755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 182 (v := 246743960903564371887179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 70 (v := 250285735765716605797451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 30 (v := 251466327386434017100875) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (168, [(11, 12)]), (264, [(11, 12)]), (280, [(11, 12)]), (392, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (520, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 312173625409471563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 312173625409471563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 312173625409471563 keys moves eq walked)
end EmberLeaf0x1
namespace EmberLeaf0x2
def keys : List Nat := [600404001561183307, 1181192024718972486731, 2361783645436383790155, 4722966886871206397003, 7084150128306029003851, 9445333369740851610699, 11806516611175674217547, 14167699852610496824395, 16528883094045319431243, 18890066335480142038091, 23612432818349787251787, 28334799301219432465483, 37779532266958722892875, 40140715508393545499723, 42501898749828368106571, 44863081991263190713419, 47224265232698013320267, 49585448474132835927115, 75558464129915884602443, 80280830612785529816139, 94447930061394465457227, 99170296544264110670923, 151116327855830208021579, 153477511097265030628427, 155838694338699853235275, 158199877580134675842123, 160561060821569498448971, 162922244063004321055819, 170005793787308788876363, 174728160270178434090059, 179450526753048079303755, 188895259718787369731147, 191256442960222192337995, 193617626201657014944843, 195978809443091837551691, 198339992684526660158539, 200701175925961482765387, 226674191581744531440715, 231396558064614176654411, 245563657513223112295499, 250286023996092757509195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 155 (v := 600404001561183307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 115 (v := 1181192024718972486731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 152 (v := 2361783645436383790155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 39 (v := 4722966886871206397003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 42 (v := 7084150128306029003851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 157 (v := 9445333369740851610699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 41 (v := 11806516611175674217547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 43 (v := 14167699852610496824395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 179 (v := 16528883094045319431243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 169 (v := 18890066335480142038091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 109 (v := 23612432818349787251787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 38 (v := 28334799301219432465483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 53 (v := 37779532266958722892875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 84 (v := 40140715508393545499723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 80 (v := 42501898749828368106571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 156 (v := 44863081991263190713419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 156 (v := 47224265232698013320267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 175 (v := 49585448474132835927115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 106 (v := 75558464129915884602443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 140 (v := 80280830612785529816139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 63 (v := 94447930061394465457227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 57 (v := 99170296544264110670923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 92 (v := 151116327855830208021579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 9 (v := 153477511097265030628427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 14 (v := 155838694338699853235275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 57 (v := 158199877580134675842123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 127 (v := 160561060821569498448971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 86 (v := 162922244063004321055819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 100 (v := 170005793787308788876363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 34 (v := 174728160270178434090059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 70 (v := 179450526753048079303755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 56 (v := 188895259718787369731147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 7 (v := 191256442960222192337995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 143 (v := 193617626201657014944843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 84 (v := 195978809443091837551691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 60 (v := 198339992684526660158539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 191 (v := 200701175925961482765387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 21 (v := 226674191581744531440715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 69 (v := 231396558064614176654411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 159 (v := 245563657513223112295499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 84 (v := 250286023996092757509195) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (272, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (528, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2784, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 600404001561183307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 600404001561183307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 600404001561183307 keys moves eq walked)
end EmberLeaf0x2
