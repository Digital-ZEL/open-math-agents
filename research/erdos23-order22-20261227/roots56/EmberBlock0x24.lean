import Batch005
import Batch006
import Batch012
import Batch015
import Batch016
import Batch022
import Batch027
import Batch032
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch059
import Batch064
import Batch065
import Batch068
import Batch069
import Batch074
import Batch075
import Batch080
import Batch088
import Batch091
import Batch096
import Batch097
import Batch114
import Batch115
import Batch119
import Batch120
import Batch123
import Batch125
import Batch128
import Batch129
import Batch132
import Batch133
import Batch134
import Batch135
import Batch138
import Batch143
import Batch166
import Batch167
import Batch173
import Batch180
import Batch184
import Batch197
import Batch200
import Batch203
import Batch204
import Batch233
import Batch234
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
import Batch284
import Batch285
import Batch288
import Batch294
import Batch295
import Batch296
import Batch305
import Batch306
import Batch309
import Batch312
import Batch313
import Batch318
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group08
import Group09
import Group10
import Group12
import Group13
import Group14
import Group15
import Group17
import Group18
import Group19
import Group20
import Group21
import Group23
import Group24
import Group25
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x19
def keys : List Nat := [11553158295326229579, 4733919641164971443275, 9456286124034616656971, 18901019089773907084363, 23623385572643552298059, 28345752055513197511755, 37790485021252487939147, 42512851504122133152843, 47235217986991778366539, 75569416884209649648715, 80291783367079294862411, 94458882815688230503499, 151127280610123973067851, 160572013575863263495243, 188906212473081134777419, 198350945438820425204811, 226685144336038296486987]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 67 (v := 11553158295326229579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 93 (v := 4733919641164971443275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 15 (v := 9456286124034616656971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 75 (v := 18901019089773907084363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 100 (v := 23623385572643552298059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 125 (v := 28345752055513197511755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 17 (v := 37790485021252487939147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 181 (v := 42512851504122133152843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 21 (v := 47235217986991778366539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 48 (v := 75569416884209649648715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 51 (v := 80291783367079294862411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 55 (v := 94458882815688230503499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 161 (v := 151127280610123973067851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 7 (v := 160572013575863263495243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 180 (v := 188906212473081134777419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 189 (v := 198350945438820425204811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 139 (v := 226685144336038296486987) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 11553158295326229579 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11553158295326229579) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11553158295326229579 keys moves eq walked)
end EmberLeaf0x19
namespace EmberLeaf0x20
def keys : List Nat := [12129619047629653067, 1192721239765040956491, 2373312860482452259915, 4734496101917274866763, 5915087722634686170187, 7095679343352097473611, 9456862584786920080459, 11818045826221742687307, 14179229067656565294155, 16540412309091387901003, 18901595550526210507851, 20082187171243621811275, 23623962033395855721547, 24804553654113267024971, 28346328516265500935243, 37791061482004791362635, 38971653102722202666059, 40152244723439613969483, 42513427964874436576331, 43694019585591847879755, 44874611206309259183179, 47235794447744081790027, 49596977689178904396875, 75569993344961953072203, 76750584965679364375627, 80292359827831598285899, 81472951448549009589323, 94459459276440533926987, 95640050897157945230411, 99181825759310179140683, 151127857070876276491339, 153489040312311099098187, 160572590036615566918731, 162933773278050389525579, 188906788933833438200907, 191267972175268260807755, 198351521899572728628299, 200712705141007551235147, 226685720796790599910475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 90 (v := 12129619047629653067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 182 (v := 1192721239765040956491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 4 (v := 2373312860482452259915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 109 (v := 4734496101917274866763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 98 (v := 5915087722634686170187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 73 (v := 7095679343352097473611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 36 (v := 9456862584786920080459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 74 (v := 11818045826221742687307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 169 (v := 14179229067656565294155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 188 (v := 16540412309091387901003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 90 (v := 18901595550526210507851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 43 (v := 20082187171243621811275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 107 (v := 23623962033395855721547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 36 (v := 24804553654113267024971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 137 (v := 28346328516265500935243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 38 (v := 37791061482004791362635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 94 (v := 38971653102722202666059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 44 (v := 40152244723439613969483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 4 (v := 42513427964874436576331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 49 (v := 43694019585591847879755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 179 (v := 44874611206309259183179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 37 (v := 47235794447744081790027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 15 (v := 49596977689178904396875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 70 (v := 75569993344961953072203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 29 (v := 76750584965679364375627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 66 (v := 80292359827831598285899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 40 (v := 81472951448549009589323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 68 (v := 94459459276440533926987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 69 (v := 95640050897157945230411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 87 (v := 99181825759310179140683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 184 (v := 151127857070876276491339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 50 (v := 153489040312311099098187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 28 (v := 160572590036615566918731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 33 (v := 162933773278050389525579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 9 (v := 188906788933833438200907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 144 (v := 191267972175268260807755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 13 (v := 198351521899572728628299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 78 (v := 200712705141007551235147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 161 (v := 226685720796790599910475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 6), (4, 12), (5, 11), (10, 12)]), (736, [(0, 6), (4, 12), (5, 11), (10, 12)]), (1360, [(11, 12)])]
theorem walked : RowMask.check 12129619047629653067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12129619047629653067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12129619047629653067 keys moves eq walked)
end EmberLeaf0x20
namespace EmberLeaf0x21
def keys : List Nat := [13859001304539923531, 18903324932783120778315, 37792790864261701633099, 75571722727218863342667, 94461188658697444197451, 151129586453133186761803, 188908518316090348471371, 226687450179047510180939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 170 (v := 13859001304539923531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 132 (v := 18903324932783120778315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 107 (v := 37792790864261701633099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 131 (v := 75571722727218863342667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 99 (v := 94461188658697444197451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 65 (v := 151129586453133186761803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 73 (v := 188908518316090348471371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 29 (v := 226687450179047510180939) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13859001304539923531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13859001304539923531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13859001304539923531 keys moves eq walked)
end EmberLeaf0x21
namespace EmberLeaf0x22
def keys : List Nat := [14147231680691635275, 604443042039397286987, 1194738852398102938699, 2375330473115514242123, 3555922093832925545547, 4736513714550336848971, 5917105335267748152395, 7097696955985159455819, 8278288576702570759243, 18903613163159272490059, 19493908973517978141771, 20084204783876683793483, 23625979646028917703755, 24806571266746329007179, 37793079094637853344843, 38383374904996558996555, 38973670715355264648267, 40154262336072675951691, 41334853956790087255115, 42515445577507498558539, 43696037198224909861963, 44876628818942321165387, 46057220439659732468811, 75572010957595015054411, 76752602578312426357835, 80294377440464660268107, 81474969061182071571531, 94461476889073595909195, 95642068509791007212619, 99183843371943241122891, 100364434992660652426315, 151129874683509338473547, 152310466304226749776971, 153491057924944161080395, 154671649545661572383819, 155852241166378983687243, 157032832787096394990667, 158213424407813806294091, 159394016028531217597515, 188908806546466500183115, 190089398167183911486539, 191269989787901322789963, 192450581408618734093387, 193631173029336145396811, 194811764650053556700235, 195992356270770968003659, 197172947891488379307083, 226687738409423661892683, 227868330030141073196107, 231410104892293307106379, 232590696513010718409803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 34 (v := 14147231680691635275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 87 (v := 604443042039397286987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 42 (v := 1194738852398102938699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 24 (v := 2375330473115514242123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 12 (v := 3555922093832925545547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 70 (v := 4736513714550336848971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 38 (v := 5917105335267748152395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 93 (v := 7097696955985159455819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 53 (v := 8278288576702570759243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 64 (v := 18903613163159272490059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 87 (v := 19493908973517978141771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 14 (v := 20084204783876683793483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 16 (v := 23625979646028917703755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 47 (v := 24806571266746329007179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 88 (v := 37793079094637853344843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 26 (v := 38383374904996558996555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 44 (v := 38973670715355264648267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 72 (v := 40154262336072675951691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 6 (v := 41334853956790087255115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 36 (v := 42515445577507498558539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 72 (v := 43696037198224909861963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 92 (v := 44876628818942321165387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 13 (v := 46057220439659732468811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 67 (v := 75572010957595015054411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 26 (v := 76752602578312426357835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 10 (v := 80294377440464660268107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 49 (v := 81474969061182071571531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 56 (v := 94461476889073595909195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 75 (v := 95642068509791007212619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 95 (v := 99183843371943241122891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 11 (v := 100364434992660652426315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 26 (v := 151129874683509338473547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 82 (v := 152310466304226749776971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 19 (v := 153491057924944161080395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 55 (v := 154671649545661572383819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 83 (v := 155852241166378983687243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 26 (v := 157032832787096394990667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 53 (v := 158213424407813806294091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 77 (v := 159394016028531217597515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 74 (v := 188908806546466500183115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 92 (v := 190089398167183911486539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 7 (v := 191269989787901322789963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 15 (v := 192450581408618734093387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 35 (v := 193631173029336145396811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 47 (v := 194811764650053556700235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 56 (v := 195992356270770968003659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 60 (v := 197172947891488379307083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 23 (v := 226687738409423661892683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 50 (v := 227868330030141073196107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 81 (v := 231410104892293307106379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 3 (v := 232590696513010718409803) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (280, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)])]
theorem walked : RowMask.check 14147231680691635275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14147231680691635275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14147231680691635275 keys moves eq walked)
end EmberLeaf0x22
namespace EmberLeaf0x23
def keys : List Nat := [18470687322967311435, 37797402550280129021003, 75576334413237290730571, 151134198139151614149707, 226692061865065937568843]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 152 (v := 18470687322967311435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 59 (v := 37797402550280129021003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 79 (v := 75576334413237290730571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 31 (v := 151134198139151614149707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 156 (v := 226692061865065937568843) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18470687322967311435 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18470687322967311435) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18470687322967311435 keys moves eq walked)
end EmberLeaf0x23
namespace EmberLeaf0x24
def keys : List Nat := [18758917699119023179, 609054728057824674891, 1199350538416530326603, 2379942159133941630027, 3560533779851352933451, 4741125400568764236875, 5921717021286175540299, 7102308642003586843723, 8282900262720998147147, 9463491883438409450571, 11824675124873232057419, 14185858366308054664267, 16547041607742877271115, 18908224849177699877963, 20088816469895111181387, 23630591332047345091659, 24811182952764756395083, 28352957814916990305355, 37797690780656280732747, 38387986591014986384459, 38978282401373692036171, 40158874022091103339595, 41339465642808514643019, 42520057263525925946443, 43700648884243337249867, 44881240504960748553291, 46061832125678159856715, 47242423746395571160139, 49603606987830393766987, 75576622643613442442315, 76757214264330853745739, 80298989126483087656011, 81479580747200498959435, 94466088575092023297099, 95646680195809434600523, 99188455057961668510795, 100369046678679079814219, 151134486369527765861451, 152315077990245177164875, 153495669610962588468299, 154676261231679999771723, 155856852852397411075147, 157037444473114822378571, 158218036093832233681995, 159398627714549644985419, 160579219335267056288843, 162940402576701878895691, 165301585818136701502539, 170023952301006346716235, 171204543921723758019659, 174746318783875991929931, 175926910404593403233355, 179468685266745637143627, 226692350095442089280587, 227872941716159500584011, 231414716578311734494283, 232595308199029145797707, 245581816026920670135371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 176 (v := 18758917699119023179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 120 (v := 609054728057824674891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 83 (v := 1199350538416530326603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 157 (v := 2379942159133941630027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 171 (v := 3560533779851352933451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 47 (v := 4741125400568764236875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 149 (v := 5921717021286175540299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 168 (v := 7102308642003586843723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 185 (v := 8282900262720998147147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 185 (v := 9463491883438409450571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 177 (v := 11824675124873232057419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 39 (v := 14185858366308054664267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 36 (v := 16547041607742877271115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 4 (v := 18908224849177699877963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 72 (v := 20088816469895111181387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 149 (v := 23630591332047345091659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 50 (v := 24811182952764756395083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 54 (v := 28352957814916990305355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 77 (v := 37797690780656280732747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 79 (v := 38387986591014986384459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 115 (v := 38978282401373692036171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 149 (v := 40158874022091103339595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 160 (v := 41339465642808514643019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 113 (v := 42520057263525925946443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 62 (v := 43700648884243337249867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 49 (v := 44881240504960748553291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 78 (v := 46061832125678159856715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 170 (v := 47242423746395571160139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 85 (v := 49603606987830393766987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 101 (v := 75576622643613442442315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 83 (v := 76757214264330853745739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 167 (v := 80298989126483087656011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 63 (v := 81479580747200498959435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 142 (v := 94466088575092023297099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 85 (v := 95646680195809434600523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 116 (v := 99188455057961668510795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 170 (v := 100369046678679079814219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 55 (v := 151134486369527765861451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 14 (v := 152315077990245177164875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 106 (v := 153495669610962588468299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 67 (v := 154676261231679999771723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 86 (v := 155856852852397411075147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 125 (v := 157037444473114822378571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 11 (v := 158218036093832233681995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 22 (v := 159398627714549644985419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 79 (v := 160579219335267056288843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 50 (v := 162940402576701878895691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 76 (v := 165301585818136701502539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 62 (v := 170023952301006346716235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 26 (v := 171204543921723758019659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 44 (v := 174746318783875991929931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 40 (v := 175926910404593403233355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 167 (v := 179468685266745637143627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 178 (v := 226692350095442089280587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 3 (v := 227872941716159500584011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 36 (v := 231414716578311734494283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 0 (v := 232595308199029145797707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 63 (v := 245581816026920670135371) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (168, [(11, 12)]), (264, [(11, 12)]), (280, [(11, 12)]), (392, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 12), (5, 10), (8, 9)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3344, [(0, 10), (1, 9), (2, 12), (4, 5), (5, 7), (6, 11), (7, 8), (8, 12), (9, 12), (11, 12)]), (3392, [(0, 10), (1, 9), (2, 12), (4, 5), (5, 7), (6, 11), (7, 8), (8, 12), (9, 11)]), (3408, [(0, 10), (1, 9), (2, 12), (4, 5), (5, 7), (6, 11), (7, 8), (8, 12), (9, 12), (11, 12)])]
theorem walked : RowMask.check 18758917699119023179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18758917699119023179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18758917699119023179 keys moves eq walked)
end EmberLeaf0x24
