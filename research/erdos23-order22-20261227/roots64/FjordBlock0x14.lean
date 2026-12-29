import Batch003
import Batch012
import Batch014
import Batch015
import Batch020
import Batch025
import Batch027
import Batch031
import Batch038
import Batch041
import Batch045
import Batch048
import Batch055
import Batch058
import Batch064
import Batch068
import Batch072
import Batch078
import Batch082
import Batch085
import Batch087
import Batch092
import Batch095
import Batch102
import Batch112
import Batch119
import Batch120
import Batch122
import Batch125
import Batch127
import Batch133
import Batch137
import Batch142
import Batch164
import Batch175
import Batch179
import Batch185
import Batch196
import Batch201
import Batch202
import Batch205
import Batch231
import Batch242
import Batch247
import Batch251
import Batch266
import Batch271
import Batch272
import Batch274
import Batch283
import Batch288
import Batch290
import Batch292
import Batch304
import Batch309
import Batch311
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x13
def keys : List Nat := [5211527065706628171, 1185803147783117931595, 2366394768500529235019, 4727578009935351841867, 7088761251370174448715, 9449944492804997055563, 10630536113522408358987, 11811127734239819662411, 14172310975674642269259, 16533494217109464876107, 18894677458544287482955, 21255860699979110089803, 23617043941413932696651, 25978227182848755303499, 28339410424283577910347, 30700593665718400517195, 37784143390022868337739, 38964735010740279641163, 40145326631457690944587, 42506509872892513551435, 44867693114327336158283, 47228876355762158765131, 49590059597196981371979, 75563075252980030047307, 77924258494414852654155, 80285441735849675261003, 82646624977284497867851, 94452541184458610902091, 96813724425893433508939, 99174907667328256115787, 101536090908763078722635, 151120938978894353466443, 153482122220329176073291, 155843305461763998680139, 158204488703198821286987, 170010404910372934321227, 172371588151807756928075, 174732771393242579534923, 177093954634677402141771, 188899870841851515176011, 191261054083286337782859, 193622237324721160389707, 195983420566155982996555, 226678802704808676885579, 229039985946243499492427, 231401169187678322099275, 233762352429113144706123]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 67 (v := 5211527065706628171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 189 (v := 1185803147783117931595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 116 (v := 2366394768500529235019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 45 (v := 4727578009935351841867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 121 (v := 7088761251370174448715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 166 (v := 9449944492804997055563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 76 (v := 10630536113522408358987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 97 (v := 11811127734239819662411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 44 (v := 14172310975674642269259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 113 (v := 16533494217109464876107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 148 (v := 18894677458544287482955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 91 (v := 21255860699979110089803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 130 (v := 23617043941413932696651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 90 (v := 25978227182848755303499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 153 (v := 28339410424283577910347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 104 (v := 30700593665718400517195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 66 (v := 37784143390022868337739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 33 (v := 38964735010740279641163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 72 (v := 40145326631457690944587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 163 (v := 42506509872892513551435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 98 (v := 44867693114327336158283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 32 (v := 47228876355762158765131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 124 (v := 49590059597196981371979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 122 (v := 75563075252980030047307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 11 (v := 77924258494414852654155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 44 (v := 80285441735849675261003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 63 (v := 82646624977284497867851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 73 (v := 94452541184458610902091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 42 (v := 96813724425893433508939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 177 (v := 99174907667328256115787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 48 (v := 101536090908763078722635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 181 (v := 151120938978894353466443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 137 (v := 153482122220329176073291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 26 (v := 155843305461763998680139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 116 (v := 158204488703198821286987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 74 (v := 170010404910372934321227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 0 (v := 172371588151807756928075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 169 (v := 174732771393242579534923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 133 (v := 177093954634677402141771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 52 (v := 188899870841851515176011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 85 (v := 191261054083286337782859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 105 (v := 193622237324721160389707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 117 (v := 195983420566155982996555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 32 (v := 226678802704808676885579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 93 (v := 229039985946243499492427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 31 (v := 231401169187678322099275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 54 (v := 233762352429113144706123) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (656, [(11, 12)]), (688, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(11, 12)]), (736, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (752, [(11, 12)]), (3328, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3360, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3392, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3424, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 5211527065706628171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5211527065706628171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5211527065706628171 keys moves eq walked)
end FjordLeaf0x13
namespace FjordLeaf0x14
def keys : List Nat := [5499757441858339915, 595795567800563991627, 1186091378159269643339, 2366682998876680946763, 2956978809235386598475, 3547274619594092250187, 4727866240311503553611, 5908457861028914857035, 7089049481746326160459, 8269641102463737463883, 9450232723181148767307, 11811415964615971374155, 14172599206050793981003, 16533782447485616587851, 18894965688920439194699, 19485261499279144846411, 21256148930355261801547, 21846444740713967453259, 23617332171790084408395, 25978515413224907015243, 28339698654659729622091, 30700881896094552228939, 37784431620399020049483, 38374727430757725701195, 40145614861833842656331, 40735910672192548308043, 42506798103268665263179, 44867981344703487870027, 47229164586138310476875, 49590347827573133083723, 75563363483356181759051, 77924546724791004365899, 151121227209270505178187, 153482410450705327785035, 155843593692140150391883, 158204776933574972998731, 170010693140749086032971, 172371876382183908639819, 174733059623618731246667, 177094242865053553853515, 188900159072227666887755, 191261342313662489494603, 193622525555097312101451, 195983708796532134708299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 74 (v := 5499757441858339915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 73 (v := 595795567800563991627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 4 (v := 1186091378159269643339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 123 (v := 2366682998876680946763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 128 (v := 2956978809235386598475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 18 (v := 3547274619594092250187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 51 (v := 4727866240311503553611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 3 (v := 5908457861028914857035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 127 (v := 7089049481746326160459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 115 (v := 8269641102463737463883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 173 (v := 9450232723181148767307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 104 (v := 11811415964615971374155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 49 (v := 14172599206050793981003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 118 (v := 16533782447485616587851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 155 (v := 18894965688920439194699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 101 (v := 19485261499279144846411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 98 (v := 21256148930355261801547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 51 (v := 21846444740713967453259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 135 (v := 23617332171790084408395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 95 (v := 25978515413224907015243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 160 (v := 28339698654659729622091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 110 (v := 30700881896094552228939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 73 (v := 37784431620399020049483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 37 (v := 38374727430757725701195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 77 (v := 40145614861833842656331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 65 (v := 40735910672192548308043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 168 (v := 42506798103268665263179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 101 (v := 44867981344703487870027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 39 (v := 47229164586138310476875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 129 (v := 49590347827573133083723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 128 (v := 75563363483356181759051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 14 (v := 77924546724791004365899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 188 (v := 151121227209270505178187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 144 (v := 153482410450705327785035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 32 (v := 155843593692140150391883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 122 (v := 158204776933574972998731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 81 (v := 170010693140749086032971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 7 (v := 172371876382183908639819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 174 (v := 174733059623618731246667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 138 (v := 177094242865053553853515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 59 (v := 188900159072227666887755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 90 (v := 191261342313662489494603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 110 (v := 193622525555097312101451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 120 (v := 195983708796532134708299) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (144, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (152, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (168, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (176, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (184, [(11, 12)]), (208, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (240, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (392, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (424, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (528, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (536, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (560, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (568, [(11, 12)]), (592, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (624, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (648, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (656, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (664, [(11, 12)]), (680, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (688, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (696, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (752, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (1088, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 12), (5, 9), (6, 11), (7, 10), (8, 11), (9, 11), (11, 12)]), (1120, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 12), (5, 9), (6, 11), (7, 10), (8, 11), (9, 11), (11, 12)]), (1280, [(0, 10), (1, 4), (2, 3), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (11, 12)]), (1312, [(0, 10), (1, 4), (2, 3), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (11, 12)]), (1344, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 12), (5, 9), (6, 11), (7, 10), (8, 11), (9, 11), (11, 12)]), (1376, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 12), (5, 9), (6, 11), (7, 10), (8, 11), (9, 11), (11, 12)]), (3072, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3104, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3136, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3168, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3328, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3360, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3392, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3424, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)])]
theorem walked : RowMask.check 5499757441858339915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5499757441858339915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5499757441858339915 keys moves eq walked)
end FjordLeaf0x14
