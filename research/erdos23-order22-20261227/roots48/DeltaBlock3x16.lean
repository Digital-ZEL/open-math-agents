import Batch004
import Batch015
import Batch021
import Batch027
import Batch031
import Batch049
import Batch064
import Batch073
import Batch079
import Batch080
import Batch083
import Batch085
import Batch088
import Batch096
import Batch113
import Batch128
import Batch149
import Batch153
import Batch165
import Batch172
import Batch175
import Batch177
import Batch179
import Batch196
import Batch200
import Batch202
import Batch203
import Batch213
import Batch218
import Batch224
import Batch225
import Batch232
import Batch233
import Batch243
import Batch247
import Batch255
import Batch262
import Batch267
import Batch284
import Batch290
import Batch304
import Batch305
import Batch309
import Batch311
import Batch318
import Batch323
import Batch324
import Batch325
import Group00
import Group01
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group12
import Group14
import Group16
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group25
import Group26
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x13
def keys : List Nat := [8651709005162808395, 1189243329722574111819, 3550426571157396718667, 18898117640483743663179, 20078709261201154966603, 22439892502635977573451, 75566515434919486227531, 76747107055636897530955, 79108290297071720137803, 94455981366398067082315, 95636572987115478385739, 97997756228550300992587, 151124379160833809646667, 170013845092312390501451, 226682242886748133065803, 245571708818226713920587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 42 (v := 8651709005162808395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 64 (v := 1189243329722574111819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 58 (v := 3550426571157396718667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 118 (v := 18898117640483743663179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 172 (v := 20078709261201154966603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 154 (v := 22439892502635977573451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 63 (v := 75566515434919486227531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 138 (v := 76747107055636897530955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 17 (v := 79108290297071720137803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 168 (v := 94455981366398067082315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 46 (v := 95636572987115478385739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 13 (v := 97997756228550300992587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 149 (v := 151124379160833809646667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 40 (v := 170013845092312390501451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 157 (v := 226682242886748133065803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 55 (v := 245571708818226713920587) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (288, [(4, 5)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(4, 5)]), (368, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (512, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (768, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1056, [(4, 5)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(4, 5)]), (1136, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1312, [(4, 5)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(4, 5)]), (1392, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1536, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1792, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2816, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (3584, [(0, 7), (1, 9), (2, 11), (3, 10), (4, 9), (5, 11), (6, 12), (7, 9), (8, 11), (9, 10), (11, 12)]), (3840, [(0, 7), (3, 11), (4, 9), (5, 10), (7, 8), (9, 12), (10, 12)])]
theorem walked : RowMask.check 8651709005162808395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8651709005162808395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8651709005162808395 keys moves eq walked)
end DeltaLeaf3x13
namespace DeltaLeaf3x14
def keys : List Nat := [9228169757466231883, 18898694101236047086667, 37788160032714627941451, 75567091895671789651019, 113346023758628951360587, 151124955621586113070155, 188903887484543274779723, 226682819347500436489291, 264461751210457598198859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 66 (v := 9228169757466231883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 139 (v := 18898694101236047086667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 34 (v := 37788160032714627941451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 82 (v := 75567091895671789651019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 1 (v := 113346023758628951360587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 168 (v := 151124955621586113070155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 16 (v := 188903887484543274779723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 176 (v := 226682819347500436489291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 176 (v := 264461751210457598198859) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(768, [(11, 12)]), (1280, [(11, 12)]), (1792, [(11, 12)])]
theorem walked : RowMask.check 9228169757466231883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9228169757466231883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9228169757466231883 keys moves eq walked)
end DeltaLeaf3x14
namespace DeltaLeaf3x15
def keys : List Nat := [9516400133617943627, 1190108020851029247051, 3551291262285851853899, 4731882883003263157323, 5912474503720674460747, 8273657745155497067595, 9454249365872908371019, 10634840986590319674443, 12996024228025142281291, 14176615848742553584715, 15357207469459964888139, 17718390710894787494987, 18898982331612198798411, 20079573952329610101835, 22440757193764432708683, 23621348814481844012107, 24801940435199255315531, 27163123676634077922379, 28343715297351489225803, 29524306918068900529227, 31885490159503723136075, 37788448263090779653195, 42510814745960424866891, 56677914194569360507979, 61400280677439005721675, 75567380126047941362763, 76747971746765352666187, 79109154988200175273035, 80289746608917586576459, 81470338229634997879883, 83831521471069820486731, 94456846057526522217547, 95637437678243933520971, 97998620919678756127819, 99179212540396167431243, 100359804161113578734667, 102720987402548401341515, 113346311989005103072331, 118068678471874748286027, 132235777920483683927115, 136958144403353329140811, 151125243851962264781899, 152305835472679676085323, 154667018714114498692171, 155847610334831909995595, 157028201955549321299019, 159389385196984143905867, 160569976817701555209291, 161750568438418966512715, 164111751679853789119563, 165292343300571200422987, 166472934921288611726411, 168834118162723434333259, 188904175714919426491467, 193626542197789071705163, 226683107577876588201035, 227863699198593999504459, 230224882440028822111307, 231405474060746233414731, 232586065681463644718155, 234947248922898467325003, 264462039440833749910603]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 22 (v := 9516400133617943627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 31 (v := 1190108020851029247051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 1 (v := 3551291262285851853899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 58 (v := 4731882883003263157323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 28 (v := 5912474503720674460747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 45 (v := 8273657745155497067595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 83 (v := 9454249365872908371019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 42 (v := 10634840986590319674443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 24 (v := 12996024228025142281291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 51 (v := 14176615848742553584715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 76 (v := 15357207469459964888139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 25 (v := 17718390710894787494987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 57 (v := 18898982331612198798411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 10 (v := 20079573952329610101835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 84 (v := 22440757193764432708683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 10 (v := 23621348814481844012107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 43 (v := 24801940435199255315531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 92 (v := 27163123676634077922379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 7 (v := 28343715297351489225803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 42 (v := 29524306918068900529227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 92 (v := 31885490159503723136075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 78 (v := 37788448263090779653195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 26 (v := 42510814745960424866891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 34 (v := 56677914194569360507979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 70 (v := 61400280677439005721675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 55 (v := 75567380126047941362763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 17 (v := 76747971746765352666187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 72 (v := 79109154988200175273035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 94 (v := 80289746608917586576459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 41 (v := 81470338229634997879883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 77 (v := 83831521471069820486731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 52 (v := 94456846057526522217547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 72 (v := 95637437678243933520971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 89 (v := 97998620919678756127819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 92 (v := 99179212540396167431243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 8 (v := 100359804161113578734667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 19 (v := 102720987402548401341515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 61 (v := 113346311989005103072331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 17 (v := 118068678471874748286027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 73 (v := 132235777920483683927115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group22.checked 78 (v := 136958144403353329140811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 17 (v := 151125243851962264781899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 75 (v := 152305835472679676085323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 49 (v := 154667018714114498692171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 74 (v := 155847610334831909995595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 18 (v := 157028201955549321299019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 70 (v := 159389385196984143905867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 85 (v := 160569976817701555209291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 16 (v := 161750568438418966512715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 46 (v := 164111751679853789119563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 55 (v := 165292343300571200422987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 68 (v := 166472934921288611726411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 86 (v := 168834118162723434333259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 66 (v := 188904175714919426491467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 28 (v := 193626542197789071705163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 13 (v := 226683107577876588201035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 44 (v := 227863699198593999504459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 62 (v := 230224882440028822111307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 74 (v := 231405474060746233414731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 0 (v := 232586065681463644718155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 12 (v := 234947248922898467325003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 54 (v := 264462039440833749910603) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (160, [(4, 5)]), (224, [(4, 5)]), (288, [(4, 5)]), (352, [(4, 5)]), (416, [(4, 5)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(4, 5)]), (496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1312, [(4, 5)]), (1376, [(4, 5)]), (2080, [(4, 5)]), (2144, [(4, 5)]), (2208, [(4, 5)]), (2272, [(4, 5)]), (3104, [(4, 5)]), (3168, [(4, 5)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 9516400133617943627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9516400133617943627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9516400133617943627 keys moves eq walked)
end DeltaLeaf3x15
namespace DeltaLeaf3x16
def keys : List Nat := [9804630509769655371, 1190396251227180958795, 2370987871944592262219, 4732171113379414869067, 9454537596249060082763, 14176904079118705296459, 18899270561988350510155, 20079862182705761813579, 21260453803423173117003, 23621637044857995723851, 28344003527727640937547, 37788736493466931364939, 42511102976336576578635, 56678202424945512219723, 61400568907815157433419, 75567668356424093074507, 76748259977141504377931, 77928851597858915681355, 80290034839293738288203, 94457134287902673929291, 99179500770772319142987, 113346600219381254784075, 118068966702250899997771, 132236066150859835638859, 136958432633729480852555, 151125532082338416493643, 153486715323773239100491, 155847898565208061707339, 160570265048077706921035, 165292631530947352134731, 188904463945295578203211, 193626830428165223416907, 226683395808252739912779, 229044579049687562519627, 231405762291122385126475, 264462327671209901622347, 269184694154079546836043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 130 (v := 9804630509769655371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 105 (v := 1190396251227180958795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 85 (v := 2370987871944592262219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 183 (v := 4732171113379414869067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 100 (v := 9454537596249060082763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 117 (v := 14176904079118705296459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 183 (v := 18899270561988350510155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 2 (v := 20079862182705761813579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 34 (v := 21260453803423173117003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 48 (v := 23621637044857995723851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 61 (v := 28344003527727640937547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 93 (v := 37788736493466931364939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 92 (v := 42511102976336576578635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 14 (v := 56678202424945512219723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 146 (v := 61400568907815157433419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 136 (v := 75567668356424093074507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 167 (v := 76748259977141504377931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 79 (v := 77928851597858915681355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 157 (v := 80290034839293738288203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 190 (v := 94457134287902673929291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 51 (v := 99179500770772319142987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 37 (v := 113346600219381254784075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 157 (v := 118068966702250899997771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 162 (v := 132236066150859835638859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 160 (v := 136958432633729480852555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 38 (v := 151125532082338416493643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 4 (v := 153486715323773239100491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 122 (v := 155847898565208061707339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 97 (v := 160570265048077706921035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 22 (v := 165292631530947352134731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 74 (v := 188904463945295578203211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 187 (v := 193626830428165223416907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 37 (v := 226683395808252739912779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 121 (v := 229044579049687562519627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 106 (v := 231405762291122385126475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 15 (v := 264462327671209901622347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 168 (v := 269184694154079546836043) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1296, [(11, 12)]), (1312, [(4, 5), (11, 12)]), (1328, [(11, 12)]), (1360, [(11, 12)]), (1376, [(4, 5), (11, 12)]), (1392, [(11, 12)]), (2144, [(4, 5), (11, 12)]), (2208, [(4, 5), (11, 12)]), (2272, [(4, 5), (11, 12)]), (3168, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 9804630509769655371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9804630509769655371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9804630509769655371 keys moves eq walked)
end DeltaLeaf3x16
