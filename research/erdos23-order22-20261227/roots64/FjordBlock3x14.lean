import Batch002
import Batch012
import Batch014
import Batch020
import Batch026
import Batch030
import Batch036
import Batch037
import Batch041
import Batch045
import Batch048
import Batch055
import Batch058
import Batch061
import Batch062
import Batch064
import Batch066
import Batch068
import Batch070
import Batch095
import Batch100
import Batch102
import Batch104
import Batch106
import Batch107
import Batch108
import Batch109
import Batch111
import Batch119
import Batch122
import Batch127
import Batch131
import Batch133
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch159
import Batch160
import Batch161
import Batch164
import Batch178
import Batch187
import Batch193
import Batch206
import Batch209
import Batch212
import Batch218
import Batch221
import Batch223
import Batch226
import Batch228
import Batch231
import Batch240
import Batch255
import Batch258
import Batch276
import Batch278
import Batch282
import Batch294
import Batch300
import Batch303
import Batch314
import Batch321
import Batch323
import Batch326
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x13
def keys : List Nat := [3748966730425205835, 594044777089130857547, 1184340587447836509259, 2364932208165247812683, 3545523828882659116107, 4726115449600070419531, 5316411259958776071243, 5906707070317481722955, 7087298691034893026379, 8267890311752304329803, 9448481932469715633227, 10629073553187126936651, 11809665173904538240075, 12990256794621949543499, 14170848415339360846923, 15351440036056772150347, 16532031656774183453771, 17712623277491594757195, 28337947863948296488011, 29518539484665707791435, 30699131105383119094859, 31879722726100530398283, 33060314346817941701707, 34240905967535353005131, 35421497588252764308555, 36602089208970175611979, 37782680829687586915403, 38372976640046292567115, 40143864071122409522251, 42505047312557232129099, 43095343122915937780811, 44866230553992054735947, 47227413795426877342795, 49588597036861699949643, 51949780278296522556491, 54310963519731345163339, 66116879726905458197579, 68478062968340280804427, 70839246209775103411275, 73200429451209926018123, 75561612692644748624971, 80283979175514393838667, 85006345658384039052363, 89728712141253684266059, 103895811589862619907147, 108618178072732265120843, 113340544555601910334539, 118062911038471555548235, 122785277521341200761931, 127507644004210845975627, 141674743452819781616715, 146397109935689426830411, 151119476418559072044107, 152300068039276483347531, 160564209384298362471499, 161744801005015773774923, 179453675315776943326283, 180634266936494354629707, 188898408281516233753675, 198343141247255524181067, 217232607178734105035851, 226677340144473395463243, 236122073110212685890635, 255011539041691266745419, 264456272007430557172811, 273901004973169847600203, 292790470904648428454987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 120 (v := 3748966730425205835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 55 (v := 594044777089130857547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 103 (v := 1184340587447836509259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 39 (v := 2364932208165247812683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 148 (v := 3545523828882659116107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 151 (v := 4726115449600070419531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 94 (v := 5316411259958776071243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 132 (v := 5906707070317481722955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 53 (v := 7087298691034893026379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 60 (v := 8267890311752304329803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 70 (v := 9448481932469715633227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 28 (v := 10629073553187126936651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 40 (v := 11809665173904538240075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 184 (v := 12990256794621949543499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 9 (v := 14170848415339360846923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 181 (v := 15351440036056772150347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 90 (v := 16532031656774183453771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 33 (v := 17712623277491594757195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 96 (v := 28337947863948296488011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 71 (v := 29518539484665707791435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 67 (v := 30699131105383119094859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 135 (v := 31879722726100530398283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 8 (v := 33060314346817941701707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 149 (v := 34240905967535353005131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 149 (v := 35421497588252764308555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 135 (v := 36602089208970175611979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 136 (v := 37782680829687586915403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 20 (v := 38372976640046292567115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 25 (v := 40143864071122409522251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 89 (v := 42505047312557232129099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 132 (v := 43095343122915937780811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 57 (v := 44866230553992054735947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 171 (v := 47227413795426877342795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 94 (v := 49588597036861699949643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 46 (v := 51949780278296522556491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 31 (v := 54310963519731345163339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 82 (v := 66116879726905458197579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 188 (v := 68478062968340280804427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 72 (v := 70839246209775103411275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 142 (v := 73200429451209926018123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 4 (v := 75561612692644748624971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 162 (v := 80283979175514393838667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 87 (v := 85006345658384039052363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 40 (v := 89728712141253684266059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 37 (v := 103895811589862619907147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 132 (v := 108618178072732265120843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 11 (v := 113340544555601910334539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 48 (v := 118062911038471555548235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 51 (v := 122785277521341200761931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 144 (v := 127507644004210845975627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 136 (v := 141674743452819781616715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 15 (v := 146397109935689426830411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 46 (v := 151119476418559072044107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 94 (v := 152300068039276483347531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 30 (v := 160564209384298362471499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 139 (v := 161744801005015773774923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 120 (v := 179453675315776943326283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 57 (v := 180634266936494354629707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 129 (v := 188898408281516233753675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 68 (v := 198343141247255524181067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 136 (v := 217232607178734105035851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 108 (v := 226677340144473395463243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 90 (v := 236122073110212685890635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 2 (v := 255011539041691266745419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 24 (v := 264456272007430557172811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 140 (v := 273901004973169847600203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 40 (v := 292790470904648428454987) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(1, 3), (2, 5), (3, 6), (5, 6), (7, 11), (8, 12), (9, 10), (10, 11), (11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3748966730425205835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3748966730425205835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3748966730425205835 keys moves eq walked)
end FjordLeaf3x13
namespace FjordLeaf3x14
def keys : List Nat := [4037197106576917579, 1184628817823988221003, 2365220438541399524427, 3545812059258810827851, 4726403679976222131275, 5906995300693633434699, 7087586921411044738123, 9448770162845867344971, 10629361783563278648395, 11809953404280689951819, 12990545024998101255243, 14171136645715512558667, 15351728266432923862091, 16532319887150335165515, 28338236094324448199755, 29518827715041859503179, 30699419335759270806603, 31880010956476682110027, 33060602577194093413451, 34241194197911504716875, 35421785818628916020299, 37782969060063738627147, 40144152301498561233995, 42505335542933383840843, 44866518784368206447691, 47227702025803029054539, 49588885267237851661387, 51950068508672674268235, 54311251750107496875083, 66117167957281609909323, 68478351198716432516171, 70839534440151255123019, 73200717681586077729867, 75561900923020900336715, 80284267405890545550411, 85006633888760190764107, 89729000371629835977803, 103896099820238771618891, 108618466303108416832587, 113340832785978062046283, 118063199268847707259979, 122785565751717352473675, 127507932234586997687371, 141675031683195933328459, 146397398166065578542155, 151119764648935223755851, 160564497614674514183243, 179453963546153095038027, 188898696511892385465419, 198343429477631675892811, 217232895409110256747595, 226677628374849547174987, 236122361340588837602379, 255011827272067418457163, 264456560237806708884555, 273901293203545999311947, 292790759135024580166731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 135 (v := 4037197106576917579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 117 (v := 1184628817823988221003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 52 (v := 2365220438541399524427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 162 (v := 3545812059258810827851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 163 (v := 4726403679976222131275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 143 (v := 5906995300693633434699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 65 (v := 7087586921411044738123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 84 (v := 9448770162845867344971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 38 (v := 10629361783563278648395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 52 (v := 11809953404280689951819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 2 (v := 12990545024998101255243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 16 (v := 14171136645715512558667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 186 (v := 15351728266432923862091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 97 (v := 16532319887150335165515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 109 (v := 28338236094324448199755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 79 (v := 29518827715041859503179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 77 (v := 30699419335759270806603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 142 (v := 31880010956476682110027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 15 (v := 33060602577194093413451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 153 (v := 34241194197911504716875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 155 (v := 35421785818628916020299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 147 (v := 37782969060063738627147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 33 (v := 40144152301498561233995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 97 (v := 42505335542933383840843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 64 (v := 44866518784368206447691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 181 (v := 47227702025803029054539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 102 (v := 49588885267237851661387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 52 (v := 51950068508672674268235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 37 (v := 54311251750107496875083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 90 (v := 66117167957281609909323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 1 (v := 68478351198716432516171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 78 (v := 70839534440151255123019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 147 (v := 73200717681586077729867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 16 (v := 75561900923020900336715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 171 (v := 80284267405890545550411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 97 (v := 85006633888760190764107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 44 (v := 89729000371629835977803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 46 (v := 103896099820238771618891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 136 (v := 108618466303108416832587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 19 (v := 113340832785978062046283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 54 (v := 118063199268847707259979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 56 (v := 122785565751717352473675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 148 (v := 127507932234586997687371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 141 (v := 141675031683195933328459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 20 (v := 146397398166065578542155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 61 (v := 151119764648935223755851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 44 (v := 160564497614674514183243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 133 (v := 179453963546153095038027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 140 (v := 188898696511892385465419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 78 (v := 198343429477631675892811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 144 (v := 217232895409110256747595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 119 (v := 226677628374849547174987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 100 (v := 236122361340588837602379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 11 (v := 255011827272067418457163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 31 (v := 264456560237806708884555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 145 (v := 273901293203545999311947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 45 (v := 292790759135024580166731) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(1, 4), (2, 5), (3, 6), (4, 6), (5, 6), (7, 11), (8, 12), (9, 10)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (496, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2816, [(7, 8)]), (3328, [(7, 8)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 4037197106576917579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4037197106576917579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4037197106576917579 keys moves eq walked)
end FjordLeaf3x14
