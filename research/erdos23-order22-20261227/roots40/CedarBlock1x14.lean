import Batch004
import Batch012
import Batch015
import Batch021
import Batch027
import Batch031
import Batch032
import Batch038
import Batch042
import Batch045
import Batch073
import Batch074
import Batch078
import Batch083
import Batch113
import Batch119
import Batch120
import Batch122
import Batch123
import Batch125
import Batch128
import Batch132
import Batch133
import Batch135
import Batch149
import Batch152
import Batch165
import Batch171
import Batch172
import Batch179
import Batch180
import Batch184
import Batch233
import Batch240
import Batch242
import Batch245
import Batch247
import Batch250
import Batch251
import Batch253
import Batch284
import Batch287
import Batch288
import Batch289
import Batch290
import Batch291
import Batch292
import Batch293
import Batch305
import Batch308
import Batch311
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x13
def keys : List Nat := [9539890790466520139, 599835701149172171851, 1190131511507877823563, 2370723132225289126987, 3551314752942700430411, 4731906373660111733835, 5912497994377523037259, 7093089615094934340683, 8273681235812345644107, 18899005822269047374923, 19489301632627753026635, 21260189063703869981771, 37788471753747628229707, 38378767564106333881419, 38969063374465039533131, 40149654995182450836555, 41330246615899862139979, 42510838236617273443403, 43691429857334684746827, 44872021478052096050251, 46052613098769507353675, 56677937685226209084491, 59039120926661031691339, 75567403616704789939275, 76157699427063495590987, 76747995237422201242699, 80289770099574435152971, 81470361720291846456395, 151125267342619113358411, 152305858963336524661835, 153486450584053935965259, 154667042204771347268683, 155847633825488758572107, 157028225446206169875531, 158208817066923581178955, 159389408687640992482379, 188904199205576275067979, 190084790826293686371403, 191265382447011097674827, 192445974067728508978251, 193626565688445920281675, 194807157309163331585099, 195987748929880742888523, 197168340550598154191947, 226683131068533436777547, 227863722689250848080971, 231405497551403081991243, 232586089172120493294667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 121 (v := 9539890790466520139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 92 (v := 599835701149172171851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 97 (v := 1190131511507877823563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 76 (v := 2370723132225289126987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 85 (v := 3551314752942700430411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 176 (v := 4731906373660111733835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 56 (v := 5912497994377523037259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 8 (v := 7093089615094934340683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 147 (v := 8273681235812345644107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 175 (v := 18899005822269047374923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 114 (v := 19489301632627753026635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 28 (v := 21260189063703869981771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 84 (v := 37788471753747628229707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 55 (v := 38378767564106333881419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 65 (v := 38969063374465039533131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 167 (v := 40149654995182450836555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 139 (v := 41330246615899862139979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 85 (v := 42510838236617273443403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 33 (v := 43691429857334684746827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 146 (v := 44872021478052096050251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 67 (v := 46052613098769507353675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 11 (v := 56677937685226209084491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 50 (v := 59039120926661031691339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 128 (v := 75567403616704789939275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 64 (v := 76157699427063495590987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 160 (v := 76747995237422201242699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 150 (v := 80289770099574435152971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 12 (v := 81470361720291846456395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 29 (v := 151125267342619113358411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 159 (v := 152305858963336524661835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 187 (v := 153486450584053935965259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 44 (v := 154667042204771347268683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 115 (v := 155847633825488758572107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 92 (v := 157028225446206169875531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 144 (v := 158208817066923581178955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 4 (v := 159389408687640992482379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 65 (v := 188904199205576275067979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 138 (v := 190084790826293686371403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 113 (v := 191265382447011097674827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 71 (v := 192445974067728508978251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 181 (v := 193626565688445920281675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 36 (v := 194807157309163331585099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 130 (v := 195987748929880742888523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 3 (v := 197168340550598154191947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 29 (v := 226683131068533436777547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 181 (v := 227863722689250848080971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 99 (v := 231405497551403081991243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 184 (v := 232586089172120493294667) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (296, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (776, [(11, 12)]), (808, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1048, [(11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2288, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2704, [(6, 7)]), (2720, [(6, 7)]), (2736, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2768, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2784, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9539890790466520139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9539890790466520139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9539890790466520139 keys moves eq walked)
end CedarLeaf1x13
namespace CedarLeaf1x14
def keys : List Nat := [10404581918921655371, 2371587823353744262219, 4732771064788566869067, 18899870513397502510155, 21261053754832325117003, 37789336444876083364939, 40150519686310905971787, 42511702927745728578635, 56678802376354664219723, 75568268307833245074507, 80290634790702890288203, 151126132033747568493643, 155848498516617213707339, 188905063896704730203211, 193627430379574375416907, 226683995759661891912779, 231406362242531537126475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 188 (v := 10404581918921655371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 141 (v := 2371587823353744262219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 41 (v := 4732771064788566869067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 28 (v := 18899870513397502510155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 68 (v := 21261053754832325117003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 146 (v := 37789336444876083364939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 12 (v := 40150519686310905971787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 136 (v := 42511702927745728578635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 28 (v := 56678802376354664219723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 185 (v := 75568268307833245074507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 8 (v := 80290634790702890288203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 94 (v := 151126132033747568493643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 172 (v := 155848498516617213707339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 125 (v := 188905063896704730203211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 39 (v := 193627430379574375416907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 86 (v := 226683995759661891912779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 148 (v := 231406362242531537126475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(6, 7)]), (160, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (384, [(6, 7)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(6, 7)]), (672, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (896, [(6, 7)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (1152, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(6, 7)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10404581918921655371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10404581918921655371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10404581918921655371 keys moves eq walked)
end CedarLeaf1x14
