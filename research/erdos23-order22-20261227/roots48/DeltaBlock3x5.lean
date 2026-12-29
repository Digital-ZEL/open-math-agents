import Batch001
import Batch002
import Batch013
import Batch014
import Batch019
import Batch026
import Batch029
import Batch030
import Batch037
import Batch040
import Batch047
import Batch054
import Batch055
import Batch057
import Batch063
import Batch066
import Batch071
import Batch079
import Batch081
import Batch086
import Batch090
import Batch094
import Batch095
import Batch100
import Batch102
import Batch110
import Batch111
import Batch126
import Batch127
import Batch148
import Batch153
import Batch163
import Batch171
import Batch172
import Batch174
import Batch178
import Batch183
import Batch195
import Batch199
import Batch201
import Batch202
import Batch204
import Batch211
import Batch217
import Batch218
import Batch224
import Batch225
import Batch230
import Batch242
import Batch246
import Batch254
import Batch259
import Batch261
import Batch265
import Batch270
import Batch272
import Batch275
import Batch276
import Batch278
import Batch282
import Batch297
import Batch302
import Batch303
import Batch309
import Batch310
import Batch317
import Batch319
import Batch322
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x3
def keys : List Nat := [1734179977521726539, 1182325800694933029963, 3543509042129755636811, 4724100662847166940235, 5904692283564578243659, 9446467145716812153931, 10627058766434223457355, 14168833628586457367627, 15349425249303868671051, 18891200111456102581323, 20071791732173513884747, 23613566594325747795019, 24794158215043159098443, 28335933077195393008715, 29516524697912804312139, 37780666042934683436107, 42503032525804328649803, 56670131974413264290891, 61392498457282909504587, 75559597905891845145675, 76740189526609256449099, 80281964388761490359371, 81462556009478901662795, 94449063837370426000459, 95629655458087837303883, 99171430320240071214155, 100352021940957482517579, 113338529768849006855243, 118060896251718652068939, 132227995700327587710027, 136950362183197232923723, 151117461631806168564811, 155839828114675813778507, 160562194597545458992203, 165284561080415104205899, 170006927563284749419595, 174729294046154394633291, 179451660529024039846987, 226675325357720491983947, 231397691840590137197643, 245564791289199072838731, 250287157772068718052427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 95 (v := 1734179977521726539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 187 (v := 1182325800694933029963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 88 (v := 3543509042129755636811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 160 (v := 4724100662847166940235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 35 (v := 5904692283564578243659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 71 (v := 9446467145716812153931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 161 (v := 10627058766434223457355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 124 (v := 14168833628586457367627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 152 (v := 15349425249303868671051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 71 (v := 18891200111456102581323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 15 (v := 20071791732173513884747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 183 (v := 23613566594325747795019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 120 (v := 24794158215043159098443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 131 (v := 28335933077195393008715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 28 (v := 29516524697912804312139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 157 (v := 37780666042934683436107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 169 (v := 42503032525804328649803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 36 (v := 56670131974413264290891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 51 (v := 61392498457282909504587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 22 (v := 75559597905891845145675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 169 (v := 76740189526609256449099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 41 (v := 80281964388761490359371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 96 (v := 81462556009478901662795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 118 (v := 94449063837370426000459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 170 (v := 95629655458087837303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 99 (v := 99171430320240071214155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 118 (v := 100352021940957482517579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 87 (v := 113338529768849006855243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 178 (v := 118060896251718652068939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 106 (v := 132227995700327587710027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 124 (v := 136950362183197232923723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 29 (v := 151117461631806168564811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 133 (v := 155839828114675813778507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 38 (v := 160562194597545458992203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 173 (v := 165284561080415104205899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 0 (v := 170006927563284749419595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 106 (v := 174729294046154394633291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 160 (v := 179451660529024039846987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 127 (v := 226675325357720491983947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 155 (v := 231397691840590137197643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 17 (v := 245564791289199072838731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 123 (v := 250287157772068718052427) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (304, [(11, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (1056, [(4, 5)]), (1072, [(11, 12)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1312, [(4, 5)]), (1328, [(11, 12)]), (1376, [(4, 5)]), (1392, [(11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2816, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2880, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3584, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3648, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3840, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3904, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 1734179977521726539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1734179977521726539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1734179977521726539 keys moves eq walked)
end DeltaLeaf3x3
namespace DeltaLeaf3x4
def keys : List Nat := [2310640729825150027, 4724677123599470363723, 9447043606469115577419, 18891776572208406004811, 28336509537947696432203, 37781242503686986859595, 56670708435165567714379, 75560174366644148569163, 94449640298122729423947, 113339106229601310278731, 132228572161079891133515, 151118038092558471988299, 160562771058297762415691, 170007504024037052843083, 179452236989776343270475, 188896969955515633697867, 207786435886994214552651, 226675901818472795407435, 245565367749951376262219, 264454833681429957117003, 283344299612908537971787]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 157 (v := 2310640729825150027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 25 (v := 4724677123599470363723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 122 (v := 9447043606469115577419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 111 (v := 18891776572208406004811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 175 (v := 28336509537947696432203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 17 (v := 37781242503686986859595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 52 (v := 56670708435165567714379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 70 (v := 75560174366644148569163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 141 (v := 94449640298122729423947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 122 (v := 113339106229601310278731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 109 (v := 132228572161079891133515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 89 (v := 151118038092558471988299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 87 (v := 160562771058297762415691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 40 (v := 170007504024037052843083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 10 (v := 179452236989776343270475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 14 (v := 188896969955515633697867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 154 (v := 207786435886994214552651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 175 (v := 226675901818472795407435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 40 (v := 245565367749951376262219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 136 (v := 264454833681429957117003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 60 (v := 283344299612908537971787) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (832, [(11, 12)]), (1088, [(11, 12)]), (1344, [(11, 12)]), (1600, [(11, 12)]), (1856, [(11, 12)])]
theorem walked : RowMask.check 2310640729825150027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2310640729825150027) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2310640729825150027 keys moves eq walked)
end DeltaLeaf3x4
namespace DeltaLeaf3x5
def keys : List Nat := [2887101482128573515, 1183478722199539876939, 2364070342916951180363, 4725253584351773787211, 5905845205069185090635, 7086436825786596394059, 9447620067221419000907, 10628211687938830304331, 11808803308656241607755, 18892353032960709428299, 20072944653678120731723, 21253536274395532035147, 28337085998699999855691, 29517677619417411159115, 30698269240134822462539, 37781818964439290283083, 42504185447308935496779, 56671284895917871137867, 75560750827396451992651, 76741342448113863296075, 77921934068831274599499, 80283117310266097206347, 94450216758875032847435, 95630808379592444150859, 96811400000309855454283, 113339682690353613702219, 118062049173223258915915, 132229148621832194557003, 151118614553310775411787, 153479797794745598018635, 160563347519050065839179, 162924530760484888446027, 170008080484789356266571, 172369263726224178873419, 179452813450528646693963, 181813996691963469300811, 188897546416267937121355, 207787012347746517976139, 226676478279225098830923, 229037661520659921437771, 245565944210703679685707, 247927127452138502292555, 264455410142182260540491, 283344876073660841395275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 25 (v := 2887101482128573515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 60 (v := 1183478722199539876939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 137 (v := 2364070342916951180363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 77 (v := 4725253584351773787211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 92 (v := 5905845205069185090635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 161 (v := 7086436825786596394059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 177 (v := 9447620067221419000907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 5 (v := 10628211687938830304331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 149 (v := 11808803308656241607755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 151 (v := 18892353032960709428299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 47 (v := 20072944653678120731723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 169 (v := 21253536274395532035147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 26 (v := 28337085998699999855691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 57 (v := 29517677619417411159115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 16 (v := 30698269240134822462539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 64 (v := 37781818964439290283083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 28 (v := 42504185447308935496779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 67 (v := 56671284895917871137867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 116 (v := 75560750827396451992651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 16 (v := 76741342448113863296075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 144 (v := 77921934068831274599499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 94 (v := 80283117310266097206347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 164 (v := 94450216758875032847435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 185 (v := 95630808379592444150859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 9 (v := 96811400000309855454283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 155 (v := 113339682690353613702219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 18 (v := 118062049173223258915915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 113 (v := 132229148621832194557003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 148 (v := 151118614553310775411787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 56 (v := 153479797794745598018635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 140 (v := 160563347519050065839179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 125 (v := 162924530760484888446027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 80 (v := 170008080484789356266571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 133 (v := 172369263726224178873419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 52 (v := 179452813450528646693963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 168 (v := 181813996691963469300811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 60 (v := 188897546416267937121355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 169 (v := 207787012347746517976139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 28 (v := 226676478279225098830923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 65 (v := 229037661520659921437771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 62 (v := 245565944210703679685707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 31 (v := 247927127452138502292555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 168 (v := 264455410142182260540491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 64 (v := 283344876073660841395275) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(11, 12)]), (1376, [(4, 5), (11, 12)]), (1392, [(11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 2887101482128573515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2887101482128573515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2887101482128573515 keys moves eq walked)
end DeltaLeaf3x5
