import Batch004
import Batch005
import Batch015
import Batch021
import Batch027
import Batch032
import Batch038
import Batch042
import Batch049
import Batch055
import Batch059
import Batch064
import Batch067
import Batch068
import Batch074
import Batch080
import Batch083
import Batch085
import Batch088
import Batch091
import Batch092
import Batch096
import Batch100
import Batch102
import Batch106
import Batch108
import Batch113
import Batch122
import Batch123
import Batch128
import Batch133
import Batch137
import Batch138
import Batch142
import Batch165
import Batch166
import Batch172
import Batch179
import Batch180
import Batch184
import Batch188
import Batch191
import Batch197
import Batch200
import Batch203
import Batch204
import Batch206
import Batch208
import Batch213
import Batch218
import Batch221
import Batch233
import Batch247
import Batch255
import Batch262
import Batch284
import Batch291
import Batch294
import Batch305
import Batch311
import Batch314
import Batch324
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x23
def keys : List Nat := [10377579148129797195, 2371560820582952404043, 4732744062017775010891, 9455110544887420224587, 14177477027757065438283, 18899843510626710651979, 21261026752061533258827, 23622209993496355865675, 28344576476366001079371, 33066942959235646293067, 37789309442105291506763, 40150492683540114113611, 42511675924974936720459, 47234042407844581934155, 75568241305062453216331, 80290607787932098430027, 85012974270801743643723, 94457707236541034071115, 99180073719410679284811, 103902440202280324498507, 113347173168019614925899, 118069539650889260139595, 122791906133758905353291, 151126105030976776635467, 155848471513846421849163, 160570837996716067062859, 165293204479585712276555, 188905036893933938345035, 193627403376803583558731, 198349769859673228772427, 226683968756891100054603, 231406335239760745268299, 236128701722630390481995, 264462900619848261764171, 269185267102717906977867, 273907633585587552191563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 160 (v := 10377579148129797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 115 (v := 2371560820582952404043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 15 (v := 4732744062017775010891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 125 (v := 9455110544887420224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 131 (v := 14177477027757065438283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 9 (v := 18899843510626710651979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 49 (v := 21261026752061533258827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 60 (v := 23622209993496355865675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 75 (v := 28344576476366001079371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 65 (v := 33066942959235646293067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 121 (v := 37789309442105291506763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 190 (v := 40150492683540114113611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 114 (v := 42511675924974936720459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 154 (v := 47234042407844581934155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 161 (v := 75568241305062453216331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 179 (v := 80290607787932098430027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 5 (v := 85012974270801743643723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 11 (v := 94457707236541034071115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 60 (v := 99180073719410679284811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 110 (v := 103902440202280324498507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 56 (v := 113347173168019614925899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 171 (v := 118069539650889260139595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 137 (v := 122791906133758905353291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 67 (v := 151126105030976776635467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 146 (v := 155848471513846421849163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 122 (v := 160570837996716067062859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 34 (v := 165293204479585712276555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 101 (v := 188905036893933938345035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 17 (v := 193627403376803583558731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 135 (v := 198349769859673228772427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 62 (v := 226683968756891100054603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 127 (v := 231406335239760745268299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 127 (v := 236128701722630390481995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 33 (v := 264462900619848261764171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 180 (v := 269185267102717906977867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 162 (v := 273907633585587552191563) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 10377579148129797195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10377579148129797195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10377579148129797195 keys moves eq walked)
end FjordLeaf4x23
namespace FjordLeaf4x24
def keys : List Nat := [10954039900433220683, 1191545660617844524107, 2372137281335255827531, 3552728902052667130955, 4733320522770078434379, 5913912143487489737803, 7094503764204901041227, 9455687005639723648075, 10636278626357134951499, 11816870247074546254923, 14178053488509368861771, 15358645109226780165195, 16539236729944191468619, 18900419971379014075467, 20081011592096425378891, 21261603212813836682315, 22442194833531247985739, 23622786454248659289163, 24803378074966070592587, 25983969695683481896011, 28345152937118304502859, 29525744557835715806283, 30706336178553127109707, 33067519419987949716555, 35428702661422772323403, 37789885902857594930251, 40151069144292417537099, 42512252385727240143947, 44873435627162062750795, 47234618868596885357643, 49595802110031707964491, 75568817765814756639819, 76749409386532167943243, 80291184248684401853515, 81471775869401813156939, 85013550731554047067211, 86194142352271458370635, 94458283697293337494603, 95638875318010748798027, 99180650180162982708299, 100361241800880394011723, 103903016663032627921995, 105083608283750039225419, 113347749628771918349387, 118070116111641563563083, 122792482594511208776779, 151126681491729080058955, 155849047974598725272651, 160571414457468370486347, 165293780940338015700043, 188905613354686241768523, 193627979837555886982219, 198350346320425532195915, 226684545217643403478091, 231406911700513048691787, 236129278183382693905483, 264463477080600565187659, 269185843563470210401355, 273908210046339855615051]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 13 (v := 10954039900433220683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 144 (v := 1191545660617844524107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 158 (v := 2372137281335255827531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 104 (v := 3552728902052667130955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 53 (v := 4733320522770078434379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 70 (v := 5913912143487489737803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 44 (v := 7094503764204901041227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 161 (v := 9455687005639723648075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 144 (v := 10636278626357134951499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 40 (v := 11816870247074546254923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 153 (v := 14178053488509368861771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 41 (v := 15358645109226780165195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 177 (v := 16539236729944191468619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 41 (v := 18900419971379014075467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 21 (v := 20081011592096425378891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 82 (v := 21261603212813836682315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 171 (v := 22442194833531247985739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 84 (v := 23622786454248659289163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 23 (v := 24803378074966070592587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 152 (v := 25983969695683481896011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 100 (v := 28345152937118304502859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 129 (v := 29525744557835715806283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 175 (v := 30706336178553127109707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 75 (v := 33067519419987949716555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 182 (v := 35428702661422772323403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 161 (v := 37789885902857594930251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 23 (v := 40151069144292417537099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 148 (v := 42512252385727240143947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 165 (v := 44873435627162062750795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 181 (v := 47234618868596885357643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 190 (v := 49595802110031707964491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 5 (v := 75568817765814756639819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 190 (v := 76749409386532167943243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 18 (v := 80291184248684401853515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 16 (v := 81471775869401813156939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 14 (v := 85013550731554047067211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 6 (v := 86194142352271458370635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 30 (v := 94458283697293337494603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 56 (v := 95638875318010748798027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 74 (v := 99180650180162982708299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 159 (v := 100361241800880394011723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 116 (v := 103903016663032627921995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 96 (v := 105083608283750039225419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 80 (v := 113347749628771918349387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 186 (v := 118070116111641563563083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 144 (v := 122792482594511208776779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 109 (v := 151126681491729080058955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 183 (v := 155849047974598725272651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 155 (v := 160571414457468370486347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 55 (v := 165293780940338015700043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 137 (v := 188905613354686241768523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 48 (v := 193627979837555886982219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 159 (v := 198350346320425532195915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 96 (v := 226684545217643403478091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 157 (v := 231406911700513048691787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 136 (v := 236129278183382693905483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 53 (v := 264463477080600565187659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 191 (v := 269185843563470210401355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 167 (v := 273908210046339855615051) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (464, [(0, 8), (2, 12), (4, 9), (5, 11), (10, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 10954039900433220683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10954039900433220683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10954039900433220683 keys moves eq walked)
end FjordLeaf4x24
namespace FjordLeaf4x25
def keys : List Nat := [11530500652736644171, 9456263466392027071563, 18900996432131317498955, 28345729397870607926347, 37790462363609898353739, 47235195329349188781131, 75569394226567060063307, 85014127192306350490699, 94458860158045640918091, 103903593123784931345483, 113348326089524221772875, 122793059055263512200267, 151127257952481383482443, 160571990918220673909835, 188906189815438545192011, 198350922781177835619403, 226685121678395706901579, 236129854644134997328971, 264464053541352868611147, 273908786507092159038539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 38 (v := 11530500652736644171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 181 (v := 9456263466392027071563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 57 (v := 18900996432131317498955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 111 (v := 28345729397870607926347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 182 (v := 37790462363609898353739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 2 (v := 47235195329349188781131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 24 (v := 75569394226567060063307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 21 (v := 85014127192306350490699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 43 (v := 94458860158045640918091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 119 (v := 103903593123784931345483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 95 (v := 113348326089524221772875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 150 (v := 122793059055263512200267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 132 (v := 151127257952481383482443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 174 (v := 160571990918220673909835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 153 (v := 188906189815438545192011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 170 (v := 198350922781177835619403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 115 (v := 226685121678395706901579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 143 (v := 236129854644134997328971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 64 (v := 264464053541352868611147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 171 (v := 273908786507092159038539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (704, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 11530500652736644171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11530500652736644171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11530500652736644171 keys moves eq walked)
end FjordLeaf4x25
