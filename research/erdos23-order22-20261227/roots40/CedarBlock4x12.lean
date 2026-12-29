import Batch004
import Batch015
import Batch021
import Batch031
import Batch032
import Batch041
import Batch049
import Batch058
import Batch064
import Batch068
import Batch073
import Batch074
import Batch079
import Batch082
import Batch083
import Batch088
import Batch092
import Batch096
import Batch102
import Batch112
import Batch113
import Batch128
import Batch137
import Batch145
import Batch165
import Batch175
import Batch179
import Batch185
import Batch187
import Batch191
import Batch193
import Batch194
import Batch196
import Batch197
import Batch201
import Batch203
import Batch205
import Batch206
import Batch208
import Batch212
import Batch213
import Batch218
import Batch221
import Batch223
import Batch232
import Batch233
import Batch240
import Batch242
import Batch247
import Batch251
import Batch255
import Batch259
import Batch262
import Batch263
import Batch267
import Batch283
import Batch284
import Batch290
import Batch291
import Batch294
import Batch297
import Batch304
import Batch305
import Batch309
import Batch311
import Batch313
import Batch314
import Batch315
import Batch316
import Batch318
import Batch323
import Batch324
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf4x9
def keys : List Nat := [8071316399312012363, 2369254557834134619211, 4730437799268957226059, 7091621040703779832907, 18897537247877892867147, 21258720489312715473995, 37787003179356473721931, 42509369662226118935627, 75565935042313635431499, 77927118283748458038347, 80288301525183280645195, 82649484766618103252043, 94455400973792216286283, 96816584215227038893131, 113344866905270797141067, 118067233388140442354763, 151123798768227958850635, 170013264699706539705419, 188902730631185120560203, 226681662494142282269771, 245571128425620863124555, 264460594357099443979339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 10 (v := 8071316399312012363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 18 (v := 2369254557834134619211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 141 (v := 4730437799268957226059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 162 (v := 7091621040703779832907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 87 (v := 18897537247877892867147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 176 (v := 21258720489312715473995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 185 (v := 37787003179356473721931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 53 (v := 42509369662226118935627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 42 (v := 75565935042313635431499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 47 (v := 77927118283748458038347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 122 (v := 80288301525183280645195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 77 (v := 82649484766618103252043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 152 (v := 94455400973792216286283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 64 (v := 96816584215227038893131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 166 (v := 113344866905270797141067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 134 (v := 118067233388140442354763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 121 (v := 151123798768227958850635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 12 (v := 170013264699706539705419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 169 (v := 188902730631185120560203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 137 (v := 226681662494142282269771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 39 (v := 245571128425620863124555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 153 (v := 264460594357099443979339) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(128, [(3, 4), (6, 7)]), (160, [(3, 4), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(3, 4), (6, 7)]), (416, [(3, 4), (6, 7)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (640, [(3, 4), (6, 7)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(3, 4), (6, 7)]), (1184, [(3, 4), (6, 7)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1408, [(3, 4), (6, 7)]), (1440, [(3, 4), (6, 7)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)]), (1664, [(3, 4), (6, 7)]), (1728, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 8071316399312012363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8071316399312012363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8071316399312012363 keys moves eq walked)
end CedarLeaf4x9
namespace CedarLeaf4x10
def keys : List Nat := [9224237903918859339, 18898690169382499714123, 37788156100861080568907, 75567087963818242278475, 113346019826775403988043, 151124951689732565697611, 188903883552689727407179, 226682815415646889116747, 264461747278604050826315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 60 (v := 9224237903918859339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 134 (v := 18898690169382499714123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 28 (v := 37788156100861080568907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 77 (v := 75567087963818242278475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 188 (v := 113346019826775403988043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 162 (v := 151124951689732565697611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 10 (v := 188903883552689727407179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 171 (v := 226682815415646889116747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 171 (v := 264461747278604050826315) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9224237903918859339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9224237903918859339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9224237903918859339 keys moves eq walked)
end CedarLeaf4x10
namespace CedarLeaf4x11
def keys : List Nat := [9512468280070571083, 1190104088997481874507, 2370695709714893177931, 4731878951149715784779, 7093062192584538391627, 9454245434019360998475, 11815428675454183605323, 14176611916889006212171, 16537795158323828819019, 18898978399758651425867, 20079570020476062729291, 21260161641193474032715, 23621344882628296639563, 25982528124063119246411, 28343711365497941853259, 30704894606932764460107, 37788444331237232280651, 42510810814106877494347, 47233177296976522708043, 51955543779846167921739, 75567376194194393990219, 77928559435629216597067, 80289742677064039203915, 82650925918498861810763, 85012109159933684417611, 87373292401368507024459, 89734475642803329631307, 92095658884238152238155, 94456842125672974845003, 96818025367107797451851, 99179208608542620058699, 101540391849977442665547, 103901575091412265272395, 106262758332847087879243, 113346308057151555699787, 118068674540021200913483, 122791041022890846127179, 127513407505760491340875, 151125239920108717409355, 152305831540826128712779, 153486423161543540016203, 155847606402978362623051, 158208789644413185229899, 160569972885848007836747, 162931156127282830443595, 165292339368717653050443, 167653522610152475657291, 188904171783065879118923, 193626538265935524332619, 198348904748805169546315, 203071271231674814760011, 226683103646023040828491, 229044286887457863435339, 231405470128892686042187, 233766653370327508649035, 236127836611762331255883, 238489019853197153862731, 240850203094631976469579, 243211386336066799076427, 264462035508980202538059, 273906768474719492965451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 102 (v := 9512468280070571083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 78 (v := 1190104088997481874507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 57 (v := 2370695709714893177931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 158 (v := 4731878951149715784779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 181 (v := 7093062192584538391627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 75 (v := 9454245434019360998475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 175 (v := 11815428675454183605323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 104 (v := 14176611916889006212171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 148 (v := 16537795158323828819019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 162 (v := 18898978399758651425867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 179 (v := 20079570020476062729291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 17 (v := 21260161641193474032715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 32 (v := 23621344882628296639563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 133 (v := 25982528124063119246411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 46 (v := 28343711365497941853259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 147 (v := 30704894606932764460107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 66 (v := 37788444331237232280651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 68 (v := 42510810814106877494347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 116 (v := 47233177296976522708043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 93 (v := 51955543779846167921739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 110 (v := 75567376194194393990219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 65 (v := 77928559435629216597067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 133 (v := 80289742677064039203915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 82 (v := 82650925918498861810763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 179 (v := 85012109159933684417611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 180 (v := 87373292401368507024459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 78 (v := 89734475642803329631307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 161 (v := 92095658884238152238155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 174 (v := 94456842125672974845003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 76 (v := 96818025367107797451851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 38 (v := 99179208608542620058699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 55 (v := 101540391849977442665547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 100 (v := 103901575091412265272395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 176 (v := 106262758332847087879243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 20 (v := 113346308057151555699787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 145 (v := 118068674540021200913483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 123 (v := 122791041022890846127179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 173 (v := 127513407505760491340875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 11 (v := 151125239920108717409355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 141 (v := 152305831540826128712779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 169 (v := 153486423161543540016203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 98 (v := 155847606402978362623051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 126 (v := 158208789644413185229899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 72 (v := 160569972885848007836747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 163 (v := 162931156127282830443595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 9 (v := 165292339368717653050443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 119 (v := 167653522610152475657291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 48 (v := 188904171783065879118923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 166 (v := 193626538265935524332619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 97 (v := 198348904748805169546315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 4 (v := 203071271231674814760011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 11 (v := 226683103646023040828491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 107 (v := 229044286887457863435339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 83 (v := 231405470128892686042187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 57 (v := 233766653370327508649035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 109 (v := 236127836611762331255883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 139 (v := 238489019853197153862731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 43 (v := 240850203094631976469579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 107 (v := 243211386336066799076427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 3 (v := 264462035508980202538059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 150 (v := 273906768474719492965451) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(3, 4), (6, 7), (11, 12)]), (80, [(3, 4), (6, 7), (11, 12)]), (112, [(3, 4), (6, 7), (11, 12)]), (304, [(3, 4), (6, 7), (11, 12)]), (336, [(3, 4), (6, 7), (11, 12)]), (368, [(3, 4), (6, 7), (11, 12)]), (448, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (480, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (1472, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (1504, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (2096, [(3, 4), (6, 7), (11, 12)]), (2128, [(3, 4), (6, 7), (11, 12)]), (2160, [(3, 4), (6, 7), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3776, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9512468280070571083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9512468280070571083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9512468280070571083 keys moves eq walked)
end CedarLeaf4x11
namespace CedarLeaf4x12
def keys : List Nat := [10377159408525706315, 2371560400843348313163, 4732743642278170920011, 14177476608017461347403, 18899843090887106561099, 21261026332321929167947, 23622209573756751774795, 37789309022365687415883, 42511675505235332629579, 51956408470974623056971, 75568240885322849125451, 77929424126757671732299, 80290607368192494339147, 89735340333931784766539, 94457706816801429980235, 99180073299671075193931, 113347172748280010835019, 118069539231149656048715, 127514272196888946476107, 151126104611237172544587, 155848471094106817758283, 165293204059846108185675, 188905036474194334254155, 193627402957063979467851, 203072135922803269895243, 226683968337151495963723, 231406334820021141177419, 240851067785760431604811, 264462900200108657673291, 269185266682978302886987, 278629999648717593314379]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 158 (v := 10377159408525706315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 113 (v := 2371560400843348313163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 13 (v := 4732743642278170920011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 130 (v := 14177476608017461347403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 7 (v := 18899843090887106561099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 47 (v := 21261026332321929167947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 58 (v := 23622209573756751774795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 119 (v := 37789309022365687415883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 112 (v := 42511675505235332629579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 104 (v := 51956408470974623056971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 160 (v := 75568240885322849125451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 88 (v := 77929424126757671732299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 178 (v := 80290607368192494339147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 85 (v := 89735340333931784766539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 10 (v := 94457706816801429980235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 59 (v := 99180073299671075193931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 54 (v := 113347172748280010835019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 170 (v := 118069539231149656048715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 176 (v := 127514272196888946476107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 65 (v := 151126104611237172544587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 144 (v := 155848471094106817758283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 33 (v := 165293204059846108185675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 99 (v := 188905036474194334254155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 15 (v := 193627402957063979467851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 15 (v := 203072135922803269895243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 61 (v := 226683968337151495963723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 126 (v := 231406334820021141177419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 48 (v := 240851067785760431604811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 31 (v := 264462900200108657673291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 179 (v := 269185266682978302886987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 38 (v := 278629999648717593314379) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(3, 4), (6, 7)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(3, 4), (6, 7)]), (416, [(11, 12)]), (448, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (480, [(11, 12)]), (640, [(3, 4), (6, 7)]), (1120, [(11, 12)]), (1152, [(3, 4), (6, 7)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (1408, [(3, 4), (6, 7)]), (1440, [(11, 12)]), (1472, [(0, 8), (3, 12), (4, 9), (5, 11), (9, 12), (10, 12)]), (1504, [(11, 12)]), (1664, [(3, 4), (6, 7)]), (2176, [(3, 4), (6, 7)]), (2688, [(3, 4), (6, 7)]), (3200, [(3, 4), (6, 7)]), (3712, [(3, 4), (6, 7)])]
theorem walked : RowMask.check 10377159408525706315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10377159408525706315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10377159408525706315 keys moves eq walked)
end CedarLeaf4x12
