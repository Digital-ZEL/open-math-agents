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
import Batch045
import Batch047
import Batch054
import Batch055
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
import Batch095
import Batch101
import Batch102
import Batch110
import Batch111
import Batch121
import Batch126
import Batch127
import Batch132
import Batch133
import Batch148
import Batch151
import Batch153
import Batch155
import Batch162
import Batch163
import Batch171
import Batch172
import Batch178
import Batch183
import Batch211
import Batch217
import Batch218
import Batch229
import Batch230
import Batch240
import Batch242
import Batch246
import Batch250
import Batch254
import Batch258
import Batch259
import Batch261
import Batch263
import Batch264
import Batch265
import Batch270
import Batch272
import Batch275
import Batch276
import Batch281
import Batch282
import Batch288
import Batch290
import Batch297
import Batch299
import Batch302
import Batch303
import Batch310
import Batch322
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf6x4
def keys : List Nat := [1456080504729568331, 1182047701222140871755, 2362639321939552175179, 3543230942656963478603, 4723822563374374782027, 5904414184091786085451, 7085005804809197388875, 8265597425526608692299, 9446189046244019995723, 10626780666961431299147, 11807372287678842602571, 12987963908396253905995, 14168555529113665209419, 15349147149831076512843, 16529738770548487816267, 17710330391265899119691, 18890922011983310423115, 21252105253418133029963, 23613288494852955636811, 25974471736287778243659, 28335654977722600850507, 30696838219157423457355, 37780387943461891277899, 40141571184896713884747, 42502754426331536491595, 44863937667766359098443, 56669853874940472132683, 59031037116375294739531, 61392220357810117346379, 63753403599244939953227, 75559319806419052987467, 76739911427136464290891, 80281686289288698201163, 81462277910006109504587, 113338251669376214697035, 151117183532333376406603, 152297775153050787710027, 155839550015203021620299, 157020141635920432923723, 160561916498072666833995, 161742508118790078137419, 165284282980942312047691, 166464874601659723351115, 170006649463811957261387, 174729015946681602475083, 179451382429551247688779, 188896115395290538116171, 193618481878160183329867, 207785581326769118970955, 212507947809638764184651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 64 (v := 1456080504729568331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 158 (v := 1182047701222140871755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 58 (v := 2362639321939552175179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 62 (v := 3543230942656963478603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 131 (v := 4723822563374374782027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 11 (v := 5904414184091786085451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 87 (v := 7085005804809197388875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 18 (v := 8265597425526608692299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 44 (v := 9446189046244019995723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 145 (v := 10626780666961431299147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 80 (v := 11807372287678842602571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 155 (v := 12987963908396253905995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 106 (v := 14168555529113665209419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 141 (v := 15349147149831076512843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 24 (v := 16529738770548487816267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 8 (v := 17710330391265899119691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 49 (v := 18890922011983310423115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 125 (v := 21252105253418133029963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 166 (v := 23613288494852955636811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 189 (v := 25974471736287778243659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 108 (v := 28335654977722600850507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 156 (v := 30696838219157423457355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 130 (v := 37780387943461891277899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 113 (v := 40141571184896713884747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 145 (v := 42502754426331536491595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 182 (v := 44863937667766359098443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 26 (v := 56669853874940472132683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 162 (v := 59031037116375294739531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 45 (v := 61392220357810117346379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 35 (v := 63753403599244939953227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 188 (v := 75559319806419052987467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 151 (v := 76739911427136464290891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 17 (v := 80281686289288698201163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 82 (v := 81462277910006109504587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 73 (v := 113338251669376214697035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 191 (v := 151117183532333376406603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 60 (v := 152297775153050787710027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 105 (v := 155839550015203021620299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 32 (v := 157020141635920432923723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 12 (v := 160561916498072666833995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 119 (v := 161742508118790078137419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 155 (v := 165284282980942312047691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 19 (v := 166464874601659723351115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 171 (v := 170006649463811957261387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 90 (v := 174729015946681602475083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 138 (v := 179451382429551247688779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 133 (v := 188896115395290538116171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 16 (v := 193618481878160183329867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 130 (v := 207785581326769118970955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 97 (v := 212507947809638764184651) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (3, 6), (4, 6), (5, 11), (6, 12), (8, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (3072, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 12), (8, 12), (9, 12)]), (3088, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 12), (8, 12), (10, 12), (11, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 10), (9, 11), (10, 11), (11, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (7, 12), (8, 10), (9, 11), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (3, 11), (4, 11), (5, 6), (6, 12), (8, 11), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1456080504729568331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1456080504729568331) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1456080504729568331 keys moves eq walked)
end CedarLeaf6x4
namespace CedarLeaf6x5
def keys : List Nat := [1744310880881280075, 1182335931598292583499, 2362927552315703886923, 3543519173033115190347, 4724110793750526493771, 5904702414467937797195, 7085294035185349100619, 9446477276620171707467, 10627068897337583010891, 11807660518054994314315, 14168843759489816921163, 15349435380207228224587, 16530027000924639528011, 18891210242359462134859, 21252393483794284741707, 23613576725229107348555, 25974759966663929955403, 28335943208098752562251, 30697126449533575169099, 37780676173838042989643, 40141859415272865596491, 42503042656707688203339, 44864225898142510810187, 56670142105316623844427, 59031325346751446451275, 61392508588186269058123, 63753691829621091664971, 75559608036795204699211, 76740199657512616002635, 80281974519664849912907, 81462566140382261216331, 113338539899752366408779, 118060906382622011622475, 151117471762709528118347, 155839838245579173332043, 160562204728448818545739, 165284571211318463759435, 170006937694188108973131, 174729304177057754186827, 179451670659927399400523, 188896403625666689827915, 193618770108536335041611, 207785869557145270682699, 212508236040014915896395, 226675335488623851537483, 231397701971493496751179, 264454267351581013247051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 114 (v := 1744310880881280075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 10 (v := 1182335931598292583499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 95 (v := 2362927552315703886923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 101 (v := 3543519173033115190347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 178 (v := 4724110793750526493771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 48 (v := 5904702414467937797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 122 (v := 7085294035185349100619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 84 (v := 9446477276620171707467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 167 (v := 10627068897337583010891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 110 (v := 11807660518054994314315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 136 (v := 14168843759489816921163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 158 (v := 15349435380207228224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 44 (v := 16530027000924639528011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 87 (v := 18891210242359462134859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 151 (v := 21252393483794284741707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 5 (v := 23613576725229107348555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 17 (v := 25974759966663929955403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 142 (v := 28335943208098752562251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 178 (v := 30697126449533575169099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 172 (v := 37780676173838042989643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 136 (v := 40141859415272865596491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 183 (v := 42503042656707688203339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 10 (v := 44864225898142510810187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 41 (v := 56670142105316623844427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 170 (v := 59031325346751446451275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 56 (v := 61392508588186269058123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 41 (v := 63753691829621091664971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 34 (v := 75559608036795204699211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 181 (v := 76740199657512616002635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 53 (v := 80281974519664849912907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 107 (v := 81462566140382261216331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 102 (v := 113338539899752366408779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 190 (v := 118060906382622011622475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 48 (v := 151117471762709528118347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 151 (v := 155839838245579173332043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 51 (v := 160562204728448818545739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 185 (v := 165284571211318463759435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 16 (v := 170006937694188108973131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 120 (v := 174729304177057754186827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 171 (v := 179451670659927399400523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 171 (v := 188896403625666689827915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 50 (v := 193618770108536335041611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 143 (v := 207785869557145270682699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 106 (v := 212508236040014915896395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 139 (v := 226675335488623851537483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 167 (v := 231397701971493496751179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 116 (v := 264454267351581013247051) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 10), (1, 3), (2, 12), (3, 7), (4, 5), (5, 8), (6, 9), (7, 9), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1744310880881280075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1744310880881280075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1744310880881280075 keys moves eq walked)
end CedarLeaf6x5
namespace CedarLeaf6x6
def keys : List Nat := [2320771633184703563, 4724687254502829917259, 9447053737372475130955, 18891786703111765558347, 28336519668851055985739, 37781252634590346413131, 56670718566068927267915, 75560184497547508122699, 113339116360504669832267, 151118048223461831541835, 160562781189201121969227, 170007514154940412396619, 179452247120679702824011, 188896980086418993251403, 207786446017897574106187, 226675911949376154960971, 264454843812333316670539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 179 (v := 2320771633184703563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 43 (v := 4724687254502829917259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 141 (v := 9447053737372475130955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 129 (v := 18891786703111765558347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 187 (v := 28336519668851055985739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 33 (v := 37781252634590346413131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 57 (v := 56670718566068927267915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 83 (v := 75560184497547508122699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 137 (v := 113339116360504669832267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 111 (v := 151118048223461831541835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 105 (v := 160562781189201121969227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 58 (v := 170007514154940412396619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 22 (v := 179452247120679702824011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 30 (v := 188896980086418993251403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 159 (v := 207786446017897574106187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 188 (v := 226675911949376154960971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 151 (v := 264454843812333316670539) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (832, [(11, 12)]), (1088, [(11, 12)]), (1600, [(11, 12)])]
theorem walked : RowMask.check 2320771633184703563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2320771633184703563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2320771633184703563 keys moves eq walked)
end CedarLeaf6x6
namespace CedarLeaf6x7
def keys : List Nat := [2897232385488127051, 1183488853102899430475, 2364080473820310733899, 4725263715255133340747, 5905855335972544644171, 7086446956689955947595, 9447630198124778554443, 10628221818842189857867, 11808813439559601161291, 18892363163864068981835, 21253546405298891588683, 23614729646733714195531, 25975912888168536802379, 28337096129603359409227, 30698279371038182016075, 37781829095342649836619, 40143012336777472443467, 42504195578212295050315, 44865378819647117657163, 56671295026821230691403, 59032478268256053298251, 61393661509690875905099, 63754844751125698511947, 75560760958299811546187, 76741352579017222849611, 80283127441169456759883, 113339692821256973255755, 118062059304126618469451, 151118624684214134965323, 153479807925648957572171, 160563357649953425392715, 162924540891388247999563, 170008090615692715820107, 172369273857127538426955, 179452823581432006247499, 188897556547171296674891, 191258739788606119281739, 207787022478649877529675, 210148205720084700136523, 226676488410128458384459, 264455420273085620094027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 40 (v := 2897232385488127051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 75 (v := 1183488853102899430475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 152 (v := 2364080473820310733899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 92 (v := 4725263715255133340747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 107 (v := 5905855335972544644171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 176 (v := 7086446956689955947595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 189 (v := 9447630198124778554443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 12 (v := 10628221818842189857867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 161 (v := 11808813439559601161291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 164 (v := 18892363163864068981835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 181 (v := 21253546405298891588683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 32 (v := 23614729646733714195531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 35 (v := 25975912888168536802379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 35 (v := 28337096129603359409227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 23 (v := 30698279371038182016075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 76 (v := 37781829095342649836619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 172 (v := 40143012336777472443467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 40 (v := 42504195578212295050315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 37 (v := 44865378819647117657163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch148.checked 72 (v := 56671295026821230691403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 179 (v := 59032478268256053298251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 69 (v := 61393661509690875905099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 47 (v := 63754844751125698511947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 130 (v := 75560760958299811546187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 28 (v := 76741352579017222849611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 108 (v := 80283127441169456759883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 167 (v := 113339692821256973255755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 25 (v := 118062059304126618469451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 163 (v := 151118624684214134965323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 71 (v := 153479807925648957572171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 152 (v := 160563357649953425392715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 137 (v := 162924540891388247999563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 93 (v := 170008090615692715820107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 145 (v := 172369273857127538426955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 61 (v := 179452823581432006247499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 72 (v := 188897556547171296674891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 42 (v := 191258739788606119281739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 174 (v := 207787022478649877529675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 33 (v := 210148205720084700136523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 42 (v := 226676488410128458384459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 180 (v := 264455420273085620094027) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(11, 12)]), (2464, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 12), (8, 10), (9, 11), (10, 12)])]
theorem walked : RowMask.check 2897232385488127051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2897232385488127051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2897232385488127051 keys moves eq walked)
end CedarLeaf6x7
