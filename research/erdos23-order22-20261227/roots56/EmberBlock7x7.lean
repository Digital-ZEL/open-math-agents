import Batch001
import Batch002
import Batch012
import Batch014
import Batch026
import Batch030
import Batch036
import Batch037
import Batch045
import Batch047
import Batch054
import Batch061
import Batch063
import Batch066
import Batch070
import Batch094
import Batch095
import Batch100
import Batch104
import Batch105
import Batch107
import Batch109
import Batch111
import Batch119
import Batch125
import Batch127
import Batch131
import Batch135
import Batch136
import Batch141
import Batch144
import Batch145
import Batch146
import Batch147
import Batch156
import Batch158
import Batch159
import Batch160
import Batch161
import Batch162
import Batch163
import Batch178
import Batch187
import Batch193
import Batch205
import Batch206
import Batch209
import Batch230
import Batch240
import Batch245
import Batch254
import Batch258
import Batch261
import Batch276
import Batch278
import Batch279
import Batch282
import Batch287
import Batch289
import Batch293
import Batch294
import Batch295
import Batch296
import Batch300
import Batch303
import Batch314
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf7x6
def keys : List Nat := [2325828148664501323, 4724692311018309715019, 9447058793887954928715, 28336524725366535783499, 37781257691105826210891, 47225990656845116638283, 66115456588323697493067, 75560189554062987920459, 85004922519802278347851, 103894388451280859202635, 151118053279977311339595, 160562786245716601766987, 179452252177195182621771, 188896985142934473049163, 198341718108673763476555, 217231184040152344331339, 226675917005891634758731, 236120649971630925186123, 255010115903109506040907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 183 (v := 2325828148664501323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 47 (v := 4724692311018309715019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 145 (v := 9447058793887954928715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 189 (v := 28336524725366535783499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 37 (v := 37781257691105826210891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 91 (v := 47225990656845116638283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 34 (v := 66115456588323697493067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 87 (v := 75560189554062987920459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 30 (v := 85004922519802278347851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 184 (v := 103894388451280859202635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 115 (v := 151118053279977311339595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 109 (v := 160562786245716601766987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 24 (v := 179452252177195182621771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 34 (v := 188896985142934473049163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 183 (v := 198341718108673763476555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 91 (v := 217231184040152344331339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 0 (v := 226675917005891634758731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 33 (v := 236120649971630925186123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 149 (v := 255010115903109506040907) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1088, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 2325828148664501323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2325828148664501323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2325828148664501323 keys moves eq walked)
end EmberLeaf7x6
namespace EmberLeaf7x7
def keys : List Nat := [2614058524816213067, 592909868883521864779, 1183205679242227516491, 3544388920677050123339, 4724980541394461426763, 5315276351753167078475, 5905572162111872730187, 8266755403546695337035, 9447347024264106640459, 10627938644981517943883, 12989121886416340550731, 14169713507133751854155, 15350305127851163157579, 17711488369285985764427, 28336812955742687495243, 29517404576460098798667, 31878587817894921405515, 33059179438612332708939, 34239771059329744012363, 36600954300764566619211, 37781545921481977922635, 38371841731840683574347, 38962137542199389226059, 41323320783634211832907, 42503912404351623136331, 43684504025069034439755, 46045687266503857046603, 47226278887221268350027, 48406870507938679653451, 50768053749373502260299, 51948645370090913563723, 53129236990808324867147, 55490420232243147473995, 66115744818699849204811, 67296336439417260508235, 69657519680852083115083, 70838111301569494418507, 72018702922286905721931, 74379886163721728328779, 75560477784439139632203, 80282844267308784845899, 85005210750178430059595, 89727577233048075273291, 103894676681657010914379, 108617043164526656128075, 151118341510353463051339, 152298933131070874354763, 154660116372505696961611, 160563074476092753478731, 161743666096810164782155, 164104849338244987389003, 179452540407571334333515, 180633132028288745636939, 182994315269723568243787, 188897273373310624760907, 190077864994028036064331, 192439048235462858671179, 198342006339049915188299, 199522597959767326491723, 201883781201202149098571, 217231472270528496043083, 218412063891245907346507, 226676205236267786470475, 236120938202007076897867, 255010404133485657752651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 11 (v := 2614058524816213067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 38 (v := 592909868883521864779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 46 (v := 1183205679242227516491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 131 (v := 3544388920677050123339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 64 (v := 4724980541394461426763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 81 (v := 5315276351753167078475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 79 (v := 5905572162111872730187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 43 (v := 8266755403546695337035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 165 (v := 9447347024264106640459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 188 (v := 10627938644981517943883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 172 (v := 12989121886416340550731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 163 (v := 14169713507133751854155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 173 (v := 15350305127851163157579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 22 (v := 17711488369285985764427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 15 (v := 28336812955742687495243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 49 (v := 29517404576460098798667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 123 (v := 31878587817894921405515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 174 (v := 33059179438612332708939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 141 (v := 34239771059329744012363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 124 (v := 36600954300764566619211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 53 (v := 37781545921481977922635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 7 (v := 38371841731840683574347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 189 (v := 38962137542199389226059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 112 (v := 41323320783634211832907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 18 (v := 42503912404351623136331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 191 (v := 43684504025069034439755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 52 (v := 46045687266503857046603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 105 (v := 47226278887221268350027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 59 (v := 48406870507938679653451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 87 (v := 50768053749373502260299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 19 (v := 51948645370090913563723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 122 (v := 53129236990808324867147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 163 (v := 55490420232243147473995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 44 (v := 66115744818699849204811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 75 (v := 67296336439417260508235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 157 (v := 69657519680852083115083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 48 (v := 70838111301569494418507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 68 (v := 72018702922286905721931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 25 (v := 74379886163721728328779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 103 (v := 75560477784439139632203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 81 (v := 80282844267308784845899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 38 (v := 85005210750178430059595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 14 (v := 89727577233048075273291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 0 (v := 103894676681657010914379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 108 (v := 108617043164526656128075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 135 (v := 151118341510353463051339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 86 (v := 152298933131070874354763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 5 (v := 154660116372505696961611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 129 (v := 160563074476092753478731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 134 (v := 161743666096810164782155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 1 (v := 164104849338244987389003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 42 (v := 179452540407571334333515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 52 (v := 180633132028288745636939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 79 (v := 182994315269723568243787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 50 (v := 188897273373310624760907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 113 (v := 190077864994028036064331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 62 (v := 192439048235462858671179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 5 (v := 198342006339049915188299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 146 (v := 199522597959767326491723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 112 (v := 201883781201202149098571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 101 (v := 217231472270528496043083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 186 (v := 218412063891245907346507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 15 (v := 226676205236267786470475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 41 (v := 236120938202007076897867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 157 (v := 255010404133485657752651) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5)]), (40, [(11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (96, [(4, 5)]), (104, [(11, 12)]), (120, [(11, 12)]), (160, [(4, 5)]), (224, [(4, 5)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5)]), (480, [(4, 5)]), (536, [(11, 12)]), (544, [(4, 5)]), (552, [(11, 12)]), (568, [(11, 12)]), (584, [(11, 12)]), (600, [(11, 12)]), (608, [(4, 5)]), (616, [(11, 12)]), (632, [(11, 12)]), (672, [(4, 5)]), (736, [(4, 5)]), (768, [(7, 8)]), (784, [(7, 8)]), (800, [(7, 8)]), (816, [(7, 8)]), (832, [(7, 8)]), (848, [(7, 8)]), (864, [(7, 8)]), (880, [(7, 8)]), (928, [(4, 5)]), (992, [(4, 5)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (2080, [(4, 5)]), (2208, [(4, 5)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2464, [(4, 5)]), (2592, [(4, 5)]), (2720, [(4, 5)]), (2816, [(7, 8)]), (2832, [(7, 8)]), (2848, [(7, 8)]), (2864, [(7, 8)]), (2976, [(4, 5)]), (2992, [(0, 12), (1, 7), (2, 8), (3, 9), (6, 11), (10, 12)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 2614058524816213067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2614058524816213067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2614058524816213067 keys moves eq walked)
end EmberLeaf7x7
