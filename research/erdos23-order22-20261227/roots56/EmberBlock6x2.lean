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
import Batch147
import Batch148
import Batch151
import Batch153
import Batch154
import Batch155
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
import Batch297
import Batch298
import Batch299
import Batch300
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
namespace EmberLeaf6x0
def keys : List Nat := [23925519632761931, 151115751377348279600203]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 52 (v := 23925519632761931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 181 (v := 151115751377348279600203) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23925519632761931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23925519632761931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23925519632761931 keys moves eq walked)
end EmberLeaf6x0
namespace EmberLeaf6x1
def keys : List Nat := [312155895784473675, 590607966254490125387, 1180903776613195777099, 2361495397330607080523, 3542087018048018383947, 4722678638765429687371, 5903270259482840990795, 7083861880200252294219, 8264453500917663597643, 9445045121635074901067, 11806228363069897507915, 14167411604504720114763, 16528594845939542721611, 18889778087374365328459, 20070369708091776631883, 23612144570244010542155, 24792736190961421845579, 28334511053113655755851, 37779244018852946183243, 38959835639570357486667, 40140427260287768790091, 41321018881005180093515, 42501610501722591396939, 43682202122440002700363, 44862793743157414003787, 46043385363874825307211, 47223976984592236610635, 49585160226027059217483, 56668709950331527038027, 57849301571048938341451, 61391076433201172251723, 62571668053918583555147, 66113442916070817465419, 75558175881810107892811, 76738767502527519196235, 80280542364679753106507, 81461133985397164409931, 94447641813288688747595, 95628233434006100051019, 99170008296158333961291, 100350599916875745264715, 151116039607724431311947, 152296631228441842615371, 153477222849159253918795, 154657814469876665222219, 155838406090594076525643, 157018997711311487829067, 158199589332028899132491, 159380180952746310435915, 160560772573463721739339, 162921955814898544346187, 165283139056333366953035, 167644322297768189559883, 170005505539203012166731, 171186097159920423470155, 174727872022072657380427, 175908463642790068683851, 179450238504942302594123, 188894971470681593021515, 190075563091399004324939, 191256154712116415628363, 192436746332833826931787, 193617337953551238235211, 194797929574268649538635, 195978521194986060842059, 197159112815703472145483, 198339704436420883448907, 200700887677855706055755, 207784437402160173876299, 208965029022877585179723, 212506803885029819089995, 213687395505747230393419, 217229170367899464303691, 226673903333638754731083, 227854494954356166034507, 231396269816508399944779, 232576861437225811248203, 245563369265117335585867, 246743960885834746889291, 250285735747986980799563, 251466327368704392102987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 102 (v := 312155895784473675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 169 (v := 590607966254490125387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 66 (v := 1180903776613195777099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 100 (v := 2361495397330607080523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 19 (v := 3542087018048018383947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 183 (v := 4722678638765429687371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 167 (v := 5903270259482840990795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 4 (v := 7083861880200252294219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 180 (v := 8264453500917663597643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 114 (v := 9445045121635074901067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 9 (v := 11806228363069897507915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 14 (v := 14167411604504720114763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 159 (v := 16528594845939542721611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 130 (v := 18889778087374365328459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 170 (v := 20070369708091776631883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 77 (v := 23612144570244010542155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 93 (v := 24792736190961421845579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 2 (v := 28334511053113655755851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 9 (v := 37779244018852946183243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 148 (v := 38959835639570357486667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 61 (v := 40140427260287768790091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 96 (v := 41321018881005180093515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 41 (v := 42501610501722591396939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 165 (v := 43682202122440002700363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 136 (v := 44862793743157414003787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 40 (v := 46043385363874825307211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 127 (v := 47223976984592236610635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 158 (v := 49585160226027059217483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 178 (v := 56668709950331527038027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 11 (v := 57849301571048938341451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 17 (v := 61391076433201172251723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 135 (v := 62571668053918583555147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 149 (v := 66113442916070817465419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 60 (v := 75558175881810107892811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 130 (v := 76738767502527519196235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 97 (v := 80280542364679753106507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 63 (v := 81461133985397164409931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 39 (v := 94447641813288688747595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 150 (v := 95628233434006100051019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 39 (v := 99170008296158333961291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 104 (v := 100350599916875745264715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 40 (v := 151116039607724431311947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 33 (v := 152296631228441842615371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 150 (v := 153477222849159253918795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 182 (v := 154657814469876665222219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 159 (v := 155838406090594076525643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 11 (v := 157018997711311487829067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 20 (v := 158199589332028899132491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 159 (v := 159380180952746310435915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 85 (v := 160560772573463721739339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 55 (v := 162921955814898544346187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 67 (v := 165283139056333366953035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 82 (v := 167644322297768189559883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 62 (v := 170005505539203012166731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 151 (v := 171186097159920423470155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 3 (v := 174727872022072657380427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 1 (v := 175908463642790068683851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 35 (v := 179450238504942302594123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 12 (v := 188894971470681593021515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 96 (v := 190075563091399004324939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 176 (v := 191256154712116415628363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 58 (v := 192436746332833826931787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 105 (v := 193617337953551238235211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 12 (v := 194797929574268649538635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 64 (v := 195978521194986060842059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 186 (v := 197159112815703472145483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 31 (v := 198339704436420883448907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 174 (v := 200700887677855706055755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 92 (v := 207784437402160173876299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 177 (v := 208965029022877585179723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 71 (v := 212506803885029819089995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 163 (v := 213687395505747230393419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 18 (v := 217229170367899464303691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 167 (v := 226673903333638754731083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 121 (v := 227854494954356166034507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 27 (v := 231396269816508399944779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 148 (v := 232576861437225811248203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 135 (v := 245563369265117335585867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 181 (v := 246743960885834746889291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 69 (v := 250285735747986980799563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 29 (v := 251466327368704392102987) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (168, [(11, 12)]), (264, [(11, 12)]), (280, [(11, 12)]), (392, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (520, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (776, [(11, 12)]), (792, [(11, 12)]), (904, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (2784, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (3008, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 312155895784473675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 312155895784473675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 312155895784473675 keys moves eq walked)
end EmberLeaf6x1
namespace EmberLeaf6x2
def keys : List Nat := [600386271936185419, 1181192006989347488843, 2361783627706758792267, 4722966869141581399115, 7084150110576404005963, 9445333352011226612811, 11806516593446049219659, 14167699834880871826507, 16528883076315694433355, 18890066317750517040203, 23612432800620162253899, 28334799283489807467595, 37779532249229097894987, 40140715490663920501835, 42501898732098743108683, 44863081973533565715531, 47224265214968388322379, 49585448456403210929227, 56668998180707678749771, 61391364663577323963467, 66113731146446969177163, 75558464112186259604555, 80280830595055904818251, 94447930043664840459339, 99170296526534485673035, 151116327838100583023691, 153477511079535405630539, 155838694320970228237387, 158199877562405050844235, 160561060803839873451083, 162922244045274696057931, 170005793769579163878475, 174728160252448809092171, 179450526735318454305867, 188895259701057744733259, 191256442942492567340107, 193617626183927389946955, 195978809425362212553803, 198339992666797035160651, 200701175908231857767499, 207784725632536325588043, 212507092115405970801739, 217229458598275616015435, 226674191564014906442827, 231396558046884551656523, 245563657495493487297611, 250286023978363132511307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 154 (v := 600386271936185419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 114 (v := 1181192006989347488843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 151 (v := 2361783627706758792267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 38 (v := 4722966869141581399115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 41 (v := 7084150110576404005963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 156 (v := 9445333352011226612811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 40 (v := 11806516593446049219659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 42 (v := 14167699834880871826507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 178 (v := 16528883076315694433355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 168 (v := 18890066317750517040203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 108 (v := 23612432800620162253899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 37 (v := 28334799283489807467595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 52 (v := 37779532249229097894987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 83 (v := 40140715490663920501835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 79 (v := 42501898732098743108683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 155 (v := 44863081973533565715531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 155 (v := 47224265214968388322379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 174 (v := 49585448456403210929227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 0 (v := 56668998180707678749771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 27 (v := 61391364663577323963467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 162 (v := 66113731146446969177163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 105 (v := 75558464112186259604555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 139 (v := 80280830595055904818251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 62 (v := 94447930043664840459339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 56 (v := 99170296526534485673035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 91 (v := 151116327838100583023691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 8 (v := 153477511079535405630539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 13 (v := 155838694320970228237387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 56 (v := 158199877562405050844235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 126 (v := 160561060803839873451083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 85 (v := 162922244045274696057931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 99 (v := 170005793769579163878475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 33 (v := 174728160252448809092171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 69 (v := 179450526735318454305867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 55 (v := 188895259701057744733259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 6 (v := 191256442942492567340107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 142 (v := 193617626183927389946955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 83 (v := 195978809425362212553803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 59 (v := 198339992666797035160651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 190 (v := 200701175908231857767499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 105 (v := 207784725632536325588043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 80 (v := 212507092115405970801739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 30 (v := 217229458598275616015435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 20 (v := 226674191564014906442827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 68 (v := 231396558046884551656523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 158 (v := 245563657495493487297611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 83 (v := 250286023978363132511307) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (272, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (528, [(11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (784, [(11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1040, [(11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (2784, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (3008, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 600386271936185419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 600386271936185419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 600386271936185419 keys moves eq walked)
end EmberLeaf6x2
