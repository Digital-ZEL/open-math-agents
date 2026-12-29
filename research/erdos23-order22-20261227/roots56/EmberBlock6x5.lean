import Batch001
import Batch012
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
import Batch063
import Batch068
import Batch071
import Batch078
import Batch079
import Batch086
import Batch087
import Batch090
import Batch094
import Batch099
import Batch110
import Batch118
import Batch119
import Batch121
import Batch125
import Batch126
import Batch127
import Batch131
import Batch132
import Batch133
import Batch135
import Batch136
import Batch141
import Batch142
import Batch148
import Batch150
import Batch151
import Batch153
import Batch154
import Batch155
import Batch156
import Batch158
import Batch162
import Batch163
import Batch171
import Batch177
import Batch178
import Batch183
import Batch195
import Batch199
import Batch202
import Batch204
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch253
import Batch254
import Batch261
import Batch264
import Batch265
import Batch269
import Batch272
import Batch274
import Batch275
import Batch281
import Batch287
import Batch289
import Batch290
import Batch292
import Batch293
import Batch297
import Batch298
import Batch299
import Batch300
import Batch302
import Batch308
import Batch310
import Batch312
import Batch316
import Batch317
import Batch318
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x3
def keys : List Nat := [1176847024239608907, 2362360088459062215755, 4723543329893884822603, 9445909812763530036299, 14168276295633175249995, 18890642778502820463691, 23613009261372465677387, 28335375744242110891083, 37780108709981401318475, 42502475192851046532171, 47224841675720691745867, 56669574641459982173259, 61391941124329627386955, 66114307607199272600651, 75559040572938563028043, 80281407055808208241739, 94448506504417143882827, 99170872987286789096523, 151116904298852886447179, 155839270781722531660875, 160561637264592176874571, 165284003747461822088267, 170006370230331467301963, 174728736713201112515659, 179451103196070757729355, 188895836161810048156747, 193618202644679693370443, 198340569127549338584139, 207785302093288629011531, 212507668576158274225227, 217230035059027919438923, 226674768024767209866315, 231397134507636855080011, 245564233956245790721099, 250286600439115435934795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 36 (v := 1176847024239608907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 32 (v := 2362360088459062215755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 104 (v := 4723543329893884822603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 21 (v := 9445909812763530036299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 85 (v := 14168276295633175249995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 28 (v := 18890642778502820463691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 149 (v := 23613009261372465677387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 87 (v := 28335375744242110891083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 108 (v := 37780108709981401318475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 125 (v := 42502475192851046532171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 6 (v := 47224841675720691745867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 17 (v := 56669574641459982173259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 38 (v := 61391941124329627386955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 184 (v := 66114307607199272600651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 167 (v := 75559040572938563028043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 190 (v := 80281407055808208241739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 92 (v := 94448506504417143882827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 79 (v := 99170872987286789096523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 163 (v := 151116904298852886447179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 78 (v := 155839270781722531660875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 181 (v := 160561637264592176874571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 134 (v := 165284003747461822088267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 150 (v := 170006370230331467301963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 73 (v := 174728736713201112515659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 117 (v := 179451103196070757729355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 111 (v := 188895836161810048156747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 188 (v := 193618202644679693370443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 102 (v := 198340569127549338584139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 121 (v := 207785302093288629011531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 90 (v := 212507668576158274225227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 51 (v := 217230035059027919438923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 81 (v := 226674768024767209866315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 115 (v := 231397134507636855080011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 185 (v := 245564233956245790721099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 104 (v := 250286600439115435934795) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (3008, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1176847024239608907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1176847024239608907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1176847024239608907 keys moves eq walked)
end EmberLeaf6x3
namespace EmberLeaf6x4
def keys : List Nat := [1465077400391320651, 591760887759096972363, 1182056698117802624075, 2362648318835213927499, 3543239939552625230923, 4723831560270036534347, 5904423180987447837771, 7085014801704859141195, 8265606422422270444619, 9446198043139681748043, 10036493853498387399755, 11807381284574504354891, 14168564526009326961739, 16529747767444149568587, 18890931008878972175435, 19481226819237677827147, 20071522629596383478859, 23613297491748617389131, 24793889112466028692555, 28335663974618262602827, 28925959784976968254539, 37780396940357553030219, 38370692750716258681931, 38960988561074964333643, 40141580181792375637067, 41322171802509786940491, 42502763423227198243915, 43683355043944609547339, 44863946664662020850763, 46044538285379432154187, 47225129906096843457611, 47815425716455549109323, 49586313147531666064459, 56669862871836133885003, 57260158682194839536715, 57850454492553545188427, 61392229354705779098699, 62572820975423190402123, 66114595837575424312395, 66704891647934129964107, 75559328803314714739787, 76739920424032126043211, 80281695286184359953483, 81462286906901771256907, 94448794734793295594571, 95629386355510706897995, 99171161217662940808267, 100351752838380352111691, 151117192529229038158923, 152297784149946449462347, 155839559012098683372619, 157020150632816094676043, 160561925494968328586315, 165284291977837973800011, 170006658460707619013707, 171187250081425030317131, 174729024943577264227403, 175909616564294675530827, 179451391426446909441099, 188896124392186199868491, 190076716012903611171915, 193618490875055845082187, 194799082495773256385611, 198340857357925490295883, 207785590323664780723275, 208966181944382192026699, 212507956806534425936971, 213688548427251837240395, 217230323289404071150667, 226675056255143361578059, 227855647875860772881483, 231397422738013006791755, 232578014358730418095179, 245564522186621942432843, 246745113807339353736267, 250286888669491587646539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 73 (v := 1465077400391320651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 17 (v := 591760887759096972363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 167 (v := 1182056698117802624075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 66 (v := 2362648318835213927499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 70 (v := 3543239939552625230923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 140 (v := 4723831560270036534347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 20 (v := 5904423180987447837771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 95 (v := 7085014801704859141195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 25 (v := 8265606422422270444619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 53 (v := 9446198043139681748043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 46 (v := 10036493853498387399755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 88 (v := 11807381284574504354891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 112 (v := 14168564526009326961739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 30 (v := 16529747767444149568587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 56 (v := 18890931008878972175435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 85 (v := 19481226819237677827147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 4 (v := 20071522629596383478859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 173 (v := 23613297491748617389131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 113 (v := 24793889112466028692555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 115 (v := 28335663974618262602827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 162 (v := 28925959784976968254539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 139 (v := 37780396940357553030219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 182 (v := 38370692750716258681931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 167 (v := 38960988561074964333643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 120 (v := 40141580181792375637067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 106 (v := 41322171802509786940491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 154 (v := 42502763423227198243915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 175 (v := 43683355043944609547339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 189 (v := 44863946664662020850763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 48 (v := 46044538285379432154187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 31 (v := 47225129906096843457611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 22 (v := 47815425716455549109323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 15 (v := 49586313147531666064459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 29 (v := 56669862871836133885003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 166 (v := 57260158682194839536715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 20 (v := 57850454492553545188427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 48 (v := 61392229354705779098699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 142 (v := 62572820975423190402123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 5 (v := 66114595837575424312395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 65 (v := 66704891647934129964107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 4 (v := 75559328803314714739787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 155 (v := 76739920424032126043211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 24 (v := 80281695286184359953483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 85 (v := 81462286906901771256907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 106 (v := 94448794734793295594571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 160 (v := 95629386355510706897995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 91 (v := 99171161217662940808267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 112 (v := 100351752838380352111691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 8 (v := 151117192529229038158923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 69 (v := 152297784149946449462347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 114 (v := 155839559012098683372619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 41 (v := 157020150632816094676043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 21 (v := 160561925494968328586315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 161 (v := 165284291977837973800011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 178 (v := 170006658460707619013707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 170 (v := 171187250081425030317131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 97 (v := 174729024943577264227403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 15 (v := 175909616564294675530827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 145 (v := 179451391426446909441099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 142 (v := 188896124392186199868491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 108 (v := 190076716012903611171915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 25 (v := 193618490875055845082187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 18 (v := 194799082495773256385611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 127 (v := 198340857357925490295883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 133 (v := 207785590323664780723275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 182 (v := 208966181944382192026699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 100 (v := 212507956806534425936971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 167 (v := 213688548427251837240395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 64 (v := 217230323289404071150667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 109 (v := 226675056255143361578059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 138 (v := 227855647875860772881483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 138 (v := 231397422738013006791755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 160 (v := 232578014358730418095179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 7 (v := 245564522186621942432843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 189 (v := 246745113807339353736267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 116 (v := 250286888669491587646539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (168, [(11, 12)]), (280, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (792, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (3008, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3408, [(0, 12), (1, 10), (2, 11), (3, 6), (4, 8), (5, 8), (7, 8), (11, 12)])]
theorem walked : RowMask.check 1465077400391320651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1465077400391320651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1465077400391320651 keys moves eq walked)
end EmberLeaf6x4
namespace EmberLeaf6x5
def keys : List Nat := [1753307776543032395, 1182344928493954335819, 2362936549211365639243, 3543528169928776942667, 4724119790646188246091, 5904711411363599549515, 7085303032081010852939, 9446486273515833459787, 11807669514950656066635, 14168852756385478673483, 16530035997820301280331, 18891219239255123887179, 20071810859972535190603, 23613585722124769100875, 24794177342842180404299, 28335952204994414314571, 37780685170733704741963, 38961276791451116045387, 40141868412168527348811, 42503051653603349955659, 43683643274320761259083, 44864234895038172562507, 47225418136472995169355, 49586601377907817776203, 56670151102212285596747, 57850742722929696900171, 61392517585081930810443, 62573109205799342113867, 66114884067951576024139, 75559617033690866451531, 76740208654408277754955, 80281983516560511665227, 81462575137277922968651, 94449082965169447306315, 95629674585886858609739, 99171449448039092520011, 100352041068756503823435, 151117480759605189870667, 155839847242474835084363, 160562213725344480298059, 170006946691083770725451, 174729313173953415939147, 179451679656823061152843, 188896412622562351580235, 193618779105431996793931, 198341145588301642007627, 207785878554040932435019, 212508245036910577648715, 217230611519780222862411, 226675344485519513289803, 231397710968389158503499, 245564810416998094144587, 250287176899867739358283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 123 (v := 1753307776543032395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 19 (v := 1182344928493954335819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 103 (v := 2362936549211365639243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 109 (v := 3543528169928776942667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 187 (v := 4724119790646188246091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 57 (v := 5904711411363599549515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 130 (v := 7085303032081010852939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 93 (v := 9446486273515833459787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 118 (v := 11807669514950656066635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 142 (v := 14168852756385478673483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 49 (v := 16530035997820301280331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 94 (v := 18891219239255123887179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 30 (v := 20071810859972535190603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 12 (v := 23613585722124769100875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 133 (v := 24794177342842180404299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 149 (v := 28335952204994414314571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 181 (v := 37780685170733704741963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 181 (v := 38961276791451116045387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 142 (v := 40141868412168527348811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 0 (v := 42503051653603349955659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 186 (v := 43683643274320761259083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 16 (v := 44864234895038172562507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 59 (v := 47225418136472995169355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 31 (v := 49586601377907817776203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 43 (v := 56670151102212285596747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 25 (v := 57850742722929696900171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 58 (v := 61392517585081930810443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 145 (v := 62573109205799342113867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 16 (v := 66114884067951576024139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 43 (v := 75559617033690866451531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 186 (v := 76740208654408277754955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 61 (v := 80281983516560511665227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 111 (v := 81462575137277922968651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 127 (v := 94449082965169447306315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 174 (v := 95629674585886858609739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 107 (v := 99171449448039092520011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 122 (v := 100352041068756503823435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 57 (v := 151117480759605189870667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 160 (v := 155839847242474835084363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 60 (v := 160562213725344480298059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 23 (v := 170006946691083770725451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 127 (v := 174729313173953415939147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 178 (v := 179451679656823061152843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 180 (v := 188896412622562351580235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 59 (v := 193618779105431996793931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 153 (v := 198341145588301642007627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 145 (v := 207785878554040932435019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 108 (v := 212508245036910577648715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 75 (v := 217230611519780222862411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 148 (v := 226675344485519513289803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 175 (v := 231397710968389158503499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 26 (v := 245564810416998094144587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 129 (v := 250287176899867739358283) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (3008, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1753307776543032395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1753307776543032395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1753307776543032395 keys moves eq walked)
end EmberLeaf6x5
