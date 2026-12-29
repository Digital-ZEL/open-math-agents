import Batch001
import Batch012
import Batch013
import Batch014
import Batch018
import Batch019
import Batch025
import Batch026
import Batch028
import Batch029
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
import Batch110
import Batch118
import Batch121
import Batch125
import Batch126
import Batch127
import Batch131
import Batch133
import Batch135
import Batch136
import Batch142
import Batch144
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch163
import Batch171
import Batch172
import Batch178
import Batch183
import Batch187
import Batch190
import Batch193
import Batch194
import Batch205
import Batch208
import Batch209
import Batch210
import Batch211
import Batch217
import Batch218
import Batch220
import Batch221
import Batch223
import Batch226
import Batch227
import Batch230
import Batch239
import Batch246
import Batch249
import Batch254
import Batch261
import Batch262
import Batch275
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
import Batch310
import Batch314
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
namespace FjordLeaf2x6
def keys : List Nat := [1730861516153979979, 1182322482233565283403, 3543505723668387890251, 4724097344385799193675, 5904688965103210497099, 9446463827255444407371, 10627055447972855710795, 14168830310125089621067, 15349421930842500924491, 28335929758734025262155, 29516521379451436565579, 33058296241603670475851, 34238887862321081779275, 37780662724473315689547, 42503029207342960903243, 47225395690212606116939, 51947762173082251330635, 66114861621691186971723, 70837228104560832185419, 76740186208147888702539, 81462552691017533916235, 86184919173887179129931, 90907285656756824343627, 105074385105365759984715, 109796751588235405198411, 113338526450387639108683, 118060892933257284322379, 122783259416126929536075, 127505625898996574749771, 141672725347605510390859, 146395091830475155604555, 151117458313344800818251, 155839824796214446031947, 160562191279084091245643, 165284557761953736459339, 179451657210562672100427, 184174023693432317314123, 188896390176301962527819, 193618756659171607741515, 198341123142041252955211, 203063489624910898168907, 217230589073519833809995, 221952955556389479023691, 264454253902216285946955, 269176620385085931160651, 273898986867955576374347, 278621353350825221588043, 292788452799434157229131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 90 (v := 1730861516153979979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 183 (v := 1182322482233565283403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 85 (v := 3543505723668387890251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 155 (v := 4724097344385799193675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 31 (v := 5904688965103210497099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 67 (v := 9446463827255444407371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 158 (v := 10627055447972855710795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 121 (v := 14168830310125089621067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 149 (v := 15349421930842500924491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 127 (v := 28335929758734025262155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 25 (v := 29516521379451436565579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 143 (v := 33058296241603670475851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 123 (v := 34238887862321081779275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 152 (v := 37780662724473315689547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 164 (v := 42503029207342960903243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 39 (v := 47225395690212606116939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 186 (v := 51947762173082251330635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 9 (v := 66114861621691186971723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 25 (v := 70837228104560832185419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 167 (v := 76740186208147888702539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 94 (v := 81462552691017533916235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 141 (v := 86184919173887179129931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 85 (v := 90907285656756824343627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 62 (v := 105074385105365759984715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 122 (v := 109796751588235405198411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 82 (v := 113338526450387639108683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 173 (v := 118060892933257284322379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 186 (v := 122783259416126929536075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 117 (v := 127505625898996574749771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 89 (v := 141672725347605510390859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 173 (v := 146395091830475155604555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 25 (v := 151117458313344800818251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 129 (v := 155839824796214446031947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 35 (v := 160562191279084091245643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 170 (v := 165284557761953736459339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 157 (v := 179451657210562672100427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 0 (v := 184174023693432317314123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 155 (v := 188896390176301962527819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 35 (v := 193618756659171607741515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 135 (v := 198341123142041252955211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 179 (v := 203063489624910898168907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 68 (v := 217230589073519833809995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 92 (v := 221952955556389479023691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 99 (v := 264454253902216285946955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 100 (v := 269176620385085931160651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 84 (v := 273898986867955576374347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 27 (v := 278621353350825221588043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 186 (v := 292788452799434157229131) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(2, 3), (4, 5), (9, 10)]), (96, [(2, 3), (4, 5), (9, 10)]), (112, [(11, 12)]), (160, [(2, 3), (4, 5), (9, 10)]), (176, [(11, 12)]), (224, [(2, 3), (4, 5), (9, 10)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (416, [(2, 3), (4, 5), (9, 10)]), (432, [(11, 12)]), (480, [(2, 3), (4, 5), (9, 10)]), (496, [(11, 12)]), (544, [(2, 3), (4, 5), (9, 10)]), (608, [(2, 3), (4, 5), (9, 10)]), (672, [(2, 3), (4, 5), (9, 10)]), (736, [(2, 3), (4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(2, 3), (4, 5), (9, 10)]), (992, [(2, 3), (4, 5), (9, 10)]), (1024, [(2, 3), (4, 5), (9, 10)]), (1088, [(2, 3), (4, 5), (9, 10)]), (1152, [(2, 3), (4, 5), (9, 10)]), (1216, [(2, 3), (4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(2, 3), (4, 5), (9, 10)]), (1472, [(2, 3), (4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3072, [(2, 3), (4, 5), (9, 10)]), (3136, [(2, 3), (4, 5), (9, 10)]), (3200, [(2, 3), (4, 5), (9, 10)]), (3264, [(2, 3), (4, 5), (9, 10)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3456, [(2, 3), (4, 5), (9, 10)]), (3520, [(2, 3), (4, 5), (9, 10)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 1730861516153979979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1730861516153979979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1730861516153979979 keys moves eq walked)
end FjordLeaf2x6
namespace FjordLeaf2x7
def keys : List Nat := [1874976704229835851, 592170787062935487563, 1182466597421641139275, 1772762407780346790987, 2363058218139052442699, 2953354028497758094411, 3543649838856463746123, 4133945649215169397835, 4724241459573875049547, 5314537269932580701259, 5904833080291286352971, 6495128890649992004683, 7085424701008697656395, 7675720511367403308107, 8266016321726108959819, 9446607942443520263243, 10627199563160931566667, 11807791183878342870091, 12988382804595754173515, 14168974425313165476939, 15349566046030576780363, 16530157666747988083787, 17710749287465399387211, 28336073873922101118027, 29516665494639512421451, 30697257115356923724875, 31877848736074335028299, 33058440356791746331723, 34239031977509157635147, 35419623598226568938571, 36600215218943980241995, 37780806839661391545419, 38371102650020097197131, 40141990081096214152267, 40732285891454919803979, 42503173322531036759115, 43093469132889742410827, 44864356563965859365963, 45454652374324565017675, 47225539805400681972811, 49586723046835504579659, 51947906288270327186507, 54309089529705149793355, 66115005736879262827595, 68476188978314085434443, 70837372219748908041291, 73198555461183730648139, 75559738702618553254987, 76740330323335964558411, 80282105185488198468683, 81462696806205609772107, 85004471668357843682379, 86185063289075254985803, 89726838151227488896075, 90907429771944900199499, 103893937599836424537163, 105074529220553835840587, 108616304082706069750859, 109796895703423481054283, 113338670565575714964555, 118061037048445360178251, 122783403531315005391947, 127505770014184650605643, 141672869462793586246731, 146395235945663231460427, 151117602428532876674123, 151707898238891582325835, 155839968911402521887819, 156430264721761227539531, 160562335394272167101515, 165284701877141812315211, 179451801325750747956299, 184174167808620393169995, 188896534291490038383691, 189486830101848744035403, 193618900774359683597387, 194209196584718389249099, 198341267257229328811083, 203063633740098974024779, 217230733188707909665867, 221953099671577554879563, 226675466154447200093259, 231397832637316845306955, 236120199120186490520651, 240842565603056135734347, 255009665051665071375435, 259732031534534716589131, 264454398017404361802827, 269176764500274007016523, 273899130983143652230219, 278621497466013297443915, 292788596914622233085003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 132 (v := 1874976704229835851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 20 (v := 592170787062935487563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 28 (v := 1182466597421641139275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 28 (v := 1772762407780346790987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 109 (v := 2363058218139052442699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 102 (v := 2953354028497758094411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 116 (v := 3543649838856463746123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 127 (v := 4133945649215169397835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 3 (v := 4724241459573875049547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 64 (v := 5314537269932580701259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 63 (v := 5904833080291286352971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 136 (v := 6495128890649992004683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 135 (v := 7085424701008697656395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 108 (v := 7675720511367403308107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 30 (v := 8266016321726108959819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 99 (v := 9446607942443520263243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 174 (v := 10627199563160931566667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 123 (v := 11807791183878342870091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 161 (v := 12988382804595754173515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 146 (v := 14168974425313165476939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 162 (v := 15349566046030576780363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 51 (v := 16530157666747988083787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 13 (v := 17710749287465399387211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 155 (v := 28336073873922101118027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 37 (v := 29516665494639512421451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 187 (v := 30697257115356923724875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 113 (v := 31877848736074335028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 157 (v := 33058440356791746331723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 130 (v := 34239031977509157635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 120 (v := 35419623598226568938571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 115 (v := 36600215218943980241995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 189 (v := 37780806839661391545419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 185 (v := 38371102650020097197131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 148 (v := 40141990081096214152267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 47 (v := 40732285891454919803979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 6 (v := 42503173322531036759115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 115 (v := 43093469132889742410827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 20 (v := 44864356563965859365963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 16 (v := 45454652374324565017675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 63 (v := 47225539805400681972811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 35 (v := 49586723046835504579659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 5 (v := 51947906288270327186507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 4 (v := 54309089529705149793355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 18 (v := 66115005736879262827595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 149 (v := 68476188978314085434443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 32 (v := 70837372219748908041291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 116 (v := 73198555461183730648139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 50 (v := 75559738702618553254987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 1 (v := 76740330323335964558411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 68 (v := 80282105185488198468683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 117 (v := 81462696806205609772107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 11 (v := 85004471668357843682379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 146 (v := 86185063289075254985803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 1 (v := 89726838151227488896075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 87 (v := 90907429771944900199499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 169 (v := 103893937599836424537163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 64 (v := 105074529220553835840587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 95 (v := 108616304082706069750859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 123 (v := 109796895703423481054283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 105 (v := 113338670565575714964555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 1 (v := 118061037048445360178251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 2 (v := 122783403531315005391947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 120 (v := 127505770014184650605643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 92 (v := 141672869462793586246731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 176 (v := 146395235945663231460427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 66 (v := 151117602428532876674123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 160 (v := 151707898238891582325835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 168 (v := 155839968911402521887819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 165 (v := 156430264721761227539531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 66 (v := 160562335394272167101515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 1 (v := 165284701877141812315211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 184 (v := 179451801325750747956299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 13 (v := 184174167808620393169995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 188 (v := 188896534291490038383691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 74 (v := 189486830101848744035403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 65 (v := 193618900774359683597387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 2 (v := 194209196584718389249099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 157 (v := 198341267257229328811083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 189 (v := 203063633740098974024779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 77 (v := 217230733188707909665867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 98 (v := 221953099671577554879563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 155 (v := 226675466154447200093259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 182 (v := 231397832637316845306955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 14 (v := 236120199120186490520651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 35 (v := 240842565603056135734347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 134 (v := 255009665051665071375435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 153 (v := 259732031534534716589131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 119 (v := 264454398017404361802827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 117 (v := 269176764500274007016523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 91 (v := 273899130983143652230219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 30 (v := 278621497466013297443915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 189 (v := 292788596914622233085003) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(4, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (12, [(11, 12)]), (20, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (28, [(11, 12)]), (36, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (44, [(11, 12)]), (52, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (60, [(11, 12)]), (68, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (76, [(11, 12)]), (84, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (92, [(11, 12)]), (100, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (108, [(11, 12)]), (116, [(11, 12)]), (120, [(2, 3), (4, 5), (9, 10), (11, 12)]), (124, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1028, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1044, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1092, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1108, [(0, 2), (1, 2), (2, 7), (3, 8), (4, 9), (5, 11), (6, 12), (10, 11), (11, 12)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 1874976704229835851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1874976704229835851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1874976704229835851 keys moves eq walked)
end FjordLeaf2x7
