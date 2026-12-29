import Batch001
import Batch012
import Batch014
import Batch018
import Batch019
import Batch025
import Batch026
import Batch028
import Batch030
import Batch036
import Batch037
import Batch039
import Batch040
import Batch044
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
import Batch111
import Batch118
import Batch121
import Batch125
import Batch127
import Batch131
import Batch133
import Batch135
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch171
import Batch178
import Batch183
import Batch187
import Batch193
import Batch205
import Batch209
import Batch211
import Batch216
import Batch218
import Batch220
import Batch221
import Batch223
import Batch226
import Batch227
import Batch230
import Batch246
import Batch254
import Batch262
import Batch275
import Batch276
import Batch280
import Batch281
import Batch282
import Batch290
import Batch293
import Batch297
import Batch300
import Batch301
import Batch302
import Batch310
import Batch314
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
namespace FjordLeaf6x11
def keys : List Nat := [2019373367282402379, 592315183725988054091, 1182610994084693705803, 1772906804443399357515, 2363202614802105009227, 2953498425160810660939, 3543794235519516312651, 4134090045878221964363, 4724385856236927616075, 5314681666595633267787, 5904977476954338919499, 6495273287313044571211, 7085569097671750222923, 7675864908030455874635, 8266160718389161526347, 9446752339106572829771, 10627343959823984133195, 11807935580541395436619, 12988527201258806740043, 14169118821976218043467, 15349710442693629346891, 16530302063411040650315, 17710893684128451953739, 28336218270585153684555, 29516809891302564987979, 30697401512019976291403, 31877993132737387594827, 33058584753454798898251, 34239176374172210201675, 35419767994889621505099, 36600359615607032808523, 37780951236324444111947, 38371247046683149763659, 40142134477759266718795, 40732430288117972370507, 42503317719194089325643, 43093613529552794977355, 44864500960628911932491, 45454796770987617584203, 47225684202063734539339, 49586867443498557146187, 51948050684933379753035, 54309233926368202359883, 66115150133542315394123, 68476333374977138000971, 70837516616411960607819, 73198699857846783214667, 75559883099281605821515, 76150178909640311473227, 80282249582151251035211, 80872545392509956686923, 85004616065020896248907, 89726982547890541462603, 103894081996499477103691, 108616448479369122317387, 113338814962238767531083, 113929110772597473182795, 118061181445108412744779, 118651477255467118396491, 122783547927978057958475, 127505914410847703172171, 141673013859456638813259, 146395380342326284026955, 151117746825195929240651, 155840113308065574454347, 160562479790935219668043, 165284846273804864881739, 179451945722413800522827, 184174312205283445736523, 188896678688153090950219, 193619045171022736163915, 198341411653892381377611, 203063778136762026591307, 217230877585370962232395, 221953244068240607446091, 226675610551110252659787, 231397977033979897873483, 236120343516849543087179, 240842709999719188300875, 255009809448328123941963, 259732175931197769155659, 264454542414067414369355, 269176908896937059583051, 273899275379806704796747, 278621641862676350010443, 292788741311285285651531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 137 (v := 2019373367282402379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 25 (v := 592315183725988054091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 32 (v := 1182610994084693705803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 33 (v := 1772906804443399357515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 113 (v := 2363202614802105009227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 106 (v := 2953498425160810660939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 120 (v := 3543794235519516312651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 132 (v := 4134090045878221964363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 8 (v := 4724385856236927616075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 69 (v := 5314681666595633267787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 67 (v := 5904977476954338919499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 141 (v := 6495273287313044571211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 139 (v := 7085569097671750222923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 112 (v := 7675864908030455874635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 34 (v := 8266160718389161526347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 104 (v := 9446752339106572829771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 177 (v := 10627343959823984133195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 127 (v := 11807935580541395436619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 164 (v := 12988527201258806740043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 151 (v := 14169118821976218043467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 165 (v := 15349710442693629346891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 55 (v := 16530302063411040650315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 16 (v := 17710893684128451953739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 160 (v := 28336218270585153684555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 40 (v := 29516809891302564987979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 190 (v := 30697401512019976291403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 116 (v := 31877993132737387594827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 162 (v := 33058584753454798898251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 133 (v := 34239176374172210201675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 123 (v := 35419767994889621505099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 118 (v := 36600359615607032808523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 0 (v := 37780951236324444111947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 189 (v := 38371247046683149763659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 150 (v := 40142134477759266718795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 50 (v := 40732430288117972370507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 9 (v := 42503317719194089325643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 119 (v := 43093613529552794977355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 22 (v := 44864500960628911932491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 19 (v := 45454796770987617584203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 67 (v := 47225684202063734539339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 38 (v := 49586867443498557146187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 9 (v := 51948050684933379753035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 7 (v := 54309233926368202359883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 23 (v := 66115150133542315394123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 152 (v := 68476333374977138000971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 37 (v := 70837516616411960607819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 119 (v := 73198699857846783214667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 53 (v := 75559883099281605821515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 48 (v := 76150178909640311473227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 71 (v := 80282249582151251035211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 28 (v := 80872545392509956686923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 14 (v := 85004616065020896248907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 4 (v := 89726982547890541462603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 172 (v := 103894081996499477103691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 98 (v := 108616448479369122317387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 108 (v := 113338814962238767531083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 70 (v := 113929110772597473182795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 4 (v := 118061181445108412744779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 67 (v := 118651477255467118396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 5 (v := 122783547927978057958475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 123 (v := 127505914410847703172171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 97 (v := 141673013859456638813259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 181 (v := 146395380342326284026955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 70 (v := 151117746825195929240651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 172 (v := 155840113308065574454347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 70 (v := 160562479790935219668043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 5 (v := 165284846273804864881739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 188 (v := 179451945722413800522827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 17 (v := 184174312205283445736523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 190 (v := 188896678688153090950219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 67 (v := 193619045171022736163915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 160 (v := 198341411653892381377611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 0 (v := 203063778136762026591307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 81 (v := 217230877585370962232395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 102 (v := 221953244068240607446091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 158 (v := 226675610551110252659787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 185 (v := 231397977033979897873483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 17 (v := 236120343516849543087179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 38 (v := 240842709999719188300875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 137 (v := 255009809448328123941963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 156 (v := 259732175931197769155659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 122 (v := 264454542414067414369355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 120 (v := 269176908896937059583051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 94 (v := 273899275379806704796747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 33 (v := 278621641862676350010443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 2 (v := 292788741311285285651531) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 2019373367282402379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2019373367282402379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2019373367282402379 keys moves eq walked)
end FjordLeaf6x11
namespace FjordLeaf6x12
def keys : List Nat := [2307603743434114123, 4724674086613079327819, 9447040569482724541515, 28336506500961305396299, 37781239466700595823691, 47225972432439886251083, 66115438363918467105867, 75560171329657757533259, 85004904295397047960651, 103894370226875628815435, 113339103192614919242827, 122783836158354209670219, 141673302089832790525003, 151118035055572080952395, 160562768021311371379787, 179452233952789952234571, 188896966918529242661963, 198341699884268533089355, 217231165815747113944139, 226675898781486404371531, 236120631747225694798923, 255010097678704275653707, 264454830644443566081099, 273899563610182856508491, 292789029541661437363275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 153 (v := 2307603743434114123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 21 (v := 4724674086613079327819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 119 (v := 9447040569482724541515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 173 (v := 28336506500961305396299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 13 (v := 37781239466700595823691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 77 (v := 47225972432439886251083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 31 (v := 66115438363918467105867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 66 (v := 75560171329657757533259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 25 (v := 85004904295397047960651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 182 (v := 103894370226875628815435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 118 (v := 113339103192614919242827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 12 (v := 122783836158354209670219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 102 (v := 141673302089832790525003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 85 (v := 151118035055572080952395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 84 (v := 160562768021311371379787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 8 (v := 179452233952789952234571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 10 (v := 188896966918529242661963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 169 (v := 198341699884268533089355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 88 (v := 217231165815747113944139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 171 (v := 226675898781486404371531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 28 (v := 236120631747225694798923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 147 (v := 255010097678704275653707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 132 (v := 264454830644443566081099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 101 (v := 273899563610182856508491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 7 (v := 292789029541661437363275) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1088, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 2307603743434114123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2307603743434114123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2307603743434114123 keys moves eq walked)
end FjordLeaf6x12
