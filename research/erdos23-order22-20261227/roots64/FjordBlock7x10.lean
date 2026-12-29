import Batch001
import Batch012
import Batch013
import Batch019
import Batch025
import Batch026
import Batch029
import Batch036
import Batch037
import Batch040
import Batch045
import Batch047
import Batch057
import Batch063
import Batch068
import Batch071
import Batch078
import Batch079
import Batch086
import Batch090
import Batch094
import Batch105
import Batch148
import Batch150
import Batch151
import Batch153
import Batch154
import Batch155
import Batch156
import Batch160
import Batch162
import Batch163
import Batch171
import Batch174
import Batch176
import Batch178
import Batch183
import Batch185
import Batch186
import Batch191
import Batch192
import Batch194
import Batch195
import Batch199
import Batch202
import Batch204
import Batch205
import Batch209
import Batch224
import Batch225
import Batch226
import Batch227
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch253
import Batch254
import Batch261
import Batch264
import Batch269
import Batch272
import Batch274
import Batch275
import Batch279
import Batch297
import Batch298
import Batch299
import Batch300
import Batch301
import Batch302
import Batch308
import Batch310
import Batch312
import Batch313
import Batch314
import Batch316
import Batch317
import Batch318
import Batch319
import Batch320
import Batch321
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x9
def keys : List Nat := [1441506346083058763, 591737316704788710475, 1182033127063494362187, 2362624747780905665611, 2952920558139611317323, 3543216368498316969035, 4723807989215728272459, 5314103799574433924171, 5904399609933139575883, 7084991230650550879307, 8265582851367962182731, 9446174472085373486155, 11807357713520196093003, 14168540954955018699851, 16529724196389841306699, 18890907437824663913547, 19481203248183369565259, 20071499058542075216971, 23613273920694309127243, 24203569731053014778955, 24793865541411720430667, 28335640403563954340939, 33058006886433599554635, 56669839300781825623115, 57260135111140531274827, 57850430921499236926539, 61392205783651470836811, 61982501594010176488523, 62572797404368882140235, 66114572266521116050507, 70836938749390761264203, 75559305232260406477899, 76739896852977817781323, 77920488473695229084747, 79101080094412640388171, 80281671715130051691595, 81462263335847462995019, 82642854956564874298443, 83823446577282285601867, 85004038197999696905291, 87365221439434519512139, 89726404680869342118987, 92087587922304164725835, 94448771163738987332683, 95629362784456398636107, 99171137646608632546379, 100351729267326043849803, 103893504129478277760075, 108615870612347922973771, 132227703026696149042251, 133408294647413560345675, 136950069509565794255947, 138130661130283205559371, 141672435992435439469643, 146394802475305084683339, 151117168958174729897035, 152297760578892141200459, 155839535441044375110731, 157020127061761786414155, 160561901923914020324427, 165284268406783665538123, 170006634889653310751819, 171187226510370722055243, 174729001372522955965515, 175909592993240367268939, 179451367855392601179211, 184173734338262246392907, 207785566752610472461387, 208966158373327883764811, 212507933235480117675083, 213688524856197528978507, 217230299718349762888779, 221952666201219408102475, 226675032684089053316171, 227855624304806464619595, 231397399166958698529867, 232577990787676109833291, 236119765649828343743563, 240842132132697988957259, 245564498615567634170955, 246745090236285045474379, 250286865098437279384651, 251467456719154690688075, 255009231581306924598347, 259731598064176569812043, 283343430478524795880523, 284524022099242207183947, 288065796961394441094219, 289246388582111852397643, 292788163444264086307915]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 49 (v := 1441506346083058763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 5 (v := 591737316704788710475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 143 (v := 1182033127063494362187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 43 (v := 2362624747780905665611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 93 (v := 2952920558139611317323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 47 (v := 3543216368498316969035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 116 (v := 4723807989215728272459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 56 (v := 5314103799574433924171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 190 (v := 5904399609933139575883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 72 (v := 7084991230650550879307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 11 (v := 8265582851367962182731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 30 (v := 9446174472085373486155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 67 (v := 11807357713520196093003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 93 (v := 14168540954955018699851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 12 (v := 16529724196389841306699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 38 (v := 18890907437824663913547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 81 (v := 19481203248183369565259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 184 (v := 20071499058542075216971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 156 (v := 23613273920694309127243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 59 (v := 24203569731053014778955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 103 (v := 24793865541411720430667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 95 (v := 28335640403563954340939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 122 (v := 33058006886433599554635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 23 (v := 56669839300781825623115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 164 (v := 57260135111140531274827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 18 (v := 57850430921499236926539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 42 (v := 61392205783651470836811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 116 (v := 61982501594010176488523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 140 (v := 62572797404368882140235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 189 (v := 66114572266521116050507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 14 (v := 70836938749390761264203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 177 (v := 75559305232260406477899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 146 (v := 76739896852977817781323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 115 (v := 77920488473695229084747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 187 (v := 79101080094412640388171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 7 (v := 80281671715130051691595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 78 (v := 81462263335847462995019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 3 (v := 82642854956564874298443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 66 (v := 83823446577282285601867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 176 (v := 85004038197999696905291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 131 (v := 87365221439434519512139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 175 (v := 89726404680869342118987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 139 (v := 92087587922304164725835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 97 (v := 94448771163738987332683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 158 (v := 95629362784456398636107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 83 (v := 99171137646608632546379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 110 (v := 100351729267326043849803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 148 (v := 103893504129478277760075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 81 (v := 108615870612347922973771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 103 (v := 132227703026696149042251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 65 (v := 133408294647413560345675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 121 (v := 136950069509565794255947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 25 (v := 138130661130283205559371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 83 (v := 141672435992435439469643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 167 (v := 146394802475305084683339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 176 (v := 151117168958174729897035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 45 (v := 152297760578892141200459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 90 (v := 155839535441044375110731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 19 (v := 157020127061761786414155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 190 (v := 160561901923914020324427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 142 (v := 165284268406783665538123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 160 (v := 170006634889653310751819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 158 (v := 171187226510370722055243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 80 (v := 174729001372522955965515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 5 (v := 175909592993240367268939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 125 (v := 179451367855392601179211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 171 (v := 184173734338262246392907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 127 (v := 207785566752610472461387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 180 (v := 208966158373327883764811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 94 (v := 212507933235480117675083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 165 (v := 213688524856197528978507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 56 (v := 217230299718349762888779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 83 (v := 221952666201219408102475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 91 (v := 226675032684089053316171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 130 (v := 227855624304806464619595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 124 (v := 231397399166958698529867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 156 (v := 232577990787676109833291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 179 (v := 236119765649828343743563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 17 (v := 240842132132697988957259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 190 (v := 245564498615567634170955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 187 (v := 246745090236285045474379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 108 (v := 250286865098437279384651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 33 (v := 251467456719154690688075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 113 (v := 255009231581306924598347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 143 (v := 259731598064176569812043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 55 (v := 283343430478524795880523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 111 (v := 284524022099242207183947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 129 (v := 288065796961394441094219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 147 (v := 289246388582111852397643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 180 (v := 292788163444264086307915) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (280, [(11, 12)]), (344, [(11, 12)]), (512, [(8, 9)]), (520, [(8, 9)]), (528, [(8, 9)]), (536, [(11, 12)]), (576, [(8, 9)]), (584, [(8, 9)]), (592, [(8, 9)]), (600, [(11, 12)]), (640, [(8, 9)]), (704, [(8, 9)]), (792, [(11, 12)]), (856, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2576, [(8, 9)]), (2624, [(8, 9)]), (2640, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (3584, [(8, 9)]), (3600, [(8, 9)]), (3648, [(8, 9)]), (3664, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1441506346083058763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1441506346083058763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1441506346083058763 keys moves eq walked)
end FjordLeaf7x9
namespace FjordLeaf7x10
def keys : List Nat := [1729736722234770507, 1182321357439646073931, 2362912978157057377355, 3543504598874468680779, 4724096219591879984203, 5904687840309291287627, 7085279461026702591051, 9446462702461525197899, 11807645943896347804747, 14168829185331170411595, 16530012426765993018443, 18891195668200815625291, 20071787288918226928715, 23613562151070460838987, 24794153771787872142411, 28335928633940106052683, 33058295116809751266379, 56670127531157977334859, 57850719151875388638283, 61392494014027622548555, 62573085634745033851979, 66114860496897267762251, 70837226979766912975947, 75559593462636558189643, 76740185083353969493067, 77920776704071380796491, 80281959945506203403339, 81462551566223614706763, 82643143186941026010187, 85004326428375848617035, 87365509669810671223883, 89726692911245493830731, 92087876152680316437579, 94449059394115139044427, 95629651014832550347851, 99171425876984784258123, 100352017497702195561547, 103893792359854429471819, 108616158842724074685515, 132227991257072300753995, 133408582877789712057419, 136950357739941945967691, 138130949360659357271115, 141672724222811591181387, 146395090705681236395083, 151117457188550881608779, 155839823671420526822475, 160562190154290172036171, 165284556637159817249867, 170006923120029462463563, 174729289602899107677259, 179451656085768752890955, 184174022568638398104651, 207785854982986624173131, 212508221465856269386827, 217230587948725914600523, 221952954431595559814219, 226675320914465205027915, 231397687397334850241611, 236120053880204495455307, 240842420363074140669003, 245564786845943785882699, 250287153328813431096395, 255009519811683076310091, 259731886294552721523787, 283343718708900947592267, 288066085191770592805963, 292788451674640238019659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 84 (v := 1729736722234770507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 178 (v := 1182321357439646073931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 76 (v := 2362912978157057377355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 80 (v := 3543504598874468680779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 149 (v := 4724096219591879984203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 26 (v := 5904687840309291287627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 103 (v := 7085279461026702591051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 61 (v := 9446462702461525197899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 95 (v := 11807645943896347804747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 116 (v := 14168829185331170411595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 33 (v := 16530012426765993018443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 66 (v := 18891195668200815625291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 12 (v := 20071787288918226928715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 178 (v := 23613562151070460838987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 117 (v := 24794153771787872142411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 122 (v := 28335928633940106052683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 138 (v := 33058295116809751266379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 34 (v := 56670127531157977334859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 23 (v := 57850719151875388638283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 50 (v := 61392494014027622548555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 143 (v := 62573085634745033851979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 7 (v := 66114860496897267762251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 23 (v := 70837226979766912975947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 13 (v := 75559593462636558189643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 163 (v := 76740185083353969493067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 126 (v := 77920776704071380796491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 32 (v := 80281959945506203403339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 90 (v := 81462551566223614706763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 12 (v := 82643143186941026010187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 190 (v := 85004326428375848617035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 138 (v := 87365509669810671223883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 184 (v := 89726692911245493830731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 144 (v := 92087876152680316437579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 113 (v := 94449059394115139044427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 167 (v := 95629651014832550347851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 94 (v := 99171425876984784258123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 115 (v := 100352017497702195561547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 159 (v := 103893792359854429471819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 88 (v := 108616158842724074685515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 105 (v := 132227991257072300753995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 66 (v := 133408582877789712057419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 123 (v := 136950357739941945967691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 26 (v := 138130949360659357271115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 87 (v := 141672724222811591181387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 171 (v := 146395090705681236395083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 19 (v := 151117457188550881608779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 123 (v := 155839823671420526822475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 29 (v := 160562190154290172036171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 165 (v := 165284556637159817249867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 188 (v := 170006923120029462463563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 102 (v := 174729289602899107677259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 152 (v := 179451656085768752890955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 187 (v := 184174022568638398104651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 138 (v := 207785854982986624173131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 102 (v := 212508221465856269386827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 66 (v := 217230587948725914600523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 90 (v := 221952954431595559814219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 118 (v := 226675320914465205027915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 146 (v := 231397687397334850241611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 1 (v := 236120053880204495455307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 26 (v := 240842420363074140669003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 12 (v := 245564786845943785882699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 118 (v := 250287153328813431096395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 124 (v := 255009519811683076310091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 148 (v := 259731886294552721523787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 57 (v := 283343718708900947592267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 130 (v := 288066085191770592805963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 184 (v := 292788451674640238019659) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (512, [(8, 9)]), (528, [(8, 9)]), (576, [(8, 9)]), (592, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (1072, [(11, 12)]), (1136, [(11, 12)]), (1536, [(8, 9)]), (1552, [(8, 9)]), (1600, [(8, 9)]), (1616, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (2560, [(8, 9)]), (2624, [(8, 9)]), (2688, [(8, 9)]), (2752, [(8, 9)]), (3584, [(8, 9)]), (3648, [(8, 9)]), (3712, [(8, 9)]), (3776, [(8, 9)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 10), (5, 6), (6, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1729736722234770507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1729736722234770507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1729736722234770507 keys moves eq walked)
end FjordLeaf7x10
