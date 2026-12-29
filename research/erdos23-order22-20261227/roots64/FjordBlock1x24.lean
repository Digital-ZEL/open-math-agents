import Batch006
import Batch012
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch107
import Batch109
import Batch115
import Batch119
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch145
import Batch147
import Batch157
import Batch159
import Batch160
import Batch161
import Batch167
import Batch171
import Batch173
import Batch180
import Batch184
import Batch188
import Batch191
import Batch193
import Batch194
import Batch206
import Batch208
import Batch210
import Batch214
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch234
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch251
import Batch253
import Batch256
import Batch258
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch276
import Batch278
import Batch279
import Batch280
import Batch285
import Batch306
import Batch308
import Batch312
import Batch314
import Batch315
import Batch316
import Batch321
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x22
def keys : List Nat := [17871621843161482315, 1198463242560572785739, 3559646483995395392587, 4740238104712806696011, 5920829725430217999435, 8282012966865040606283, 9462604587582451909707, 10643196208299863213131, 13004379449734685819979, 14184971070452097123403, 15365562691169508426827, 17726745932604331033675, 28352070519061032764491, 29532662139778444067915, 31893845381213266674763, 33074437001930677978187, 34255028622648089281611, 37796803484800323191883, 42519169967669968405579, 47241536450539613619275, 51963902933409258832971, 66131002382018194474059, 70853368864887839687755, 76756326968474896204875, 81478693451344541418571, 86201059934214186632267, 90923426417083831845963, 105090525865692767487051, 113354667210714646611019, 118077033693584291824715, 122799400176453937038411, 127521766659323582252107, 141688866107932517893195, 151133599073671808320587, 188912530936628970030155, 264470394662543293449291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 102 (v := 17871621843161482315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 57 (v := 1198463242560572785739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 150 (v := 3559646483995395392587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 27 (v := 4740238104712806696011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 132 (v := 5920829725430217999435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 169 (v := 8282012966865040606283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 164 (v := 9462604587582451909707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 8 (v := 10643196208299863213131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 87 (v := 13004379449734685819979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 22 (v := 14184971070452097123403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 62 (v := 15365562691169508426827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 58 (v := 17726745932604331033675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 34 (v := 28352070519061032764491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 161 (v := 29532662139778444067915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 176 (v := 31893845381213266674763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 111 (v := 33074437001930677978187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 184 (v := 34255028622648089281611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 26 (v := 37796803484800323191883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 96 (v := 42519169967669968405579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 151 (v := 47241536450539613619275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 163 (v := 51963902933409258832971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 20 (v := 66131002382018194474059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 141 (v := 70853368864887839687755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 70 (v := 76756326968474896204875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 56 (v := 81478693451344541418571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 37 (v := 86201059934214186632267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 106 (v := 90923426417083831845963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 106 (v := 105090525865692767487051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 61 (v := 113354667210714646611019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 81 (v := 118077033693584291824715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 32 (v := 122799400176453937038411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 10 (v := 127521766659323582252107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 6 (v := 141688866107932517893195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 175 (v := 151133599073671808320587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 169 (v := 188912530936628970030155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 186 (v := 264470394662543293449291) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (96, [(4, 5), (9, 10)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (544, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (3072, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 17871621843161482315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17871621843161482315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17871621843161482315 keys moves eq walked)
end FjordLeaf1x22
namespace FjordLeaf1x23
def keys : List Nat := [18448082595464905803, 37797379945552626615371, 75576311808509788324939, 151134175534424111744075, 226692039260338435163211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 115 (v := 18448082595464905803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 34 (v := 37797379945552626615371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 42 (v := 75576311808509788324939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 186 (v := 151134175534424111744075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 119 (v := 226692039260338435163211) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18448082595464905803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18448082595464905803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18448082595464905803 keys moves eq walked)
end FjordLeaf1x23
namespace FjordLeaf1x24
def keys : List Nat := [18736312971616617547, 609032123330322269259, 1199327933689027920971, 2379919554406439224395, 3560511175123850527819, 4741102795841261831243, 5921694416558673134667, 7102286037276084438091, 8282877657993495741515, 9463469278710907044939, 10644060899428318348363, 11824652520145729651787, 13005244140863140955211, 14185835761580552258635, 15366427382297963562059, 16547019003015374865483, 17727610623732786168907, 28352935210189487899723, 29533526830906899203147, 30714118451624310506571, 31894710072341721809995, 33075301693059133113419, 34255893313776544416843, 35436484934493955720267, 36617076555211367023691, 37797668175928778327115, 38387963986287483978827, 40158851417363600933963, 42520034658798423540811, 44881217900233246147659, 47242401141668068754507, 49603584383102891361355, 51964767624537713968203, 54325950865972536575051, 66131867073146649609291, 68493050314581472216139, 70854233556016294822987, 73215416797451117429835, 75576600038885940036683, 76166895849244645688395, 76757191659603351340107, 80298966521755585250379, 81479558142472996553803, 85021333004625230464075, 86201924625342641767499, 89743699487494875677771, 90924291108212286981195, 103910798936103811318859, 105091390556821222622283, 108633165418973456532555, 109813757039690867835979, 113355531901843101746251, 118077898384712746959947, 122800264867582392173643, 127522631350452037387339, 141689730799060973028427, 146412097281930618242123, 151134463764800263455819, 152315055385517674759243, 153495647006235086062667, 154676238626952497366091, 155856830247669908669515, 157037421868387319972939, 158218013489104731276363, 159398605109822142579787, 160579196730539553883211, 161759788351256965186635, 162940379971974376490059, 164120971592691787793483, 165301563213409199096907, 166482154834126610400331, 167662746454844021703755, 168843338075561433007179, 179468662662018134737995, 180649254282735546041419, 181829845903452957344843, 183010437524170368648267, 184191029144887779951691, 185371620765605191255115, 186552212386322602558539, 187732804007040013861963, 226692327490714586874955, 227872919111431998178379, 231414693973584232088651, 232595285594301643392075, 236137060456453877302347, 237317652077171288605771, 240859426939323522516043, 242040018560040933819467, 255026526387932458157131, 256207118008649869460555, 259748892870802103370827, 260929484491519514674251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 162 (v := 18736312971616617547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 107 (v := 609032123330322269259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 69 (v := 1199327933689027920971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 145 (v := 2379919554406439224395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 160 (v := 3560511175123850527819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 35 (v := 4741102795841261831243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 139 (v := 5921694416558673134667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 156 (v := 7102286037276084438091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 175 (v := 8282877657993495741515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 173 (v := 9463469278710907044939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 17 (v := 10644060899428318348363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 166 (v := 11824652520145729651787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 94 (v := 13005244140863140955211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 29 (v := 14185835761580552258635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 68 (v := 15366427382297963562059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 25 (v := 16547019003015374865483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 61 (v := 17727610623732786168907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 42 (v := 28352935210189487899723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 168 (v := 29533526830906899203147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 61 (v := 30714118451624310506571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 182 (v := 31894710072341721809995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 117 (v := 33075301693059133113419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 190 (v := 34255893313776544416843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 16 (v := 35436484934493955720267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 139 (v := 36617076555211367023691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 66 (v := 37797668175928778327115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 69 (v := 38387963986287483978827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 139 (v := 40158851417363600933963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 104 (v := 42520034658798423540811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 39 (v := 44881217900233246147659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 160 (v := 47242401141668068754507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 76 (v := 49603584383102891361355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 168 (v := 51964767624537713968203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 89 (v := 54325950865972536575051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 27 (v := 66131867073146649609291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 60 (v := 68493050314581472216139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 146 (v := 70854233556016294822987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 174 (v := 73215416797451117429835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 88 (v := 75576600038885940036683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 70 (v := 76166895849244645688395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 77 (v := 76757191659603351340107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 157 (v := 80298966521755585250379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 59 (v := 81479558142472996553803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 111 (v := 85021333004625230464075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 41 (v := 86201924625342641767499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 126 (v := 89743699487494875677771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 108 (v := 90924291108212286981195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 173 (v := 103910798936103811318859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 109 (v := 105091390556821222622283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 2 (v := 108633165418973456532555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 138 (v := 109813757039690867835979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 67 (v := 113355531901843101746251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 86 (v := 118077898384712746959947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 38 (v := 122800264867582392173643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 14 (v := 127522631350452037387339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 11 (v := 141689730799060973028427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 63 (v := 146412097281930618242123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 41 (v := 151134463764800263455819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 0 (v := 152315055385517674759243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 94 (v := 153495647006235086062667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 57 (v := 154676238626952497366091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 74 (v := 155856830247669908669515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 115 (v := 157037421868387319972939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 191 (v := 158218013489104731276363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 13 (v := 159398605109822142579787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 67 (v := 160579196730539553883211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 165 (v := 161759788351256965186635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 39 (v := 162940379971974376490059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 10 (v := 164120971592691787793483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 66 (v := 165301563213409199096907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 33 (v := 166482154834126610400331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 139 (v := 167662746454844021703755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 18 (v := 168843338075561433007179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 155 (v := 179468662662018134737995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 61 (v := 180649254282735546041419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 191 (v := 181829845903452957344843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 82 (v := 183010437524170368648267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 21 (v := 184191029144887779951691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 91 (v := 185371620765605191255115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 132 (v := 186552212386322602558539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 160 (v := 187732804007040013861963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 165 (v := 226692327490714586874955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 189 (v := 227872919111431998178379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 26 (v := 231414693973584232088651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 188 (v := 232595285594301643392075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 172 (v := 236137060456453877302347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 104 (v := 237317652077171288605771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 57 (v := 240859426939323522516043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 90 (v := 242040018560040933819467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 17 (v := 255026526387932458157131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 93 (v := 256207118008649869460555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 160 (v := 259748892870802103370827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 181 (v := 260929484491519514674251) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (584, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1048, [(11, 12)]), (1096, [(11, 12)]), (1112, [(11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1544, [(11, 12)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (3328, [(7, 8)]), (3344, [(7, 8)]), (3392, [(7, 8)]), (3408, [(7, 8)])]
theorem walked : RowMask.check 18736312971616617547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18736312971616617547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18736312971616617547 keys moves eq walked)
end FjordLeaf1x24
