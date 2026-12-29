import Batch006
import Batch007
import Batch012
import Batch016
import Batch022
import Batch023
import Batch027
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch051
import Batch059
import Batch065
import Batch069
import Batch075
import Batch080
import Batch088
import Batch091
import Batch097
import Batch115
import Batch119
import Batch120
import Batch123
import Batch125
import Batch129
import Batch132
import Batch134
import Batch135
import Batch138
import Batch139
import Batch143
import Batch149
import Batch151
import Batch153
import Batch154
import Batch157
import Batch167
import Batch173
import Batch180
import Batch181
import Batch184
import Batch197
import Batch200
import Batch203
import Batch204
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch256
import Batch260
import Batch262
import Batch267
import Batch270
import Batch273
import Batch274
import Batch276
import Batch277
import Batch306
import Batch307
import Batch309
import Batch312
import Batch318
import Batch319
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf6x24
def keys : List Nat := [18758899969494025291, 609054710328199677003, 1199350520686905328715, 2379942141404316632139, 3560533762121727935563, 4741125382839139238987, 5921717003556550542411, 7102308624273961845835, 8282900244991373149259, 9463491865708784452683, 11824675107143607059531, 14185858348578429666379, 16547041590013252273227, 18908224831448074880075, 20088816452165486183499, 23630591314317720093771, 24811182935035131397195, 28352957797187365307467, 37797690762926655734859, 38387986573285361386571, 38978282383644067038283, 40158874004361478341707, 41339465625078889645131, 42520057245796300948555, 43700648866513712251979, 44881240487231123555403, 46061832107948534858827, 47242423728665946162251, 49603606970100768769099, 56687156694405236589643, 57867748315122647893067, 61409523177274881803339, 62590114797992293106763, 66131889660144527017035, 75576622625883817444427, 76757214246601228747851, 80298989108753462658123, 81479580729470873961547, 94466088557362398299211, 95646680178079809602635, 99188455040232043512907, 100369046660949454816331, 151134486351798140863563, 152315077972515552166987, 153495669593232963470411, 154676261213950374773835, 155856852834667786077259, 157037444455385197380683, 158218036076102608684107, 159398627696820019987531, 160579219317537431290955, 162940402558972253897803, 165301585800407076504651, 170023952283276721718347, 171204543903994133021771, 174746318766146366932043, 175926910386863778235467, 179468685249016012145739, 226692350077712464282699, 227872941698429875586123, 231414716560582109496395, 232595308181299520799819, 245581816009191045137483, 246762407629908456440907, 250304182492060690351179, 251484774112778101654603]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 175 (v := 18758899969494025291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 119 (v := 609054710328199677003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 82 (v := 1199350520686905328715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 156 (v := 2379942141404316632139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 170 (v := 3560533762121727935563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 46 (v := 4741125382839139238987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 148 (v := 5921717003556550542411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 167 (v := 7102308624273961845835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 184 (v := 8282900244991373149259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 184 (v := 9463491865708784452683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 176 (v := 11824675107143607059531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 38 (v := 14185858348578429666379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 35 (v := 16547041590013252273227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 3 (v := 18908224831448074880075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 71 (v := 20088816452165486183499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 148 (v := 23630591314317720093771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 49 (v := 24811182935035131397195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 53 (v := 28352957797187365307467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 76 (v := 37797690762926655734859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 78 (v := 38387986573285361386571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 114 (v := 38978282383644067038283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 148 (v := 40158874004361478341707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 159 (v := 41339465625078889645131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 112 (v := 42520057245796300948555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 61 (v := 43700648866513712251979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 48 (v := 44881240487231123555403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 77 (v := 46061832107948534858827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 169 (v := 47242423728665946162251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 84 (v := 49603606970100768769099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 89 (v := 56687156694405236589643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 70 (v := 57867748315122647893067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 180 (v := 61409523177274881803339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 171 (v := 62590114797992293106763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 33 (v := 66131889660144527017035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 100 (v := 75576622625883817444427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 82 (v := 76757214246601228747851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 166 (v := 80298989108753462658123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 62 (v := 81479580729470873961547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 141 (v := 94466088557362398299211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 84 (v := 95646680178079809602635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 115 (v := 99188455040232043512907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 169 (v := 100369046660949454816331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 54 (v := 151134486351798140863563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 13 (v := 152315077972515552166987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 105 (v := 153495669593232963470411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 66 (v := 154676261213950374773835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 85 (v := 155856852834667786077259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 124 (v := 157037444455385197380683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 10 (v := 158218036076102608684107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 21 (v := 159398627696820019987531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 78 (v := 160579219317537431290955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 49 (v := 162940402558972253897803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 75 (v := 165301585800407076504651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 61 (v := 170023952283276721718347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 25 (v := 171204543903994133021771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 43 (v := 174746318766146366932043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 39 (v := 175926910386863778235467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 166 (v := 179468685249016012145739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 177 (v := 226692350077712464282699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 2 (v := 227872941698429875586123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 35 (v := 231414716560582109496395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 191 (v := 232595308181299520799819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 62 (v := 245581816009191045137483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 12 (v := 246762407629908456440907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 181 (v := 250304182492060690351179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 41 (v := 251484774112778101654603) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (168, [(11, 12)]), (264, [(11, 12)]), (280, [(11, 12)]), (392, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (776, [(11, 12)]), (792, [(11, 12)]), (904, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 12), (5, 10), (8, 9)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 18758899969494025291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18758899969494025291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18758899969494025291 keys moves eq walked)
end EmberLeaf6x24
namespace EmberLeaf6x25
def keys : List Nat := [19047130345645737035, 1199638751063057040459, 2380230371780468343883, 4741413613215290950731, 7102596854650113557579, 9463780096084936164427, 11824963337519758771275, 14186146578954581378123, 18908513061824226591819, 23630879544693871805515, 28353246027563517019211, 37797978993302807446603, 38978570614020218750027, 40159162234737630053451, 42520345476172452660299, 44881528717607275267147, 47242711959042097873995, 49603895200476920480843, 56687444924781388301387, 61409811407651033515083, 66132177890520678728779, 75576910856259969156171, 76757502476977380459595, 80299277339129614369867, 94466376787738550010955, 99188743270608195224651, 151134774582174292575307, 153495957823609115182155, 155857141065043937789003, 158218324306478760395851, 160579507547913583002699, 162940690789348405609547, 170024240513652873430091, 174746606996522518643787, 179468973479392163857483, 226692638308088615994443, 231415004790958261208139, 245582104239567196849227, 250304470722436842062923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 191 (v := 19047130345645737035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 98 (v := 1199638751063057040459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 172 (v := 2380230371780468343883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 61 (v := 4741413613215290950731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 181 (v := 7102596854650113557579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 3 (v := 9463780096084936164427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 185 (v := 11824963337519758771275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 45 (v := 14186146578954581378123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 16 (v := 18908513061824226591819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 157 (v := 23630879544693871805515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 63 (v := 28353246027563517019211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 88 (v := 37797978993302807446603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 125 (v := 38978570614020218750027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 155 (v := 40159162234737630053451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 123 (v := 42520345476172452660299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 53 (v := 44881528717607275267147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 176 (v := 47242711959042097873995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 89 (v := 49603895200476920480843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 95 (v := 56687444924781388301387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 183 (v := 61409811407651033515083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 37 (v := 66132177890520678728779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 115 (v := 75576910856259969156171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 92 (v := 76757502476977380459595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 181 (v := 80299277339129614369867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 149 (v := 94466376787738550010955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 121 (v := 99188743270608195224651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 70 (v := 151134774582174292575307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 121 (v := 153495957823609115182155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 100 (v := 155857141065043937789003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 24 (v := 158218324306478760395851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 89 (v := 160579507547913583002699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 58 (v := 162940690789348405609547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 74 (v := 170024240513652873430091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 51 (v := 174746606996522518643787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 176 (v := 179468973479392163857483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 190 (v := 226692638308088615994443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 47 (v := 231415004790958261208139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 69 (v := 245582104239567196849227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 186 (v := 250304470722436842062923) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (3, 12), (5, 10), (8, 9)]), (272, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (784, [(11, 12)]), (848, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19047130345645737035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19047130345645737035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19047130345645737035 keys moves eq walked)
end EmberLeaf6x25
namespace EmberLeaf6x26
def keys : List Nat := [19623591097949160523, 2380806832532771767371, 4741990073967594374219, 9464356556837239587915, 14186723039706884801611, 18909089522576530015307, 23631456005446175229003, 28353822488315820442699, 37798555454055110870091, 40159738695489933476939, 42520921936924756083787, 47243288419794401297483, 56688021385533691724875, 61410387868403336938571, 66132754351272982152267, 75577487317012272579659, 80299853799881917793355, 94466953248490853434443, 99189319731360498648139, 151135351042926595998795, 155857717525796241212491, 160580084008665886426187, 165302450491535531639883, 170024816974405176853579, 174747183457274822067275, 179469549940144467280971, 226693214768840919417931, 231415581251710564631627, 245582680700319500272715, 250305047183189145486411]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 29 (v := 19623591097949160523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 10 (v := 2380806832532771767371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 86 (v := 4741990073967594374219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 29 (v := 9464356556837239587915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 62 (v := 14186723039706884801611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 37 (v := 18909089522576530015307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 174 (v := 23631456005446175229003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 85 (v := 28353822488315820442699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 114 (v := 37798555454055110870091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 179 (v := 40159738695489933476939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 145 (v := 42520921936924756083787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 5 (v := 47243288419794401297483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 104 (v := 56688021385533691724875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 189 (v := 61410387868403336938571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 48 (v := 66132754351272982152267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 142 (v := 75577487317012272579659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 11 (v := 80299853799881917793355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 158 (v := 94466953248490853434443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 129 (v := 99189319731360498648139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 99 (v := 151135351042926595998795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 125 (v := 155857717525796241212491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 113 (v := 160580084008665886426187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 96 (v := 165302450491535531639883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 95 (v := 170024816974405176853579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 68 (v := 174747183457274822067275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 4 (v := 179469549940144467280971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 24 (v := 226693214768840919417931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 68 (v := 231415581251710564631627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 78 (v := 245582680700319500272715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 1 (v := 250305047183189145486411) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (448, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 9), (5, 8), (6, 7), (7, 12), (8, 12), (10, 12), (11, 12)]), (736, [(11, 12)]), (960, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 1), (1, 6), (2, 7), (3, 6), (4, 8), (5, 9), (6, 7), (7, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19623591097949160523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19623591097949160523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19623591097949160523 keys moves eq walked)
end EmberLeaf6x26
