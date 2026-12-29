import Batch004
import Batch015
import Batch021
import Batch027
import Batch031
import Batch038
import Batch041
import Batch042
import Batch045
import Batch049
import Batch058
import Batch059
import Batch073
import Batch083
import Batch113
import Batch122
import Batch128
import Batch133
import Batch165
import Batch172
import Batch175
import Batch177
import Batch179
import Batch184
import Batch185
import Batch186
import Batch196
import Batch201
import Batch213
import Batch217
import Batch218
import Batch220
import Batch233
import Batch243
import Batch247
import Batch251
import Batch255
import Batch259
import Batch284
import Batch288
import Batch290
import Batch292
import Batch305
import Batch308
import Batch309
import Batch311
import Batch312
import Batch313
import Batch324
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x12
def keys : List Nat := [9516415526780732491, 1190108036244192035915, 2370699656961603339339, 3551291277679014642763, 4731882898396425946187, 5912474519113837249611, 7093066139831248553035, 8273657760548659856459, 9454249381266071159883, 11815432622700893766731, 37788448278483942442059, 40149631519918765048907, 42510814761353587655755, 44871998002788410262603, 75567380141441104151627, 76747971762158515455051, 77928563382875926758475, 79109155003593338061899, 80289746624310749365323, 81470338245028160668747, 82650929865745571972171, 83831521486462983275595, 113346312004398265861195, 115707495245833088468043, 118068678487267911074891, 120429861728702733681739, 160569976833094717998155, 162931160074529540605003, 226683107593269750989899, 227863699213987162293323, 229044290834704573596747, 230224882455421984900171, 231405474076139396203595, 232586065696856807507019, 233766657317574218810443, 234947248938291630113867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 104 (v := 9516415526780732491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 80 (v := 1190108036244192035915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 59 (v := 2370699656961603339339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 72 (v := 3551291277679014642763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 160 (v := 4731882898396425946187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 44 (v := 5912474519113837249611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 183 (v := 7093066139831248553035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 135 (v := 8273657760548659856459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 77 (v := 9454249381266071159883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 177 (v := 11815432622700893766731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 68 (v := 37788448278483942442059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 156 (v := 40149631519918765048907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 70 (v := 42510814761353587655755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 135 (v := 44871998002788410262603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 112 (v := 75567380141441104151627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 150 (v := 76747971762158515455051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 66 (v := 77928563382875926758475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 21 (v := 79109155003593338061899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 135 (v := 80289746624310749365323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 3 (v := 81470338245028160668747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 83 (v := 82650929865745571972171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 80 (v := 83831521486462983275595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 22 (v := 113346312004398265861195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 10 (v := 115707495245833088468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 147 (v := 118068678487267911074891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 110 (v := 120429861728702733681739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 74 (v := 160569976833094717998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 165 (v := 162931160074529540605003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 13 (v := 226683107593269750989899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 171 (v := 227863699213987162293323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 108 (v := 229044290834704573596747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 186 (v := 230224882455421984900171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 85 (v := 231405474076139396203595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 176 (v := 232586065696856807507019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 58 (v := 233766657317574218810443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 104 (v := 234947248938291630113867) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (256, [(7, 8), (10, 11)]), (272, [(7, 8), (10, 11)]), (288, [(7, 8), (10, 11)]), (304, [(7, 8), (10, 11)]), (320, [(7, 8), (10, 11)]), (336, [(7, 8), (10, 11)]), (352, [(7, 8), (10, 11)]), (368, [(7, 8), (10, 11)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (1280, [(7, 8), (10, 11)]), (1296, [(7, 8), (10, 11)]), (1312, [(7, 8), (10, 11)]), (1328, [(7, 8), (10, 11)]), (1344, [(7, 8), (10, 11)]), (1360, [(7, 8), (10, 11)]), (1376, [(7, 8), (10, 11)]), (1392, [(7, 8), (10, 11)]), (2048, [(7, 8), (10, 11)]), (2064, [(7, 8), (10, 11)]), (2080, [(7, 8), (10, 11)]), (2096, [(7, 8), (10, 11)]), (2112, [(7, 8), (10, 11)]), (2128, [(7, 8), (10, 11)]), (2144, [(7, 8), (10, 11)]), (2160, [(7, 8), (10, 11)]), (2192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2256, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2272, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2288, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2560, [(7, 8), (10, 11)]), (2592, [(7, 8), (10, 11)]), (2624, [(7, 8), (10, 11)]), (2656, [(7, 8), (10, 11)]), (3584, [(0, 9), (1, 3), (2, 12), (3, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)]), (3616, [(0, 9), (1, 3), (2, 12), (3, 7), (5, 8), (6, 10), (7, 11), (8, 9), (9, 11), (10, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3680, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9516415526780732491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9516415526780732491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9516415526780732491 keys moves eq walked)
end CedarLeaf3x12
namespace CedarLeaf3x13
def keys : List Nat := [9804645902932444235, 1190396266620343747659, 2370987887337755051083, 4732171128772577657931, 7093354370207400264779, 9454537611642222871627, 11815720853077045478475, 18899270577381513299019, 21260453818816335905867, 37788736508860094153803, 40149919750294916760651, 42511102991729739367499, 44872286233164561974347, 75567668371817255863371, 76748259992534667166795, 77928851613252078470219, 80290034854686901077067, 82651218096121723683915, 94457134303295836718155, 96818317544730659325003, 113346600234774417572939, 115707783476209240179787, 118068966717644062786635, 120430149959078885393483, 151125532097731579282507, 153486715339166401889355, 155847898580601224496203, 158209081822036047103051, 160570265063470869709899, 162931448304905692316747, 188904463960688740992075, 191265647202123563598923, 193626830443558386205771, 195988013684993208812619, 226683395823645902701643, 229044579065080725308491, 231405762306515547915339, 233766945547950370522187, 264462327686603064411211, 266823510928037887018059, 269184694169472709624907, 271545877410907532231755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 131 (v := 9804645902932444235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 106 (v := 1190396266620343747659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 86 (v := 2370987887337755051083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 184 (v := 4732171128772577657931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 15 (v := 7093354370207400264779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 101 (v := 9454537611642222871627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 7 (v := 11815720853077045478475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 184 (v := 18899270577381513299019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 35 (v := 21260453818816335905867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 94 (v := 37788736508860094153803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 172 (v := 40149919750294916760651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 93 (v := 42511102991729739367499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 149 (v := 44872286233164561974347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 137 (v := 75567668371817255863371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 168 (v := 76748259992534667166795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 80 (v := 77928851613252078470219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 158 (v := 80290034854686901077067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 95 (v := 82651218096121723683915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 191 (v := 94457134303295836718155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 85 (v := 96818317544730659325003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 38 (v := 113346600234774417572939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 14 (v := 115707783476209240179787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 158 (v := 118068966717644062786635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 112 (v := 120430149959078885393483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 39 (v := 151125532097731579282507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 5 (v := 153486715339166401889355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 123 (v := 155847898580601224496203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 151 (v := 158209081822036047103051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 98 (v := 160570265063470869709899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 187 (v := 162931448304905692316747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 75 (v := 188904463960688740992075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 118 (v := 191265647202123563598923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 188 (v := 193626830443558386205771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 133 (v := 195988013684993208812619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 38 (v := 226683395823645902701643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 122 (v := 229044579065080725308491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 107 (v := 231405762306515547915339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 70 (v := 233766945547950370522187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 16 (v := 264462327686603064411211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 26 (v := 266823510928037887018059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 169 (v := 269184694169472709624907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 30 (v := 271545877410907532231755) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(11, 12)]), (272, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (304, [(11, 12)]), (320, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (336, [(11, 12)]), (352, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1296, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1360, [(11, 12)]), (1376, [(0, 8), (3, 9), (4, 11), (5, 12), (6, 7), (7, 8), (10, 11), (11, 12)]), (1392, [(11, 12)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2272, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)])]
theorem walked : RowMask.check 9804645902932444235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9804645902932444235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9804645902932444235 keys moves eq walked)
end CedarLeaf3x13
