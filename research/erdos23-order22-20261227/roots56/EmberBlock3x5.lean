import Batch001
import Batch013
import Batch014
import Batch019
import Batch026
import Batch029
import Batch037
import Batch040
import Batch045
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch071
import Batch081
import Batch086
import Batch087
import Batch091
import Batch092
import Batch094
import Batch101
import Batch105
import Batch108
import Batch110
import Batch121
import Batch126
import Batch132
import Batch133
import Batch135
import Batch136
import Batch142
import Batch144
import Batch146
import Batch147
import Batch148
import Batch151
import Batch153
import Batch155
import Batch156
import Batch158
import Batch160
import Batch162
import Batch163
import Batch171
import Batch177
import Batch178
import Batch183
import Batch211
import Batch217
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch253
import Batch254
import Batch258
import Batch261
import Batch263
import Batch264
import Batch265
import Batch272
import Batch275
import Batch279
import Batch280
import Batch281
import Batch289
import Batch290
import Batch293
import Batch296
import Batch297
import Batch299
import Batch300
import Batch302
import Batch308
import Batch310
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x3
def keys : List Nat := [1167841332484834379, 2362351082767307441227, 4723534324202130048075, 9445900807071775261771, 14168267289941420475467, 18890633772811065689163, 23613000255680710902859, 28335366738550356116555, 33057733221420001330251, 37780099704289646543947, 42502466187159291757643, 47224832670028936971339, 51947199152898582185035, 56669565635768227398731, 61391932118637872612427, 66114298601507517826123, 70836665084377163039819, 75559031567246808253515, 80281398050116453467211, 113337963430203969963083, 118060329913073615176779, 151116895293161131672651, 155839261776030776886347, 160561628258900422100043, 165283994741770067313739, 170006361224639712527435, 174728727707509357741131, 179451094190379002954827, 184173460673248648168523, 188895827156118293382219, 193618193638987938595915, 198340560121857583809611, 203062926604727229023307, 207785293087596874237003, 212507659570466519450699, 217230026053336164664395, 226674759019075455091787, 231397125501945100305483, 264453690882032616801355, 269176057364902262015051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 26 (v := 1167841332484834379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 22 (v := 2362351082767307441227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 94 (v := 4723534324202130048075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 11 (v := 9445900807071775261771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 80 (v := 14168267289941420475467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 20 (v := 18890633772811065689163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 141 (v := 23613000255680710902859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 79 (v := 28335366738550356116555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 113 (v := 33057733221420001330251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 98 (v := 37780099704289646543947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 117 (v := 42502466187159291757643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 189 (v := 47224832670028936971339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 165 (v := 51947199152898582185035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 14 (v := 56669565635768227398731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 35 (v := 61391932118637872612427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 180 (v := 66114298601507517826123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 7 (v := 70836665084377163039819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 157 (v := 75559031567246808253515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 182 (v := 80281398050116453467211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 55 (v := 113337963430203969963083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 151 (v := 118060329913073615176779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 153 (v := 151116895293161131672651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 68 (v := 155839261776030776886347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 171 (v := 160561628258900422100043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 129 (v := 165283994741770067313739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 142 (v := 170006361224639712527435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 65 (v := 174728727707509357741131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 109 (v := 179451094190379002954827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 162 (v := 184173460673248648168523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 101 (v := 188895827156118293382219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 180 (v := 193618193638987938595915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 93 (v := 198340560121857583809611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 160 (v := 203062926604727229023307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 118 (v := 207785293087596874237003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 87 (v := 212507659570466519450699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 47 (v := 217230026053336164664395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 71 (v := 226674759019075455091787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 107 (v := 231397125501945100305483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 76 (v := 264453690882032616801355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 85 (v := 269176057364902262015051) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)]), (3008, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 9), (5, 11), (11, 12)])]
theorem walked : RowMask.check 1167841332484834379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1167841332484834379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1167841332484834379 keys moves eq walked)
end EmberLeaf3x3
namespace EmberLeaf3x4
def keys : List Nat := [1456071708636546123, 1182047692426047849547, 2362639313143459152971, 3543230933860870456395, 4723822554578281759819, 5904414175295693063243, 7085005796013104366667, 8265597416730515670091, 9446189037447926973515, 10626780658165338276939, 11807372278882749580363, 12987963899600160883787, 14168555520317572187211, 15349147141034983490635, 16529738761752394794059, 17710330382469806097483, 18890922003187217400907, 21252105244622040007755, 23613288486056862614603, 25974471727491685221451, 28335654968926507828299, 30696838210361330435147, 33058021451796153041995, 35419204693230975648843, 37780387934665798255691, 40141571176100620862539, 42502754417535443469387, 44863937658970266076235, 47225120900405088683083, 49586304141839911289931, 51947487383274733896779, 54308670624709556503627, 56669853866144379110475, 59031037107579201717323, 61392220349014024324171, 63753403590448846931019, 66114586831883669537867, 68475770073318492144715, 70836953314753314751563, 75559319797622959965259, 76739911418340371268683, 80281686280492605178955, 81462277901210016482379, 113338251660580121674827, 118060618143449766888523, 151117183523537283384395, 152297775144254694687819, 155839550006406928598091, 157020141627124339901515, 160561916489276573811787, 161742508109993985115211, 165284282972146219025483, 166464874592863630328907, 170006649455015864239179, 174729015937885509452875, 179451382420755154666571, 184173748903624799880267, 188896115386494445093963, 193618481869364090307659, 198340848352233735521355, 203063214835103380735051, 207785581317973025948747, 212507947800842671162443, 217230314283712316376139, 226675047249451606803531, 227855638870169018106955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 63 (v := 1456071708636546123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 157 (v := 1182047692426047849547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 57 (v := 2362639313143459152971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 61 (v := 3543230933860870456395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 130 (v := 4723822554578281759819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 10 (v := 5904414175295693063243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 86 (v := 7085005796013104366667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 17 (v := 8265597416730515670091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 43 (v := 9446189037447926973515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 144 (v := 10626780658165338276939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 79 (v := 11807372278882749580363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 154 (v := 12987963899600160883787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 105 (v := 14168555520317572187211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 140 (v := 15349147141034983490635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 23 (v := 16529738761752394794059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 7 (v := 17710330382469806097483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 48 (v := 18890922003187217400907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 124 (v := 21252105244622040007755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 165 (v := 23613288486056862614603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 188 (v := 25974471727491685221451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 107 (v := 28335654968926507828299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 155 (v := 30696838210361330435147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 131 (v := 33058021451796153041995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 102 (v := 35419204693230975648843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 129 (v := 37780387934665798255691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 112 (v := 40141571176100620862539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 144 (v := 42502754417535443469387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 181 (v := 44863937658970266076235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 23 (v := 47225120900405088683083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 8 (v := 49586304141839911289931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 179 (v := 51947487383274733896779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 185 (v := 54308670624709556503627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 25 (v := 56669853866144379110475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 161 (v := 59031037107579201717323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 44 (v := 61392220349014024324171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 34 (v := 63753403590448846931019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 1 (v := 66114586831883669537867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 138 (v := 68475770073318492144715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 18 (v := 70836953314753314751563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 187 (v := 75559319797622959965259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 150 (v := 76739911418340371268683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 16 (v := 80281686280492605178955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 81 (v := 81462277901210016482379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 72 (v := 113338251660580121674827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 166 (v := 118060618143449766888523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 190 (v := 151117183523537283384395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 59 (v := 152297775144254694687819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 104 (v := 155839550006406928598091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 31 (v := 157020141627124339901515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 11 (v := 160561916489276573811787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 118 (v := 161742508109993985115211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 154 (v := 165284282972146219025483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 18 (v := 166464874592863630328907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 170 (v := 170006649455015864239179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 89 (v := 174729015937885509452875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 137 (v := 179451382420755154666571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 180 (v := 184173748903624799880267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 132 (v := 188896115386494445093963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 15 (v := 193618481869364090307659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 119 (v := 198340848352233735521355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 173 (v := 203063214835103380735051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 129 (v := 207785581317973025948747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 96 (v := 212507947800842671162443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 60 (v := 217230314283712316376139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 101 (v := 226675047249451606803531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 134 (v := 227855638870169018106955) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(992, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 9), (11, 12)]), (3008, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 9), (5, 11), (9, 12), (10, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 10), (9, 11), (10, 11), (11, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 10), (9, 11), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 10), (9, 11), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1456071708636546123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1456071708636546123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1456071708636546123 keys moves eq walked)
end EmberLeaf3x4
namespace EmberLeaf3x5
def keys : List Nat := [1744302084788257867, 1182335922802199561291, 2362927543519610864715, 3543519164237022168139, 4724110784954433471563, 5904702405671844774987, 7085294026389256078411, 9446477267824078685259, 10627068888541489988683, 11807660509258901292107, 14168843750693723898955, 15349435371411135202379, 16530026992128546505803, 18891210233563369112651, 21252393474998191719499, 23613576716433014326347, 25974759957867836933195, 28335943199302659540043, 30697126440737482146891, 33058309682172304753739, 35419492923607127360587, 37780676165041949967435, 40141859406476772574283, 42503042647911595181131, 44864225889346417787979, 47225409130781240394827, 49586592372216063001675, 51947775613650885608523, 54308958855085708215371, 56670142096520530822219, 59031325337955353429067, 61392508579390176035915, 63753691820824998642763, 66114875062259821249611, 68476058303694643856459, 70837241545129466463307, 75559608027999111677003, 76740199648716522980427, 80281974510868756890699, 81462566131586168194123, 113338539890956273386571, 118060906373825918600267, 151117471753913435096139, 155839838236783080309835, 160562204719652725523531, 165284571202522370737227, 170006937685392015950923, 174729304168261661164619, 179451670651131306378315, 184174037134000951592011, 188896403616870596805707, 193618770099740242019403, 198341136582609887233099, 203063503065479532446795, 207785869548349177660491, 212508236031218822874187, 217230602514088468087883, 226675335479827758515275, 231397701962697403728971, 264454267342784920224843, 269176633825654565438539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 113 (v := 1744302084788257867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 9 (v := 1182335922802199561291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 94 (v := 2362927543519610864715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 100 (v := 3543519164237022168139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 177 (v := 4724110784954433471563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 47 (v := 5904702405671844774987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 121 (v := 7085294026389256078411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 83 (v := 9446477267824078685259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 166 (v := 10627068888541489988683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 109 (v := 11807660509258901292107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 135 (v := 14168843750693723898955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 157 (v := 15349435371411135202379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 43 (v := 16530026992128546505803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 86 (v := 18891210233563369112651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 150 (v := 21252393474998191719499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 4 (v := 23613576716433014326347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 16 (v := 25974759957867836933195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 141 (v := 28335943199302659540043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 177 (v := 30697126440737482146891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 150 (v := 33058309682172304753739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 115 (v := 35419492923607127360587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 171 (v := 37780676165041949967435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 135 (v := 40141859406476772574283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 182 (v := 42503042647911595181131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 9 (v := 44864225889346417787979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 50 (v := 47225409130781240394827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 25 (v := 49586592372216063001675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 191 (v := 51947775613650885608523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 0 (v := 54308958855085708215371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 40 (v := 56670142096520530822219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 169 (v := 59031325337955353429067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 55 (v := 61392508579390176035915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 40 (v := 63753691820824998642763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 12 (v := 66114875062259821249611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 145 (v := 68476058303694643856459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 28 (v := 70837241545129466463307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 33 (v := 75559608027999111677003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 180 (v := 76740199648716522980427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 52 (v := 80281974510868756890699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 106 (v := 81462566131586168194123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 101 (v := 113338539890956273386571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 189 (v := 118060906373825918600267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 47 (v := 151117471753913435096139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 150 (v := 155839838236783080309835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 50 (v := 160562204719652725523531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 184 (v := 165284571202522370737227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 15 (v := 170006937685392015950923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 119 (v := 174729304168261661164619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 170 (v := 179451670651131306378315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 7 (v := 184174037134000951592011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 170 (v := 188896403616870596805707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 49 (v := 193618770099740242019403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 144 (v := 198341136582609887233099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 184 (v := 203063503065479532446795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 142 (v := 207785869548349177660491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 105 (v := 212508236031218822874187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 71 (v := 217230602514088468087883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 138 (v := 226675335479827758515275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 166 (v := 231397701962697403728971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 115 (v := 264454267342784920224843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 114 (v := 269176633825654565438539) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (992, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 9), (11, 12)]), (3008, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 9), (5, 11), (10, 12)])]
theorem walked : RowMask.check 1744302084788257867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1744302084788257867) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1744302084788257867 keys moves eq walked)
end EmberLeaf3x5
