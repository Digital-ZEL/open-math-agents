import Batch001
import Batch012
import Batch013
import Batch018
import Batch019
import Batch026
import Batch029
import Batch036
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
import Batch131
import Batch132
import Batch136
import Batch141
import Batch144
import Batch146
import Batch155
import Batch158
import Batch160
import Batch161
import Batch162
import Batch171
import Batch178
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
import Batch240
import Batch241
import Batch246
import Batch249
import Batch250
import Batch253
import Batch258
import Batch261
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch287
import Batch290
import Batch292
import Batch293
import Batch296
import Batch300
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch313
import Batch315
import Batch316
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf2x5
def keys : List Nat := [1298515951926412363, 591594326310632064075, 1181890136669337715787, 1772185947028043367499, 2362481757386749019211, 3543073378104160322635, 4723664998821571626059, 5313960809180277277771, 5904256619538982929483, 7084848240256394232907, 8265439860973805536331, 9446031481691216839755, 10626623102408628143179, 11807214723126039446603, 12987806343843450750027, 14168397964560862053451, 15348989585278273356875, 16529581205995684660299, 17710172826713095963723, 28335497413169797694539, 29516089033887208997963, 30696680654604620301387, 31877272275322031604811, 33057863896039442908235, 34238455516756854211659, 35419047137474265515083, 36599638758191676818507, 37780230378909088121931, 38370526189267793773643, 40141413620343910728779, 42502596861778733335627, 43092892672137438987339, 44863780103213555942475, 47224963344648378549323, 49586146586083201156171, 51947329827518023763019, 54308513068952846369867, 66114429276126959404107, 68475612517561782010955, 70836795758996604617803, 73197979000431427224651, 75559162241866249831499, 76739753862583661134923, 80281528724735895045195, 81462120345453306348619, 85003895207605540258891, 86184486828322951562315, 89726261690475185472587, 90906853311192596776011, 103893361139084121113675, 105073952759801532417099, 108615727621953766327371, 109796319242671177630795, 113338094104823411541067, 118060460587693056754763, 122782827070562701968459, 127505193553432347182155, 141672293002041282823243, 146394659484910928036939, 151117025967780573250635, 151707321778139278902347, 152297617588497984554059, 152887913398856690205771, 155839392450650218464331, 156429688261008924116043, 157019984071367629767755, 160561758933519863678027, 161742350554237274981451, 165284125416389508891723, 166464717037106920195147, 179451224864998444532811, 180631816485715855836235, 184173591347868089746507, 185354182968585501049931, 188895957830737734960203, 189486253641096440611915, 193618324313607380173899, 194208620123966085825611, 198340690796477025387595, 203063057279346670601291, 217230156727955606242379, 221952523210825251456075, 226674889693694896669771, 227855481314412307973195, 231397256176564541883467, 232577847797281953186891, 236119622659434187097163, 237300214280151598400587, 240841989142303832310859, 242022580763021243614283, 255009088590912767951947, 256189680211630179255371, 259731455073782413165643, 260912046694499824469067, 264453821556652058379339, 269176188039521703593035, 273898554522391348806731, 278620921005260994020427, 292788020453869929661515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 45 (v := 1298515951926412363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 1 (v := 591594326310632064075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 140 (v := 1181890136669337715787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 24 (v := 1772185947028043367499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 40 (v := 2362481757386749019211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 45 (v := 3543073378104160322635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 112 (v := 4723664998821571626059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 53 (v := 5313960809180277277771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 188 (v := 5904256619538982929483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 69 (v := 7084848240256394232907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 9 (v := 8265439860973805536331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 27 (v := 9446031481691216839755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 133 (v := 10626623102408628143179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 65 (v := 11807214723126039446603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 147 (v := 12987806343843450750027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 89 (v := 14168397964560862053451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 132 (v := 15348989585278273356875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 9 (v := 16529581205995684660299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 2 (v := 17710172826713095963723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 93 (v := 28335497413169797694539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 8 (v := 29516089033887208997963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 143 (v := 30696680654604620301387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 103 (v := 31877272275322031604811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 119 (v := 33057863896039442908235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 112 (v := 34238455516756854211659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 91 (v := 35419047137474265515083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 110 (v := 36599638758191676818507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 114 (v := 37780230378909088121931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 168 (v := 38370526189267793773643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 101 (v := 40141413620343910728779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 129 (v := 42502596861778733335627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 109 (v := 43092892672137438987339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 170 (v := 44863780103213555942475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 10 (v := 47224963344648378549323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 191 (v := 49586146586083201156171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 169 (v := 51947329827518023763019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 177 (v := 54308513068952846369867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 187 (v := 66114429276126959404107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 133 (v := 68475612517561782010955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 11 (v := 70836795758996604617803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 103 (v := 73197979000431427224651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 174 (v := 75559162241866249831499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 145 (v := 76739753862583661134923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 4 (v := 80281528724735895045195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 77 (v := 81462120345453306348619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 173 (v := 85003895207605540258891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 133 (v := 86184486828322951562315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 172 (v := 89726261690475185472587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 83 (v := 90906853311192596776011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 146 (v := 103893361139084121113675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 55 (v := 105073952759801532417099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 79 (v := 108615727621953766327371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 120 (v := 109796319242671177630795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 59 (v := 113338094104823411541067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 155 (v := 118060460587693056754763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 173 (v := 122782827070562701968459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 109 (v := 127505193553432347182155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 81 (v := 141672293002041282823243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 164 (v := 146394659484910928036939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 172 (v := 151117025967780573250635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 156 (v := 151707321778139278902347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 42 (v := 152297617588497984554059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 98 (v := 152887913398856690205771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 86 (v := 155839392450650218464331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 162 (v := 156429688261008924116043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 17 (v := 157019984071367629767755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 187 (v := 160561758933519863678027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 107 (v := 161742350554237274981451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 138 (v := 165284125416389508891723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 10 (v := 166464717037106920195147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 123 (v := 179451224864998444532811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 35 (v := 180631816485715855836235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 168 (v := 184173591347868089746507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 86 (v := 185354182968585501049931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 117 (v := 188895957830737734960203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 71 (v := 189486253641096440611915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 0 (v := 193618324313607380173899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 0 (v := 194208620123966085825611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 106 (v := 198340690796477025387595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 163 (v := 203063057279346670601291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 54 (v := 217230156727955606242379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 80 (v := 221952523210825251456075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 88 (v := 226674889693694896669771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 129 (v := 227855481314412307973195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 121 (v := 231397256176564541883467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 155 (v := 232577847797281953186891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 176 (v := 236119622659434187097163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 93 (v := 237300214280151598400587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 15 (v := 240841989142303832310859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 89 (v := 242022580763021243614283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 111 (v := 255009088590912767951947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 84 (v := 256189680211630179255371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 141 (v := 259731455073782413165643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 180 (v := 260912046694499824469067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 80 (v := 264453821556652058379339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 88 (v := 269176188039521703593035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 71 (v := 273898554522391348806731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 21 (v := 278620921005260994020427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 178 (v := 292788020453869929661515) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (40, [(2, 3), (4, 5), (9, 10), (11, 12)]), (44, [(11, 12)]), (52, [(11, 12)]), (56, [(2, 3), (4, 5), (9, 10), (11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(11, 12)]), (88, [(2, 3), (4, 5), (9, 10), (11, 12)]), (92, [(11, 12)]), (100, [(11, 12)]), (104, [(2, 3), (4, 5), (9, 10), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(2, 3), (4, 5), (9, 10), (11, 12)]), (616, [(2, 3), (4, 5), (9, 10), (11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1108, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2136, [(2, 3), (4, 5), (9, 10), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3344, [(7, 8)]), (3392, [(7, 8)]), (3408, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 1298515951926412363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1298515951926412363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1298515951926412363 keys moves eq walked)
end FjordLeaf2x5
