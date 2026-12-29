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
import Batch302
import Batch308
import Batch310
import Batch312
import Batch316
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x3
def keys : List Nat := [1176864753864606795, 2362360106188687213643, 4723543347623509820491, 9445909830493155034187, 14168276313362800247883, 18890642796232445461579, 23613009279102090675275, 28335375761971735888971, 37780108727711026316363, 42502475210580671530059, 47224841693450316743755, 75559040590668188025931, 80281407073537833239627, 94448506522146768880715, 99170873005016414094411, 151116904316582511445067, 155839270799452156658763, 160561637282321801872459, 165284003765191447086155, 170006370248061092299851, 174728736730930737513547, 179451103213800382727243, 188895836179539673154635, 193618202662409318368331, 198340569145278963582027, 226674768042496834864203, 231397134525366480077899, 245564233973975415718987, 250286600456845060932683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 37 (v := 1176864753864606795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 33 (v := 2362360106188687213643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 105 (v := 4723543347623509820491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 22 (v := 9445909830493155034187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 86 (v := 14168276313362800247883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 29 (v := 18890642796232445461579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 150 (v := 23613009279102090675275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 88 (v := 28335375761971735888971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 109 (v := 37780108727711026316363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 126 (v := 42502475210580671530059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 7 (v := 47224841693450316743755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 168 (v := 75559040590668188025931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 191 (v := 80281407073537833239627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 93 (v := 94448506522146768880715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 80 (v := 99170873005016414094411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 164 (v := 151116904316582511445067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 79 (v := 155839270799452156658763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 182 (v := 160561637282321801872459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 135 (v := 165284003765191447086155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 151 (v := 170006370248061092299851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 74 (v := 174728736730930737513547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 118 (v := 179451103213800382727243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 112 (v := 188895836179539673154635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 189 (v := 193618202662409318368331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 103 (v := 198340569145278963582027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 82 (v := 226674768042496834864203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 116 (v := 231397134525366480077899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 186 (v := 245564233973975415718987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 105 (v := 250286600456845060932683) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1176864753864606795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1176864753864606795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1176864753864606795 keys moves eq walked)
end EmberLeaf0x3
namespace EmberLeaf0x4
def keys : List Nat := [1465095130016318539, 591760905488721970251, 1182056715847427621963, 2362648336564838925387, 3543239957282250228811, 4723831577999661532235, 5904423198717072835659, 7085014819434484139083, 8265606440151895442507, 9446198060869306745931, 10036493871228012397643, 11807381302304129352779, 14168564543738951959627, 16529747785173774566475, 18890931026608597173323, 19481226836967302825035, 20071522647326008476747, 23613297509478242387019, 24793889130195653690443, 28335663992347887600715, 28925959802706593252427, 37780396958087178028107, 38370692768445883679819, 38960988578804589331531, 40141580199522000634955, 41322171820239411938379, 42502763440956823241803, 43683355061674234545227, 44863946682391645848651, 46044538303109057152075, 47225129923826468455499, 47815425734185174107211, 49586313165261291062347, 75559328821044339737675, 76739920441761751041099, 80281695303913984951371, 81462286924631396254795, 94448794752522920592459, 95629386373240331895883, 99171161235392565806155, 100351752856109977109579, 151117192546958663156811, 152297784167676074460235, 155839559029828308370507, 157020150650545719673931, 160561925512697953584203, 165284291995567598797899, 170006658478437244011595, 171187250099154655315019, 174729024961306889225291, 175909616582024300528715, 179451391444176534438987, 188896124409915824866379, 190076716030633236169803, 193618490892785470080075, 194799082513502881383499, 198340857375655115293771, 226675056272872986575947, 227855647893590397879371, 231397422755742631789643, 232578014376460043093067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 74 (v := 1465095130016318539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 18 (v := 591760905488721970251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 168 (v := 1182056715847427621963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 67 (v := 2362648336564838925387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 71 (v := 3543239957282250228811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 141 (v := 4723831577999661532235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 21 (v := 5904423198717072835659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 96 (v := 7085014819434484139083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 26 (v := 8265606440151895442507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 54 (v := 9446198060869306745931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 47 (v := 10036493871228012397643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 89 (v := 11807381302304129352779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 113 (v := 14168564543738951959627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 31 (v := 16529747785173774566475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 57 (v := 18890931026608597173323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 86 (v := 19481226836967302825035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 5 (v := 20071522647326008476747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 174 (v := 23613297509478242387019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 114 (v := 24793889130195653690443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 116 (v := 28335663992347887600715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 163 (v := 28925959802706593252427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 140 (v := 37780396958087178028107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 183 (v := 38370692768445883679819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 168 (v := 38960988578804589331531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 121 (v := 40141580199522000634955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 107 (v := 41322171820239411938379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 155 (v := 42502763440956823241803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 176 (v := 43683355061674234545227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 190 (v := 44863946682391645848651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 49 (v := 46044538303109057152075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 32 (v := 47225129923826468455499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 23 (v := 47815425734185174107211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 16 (v := 49586313165261291062347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 5 (v := 75559328821044339737675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 156 (v := 76739920441761751041099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 25 (v := 80281695303913984951371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 86 (v := 81462286924631396254795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 107 (v := 94448794752522920592459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 161 (v := 95629386373240331895883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 92 (v := 99171161235392565806155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 113 (v := 100351752856109977109579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 9 (v := 151117192546958663156811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 70 (v := 152297784167676074460235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 115 (v := 155839559029828308370507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 42 (v := 157020150650545719673931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 22 (v := 160561925512697953584203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 162 (v := 165284291995567598797899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 179 (v := 170006658478437244011595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 171 (v := 171187250099154655315019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 98 (v := 174729024961306889225291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 16 (v := 175909616582024300528715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 146 (v := 179451391444176534438987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 143 (v := 188896124409915824866379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 109 (v := 190076716030633236169803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 26 (v := 193618490892785470080075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 19 (v := 194799082513502881383499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 128 (v := 198340857375655115293771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 110 (v := 226675056272872986575947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 139 (v := 227855647893590397879371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 139 (v := 231397422755742631789643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 161 (v := 232578014376460043093067) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (168, [(11, 12)]), (280, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (3328, [(0, 10), (1, 5), (2, 12), (4, 9), (5, 7), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3344, [(0, 10), (1, 5), (2, 12), (4, 9), (5, 7), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3392, [(0, 10), (1, 5), (2, 12), (4, 9), (5, 7), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3408, [(0, 10), (1, 5), (2, 12), (4, 9), (5, 7), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1465095130016318539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1465095130016318539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1465095130016318539 keys moves eq walked)
end EmberLeaf0x4
namespace EmberLeaf0x5
def keys : List Nat := [1753325506168030283, 1182344946223579333707, 2362936566940990637131, 3543528187658401940555, 4724119808375813243979, 5904711429093224547403, 7085303049810635850827, 9446486291245458457675, 11807669532680281064523, 14168852774115103671371, 16530036015549926278219, 18891219256984748885067, 20071810877702160188491, 23613585739854394098763, 24794177360571805402187, 28335952222724039312459, 37780685188463329739851, 38961276809180741043275, 40141868429898152346699, 42503051671332974953547, 43683643292050386256971, 44864234912767797560395, 47225418154202620167243, 49586601395637442774091, 75559617051420491449419, 76740208672137902752843, 80281983534290136663115, 81462575155007547966539, 94449082982899072304203, 95629674603616483607627, 99171449465768717517899, 100352041086486128821323, 151117480777334814868555, 155839847260204460082251, 160562213743074105295947, 170006946708813395723339, 174729313191683040937035, 179451679674552686150731, 188896412640291976578123, 193618779123161621791819, 198341145606031267005515, 226675344503249138287691, 231397710986118783501387, 245564810434727719142475, 250287176917597364356171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 124 (v := 1753325506168030283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 20 (v := 1182344946223579333707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 104 (v := 2362936566940990637131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 110 (v := 3543528187658401940555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 188 (v := 4724119808375813243979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 58 (v := 5904711429093224547403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 131 (v := 7085303049810635850827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 94 (v := 9446486291245458457675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 119 (v := 11807669532680281064523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 143 (v := 14168852774115103671371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 50 (v := 16530036015549926278219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 95 (v := 18891219256984748885067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 31 (v := 20071810877702160188491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 13 (v := 23613585739854394098763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 134 (v := 24794177360571805402187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 150 (v := 28335952222724039312459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 182 (v := 37780685188463329739851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 182 (v := 38961276809180741043275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 143 (v := 40141868429898152346699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 1 (v := 42503051671332974953547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 187 (v := 43683643292050386256971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 17 (v := 44864234912767797560395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 60 (v := 47225418154202620167243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 32 (v := 49586601395637442774091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 44 (v := 75559617051420491449419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 187 (v := 76740208672137902752843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 62 (v := 80281983534290136663115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 112 (v := 81462575155007547966539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 128 (v := 94449082982899072304203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 175 (v := 95629674603616483607627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 108 (v := 99171449465768717517899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 123 (v := 100352041086486128821323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 58 (v := 151117480777334814868555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 161 (v := 155839847260204460082251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 61 (v := 160562213743074105295947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 24 (v := 170006946708813395723339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 128 (v := 174729313191683040937035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 179 (v := 179451679674552686150731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 181 (v := 188896412640291976578123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 60 (v := 193618779123161621791819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 154 (v := 198341145606031267005515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 149 (v := 226675344503249138287691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 176 (v := 231397710986118783501387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 27 (v := 245564810434727719142475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 130 (v := 250287176917597364356171) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (2752, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)])]
theorem walked : RowMask.check 1753325506168030283 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1753325506168030283) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1753325506168030283 keys moves eq walked)
end EmberLeaf0x5
