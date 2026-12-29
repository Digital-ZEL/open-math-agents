import Batch005
import Batch006
import Batch016
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch050
import Batch055
import Batch059
import Batch062
import Batch074
import Batch083
import Batch088
import Batch114
import Batch115
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch149
import Batch152
import Batch153
import Batch166
import Batch167
import Batch180
import Batch213
import Batch214
import Batch219
import Batch234
import Batch240
import Batch243
import Batch245
import Batch248
import Batch250
import Batch251
import Batch253
import Batch285
import Batch288
import Batch291
import Batch292
import Batch306
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf3x26
def keys : List Nat := [13849977883160151115, 9458582943622450578507, 18903315909361741005899, 37792781840840321860683, 47237514806579612288075, 56682247772318902715467, 75571713703797483570251, 113350645566754645279819, 151129577429711806989387, 188908509292668968698955, 226687441155626130408523, 264466373018583292118091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 160 (v := 13849977883160151115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 87 (v := 9458582943622450578507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 125 (v := 18903315909361741005899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 97 (v := 37792781840840321860683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 75 (v := 47237514806579612288075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 67 (v := 56682247772318902715467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 121 (v := 75571713703797483570251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 181 (v := 113350645566754645279819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 55 (v := 151129577429711806989387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 63 (v := 188908509292668968698955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 20 (v := 226687441155626130408523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 138 (v := 264466373018583292118091) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(384, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (896, [(11, 12)])]
theorem walked : RowMask.check 13849977883160151115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13849977883160151115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13849977883160151115 keys moves eq walked)
end EmberLeaf3x26
namespace EmberLeaf3x27
def keys : List Nat := [14138208259311862859, 1194729828976723166283, 2375321449694134469707, 3555913070411545773131, 4736504691128957076555, 5917096311846368379979, 7097687932563779683403, 8278279553281190986827, 9458871173998602290251, 10639462794716013593675, 11820054415433424897099, 13000646036150836200523, 18903604139737892717643, 21264787381172715324491, 23625970622607537931339, 37793070071216473572427, 40154253312651296179275, 42515436554086118786123, 44876619795520941392971, 47237803036955763999819, 49598986278390586606667, 56682536002695054427211, 59043719244129877034059, 61404902485564699640907, 75572001934173635281995, 80294368417043280495691, 113350933797130796991563, 118073300280000442205259, 151129865660087958701131, 152310457280805370004555, 153491048901522781307979, 154671640522240192611403, 155852232142957603914827, 157032823763675015218251, 158213415384392426521675, 159394007005109837825099, 188908797523045120410699, 191269980764479943017547, 193631164005914765624395, 195992347247349588231243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 181 (v := 14138208259311862859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 10 (v := 1194729828976723166283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 51 (v := 2375321449694134469707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 131 (v := 3555913070411545773131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 144 (v := 4736504691128957076555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 110 (v := 5917096311846368379979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 111 (v := 7097687932563779683403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 163 (v := 8278279553281190986827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 98 (v := 9458871173998602290251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 164 (v := 10639462794716013593675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 110 (v := 11820054415433424897099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 73 (v := 13000646036150836200523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 138 (v := 18903604139737892717643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 129 (v := 21264787381172715324491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 116 (v := 23625970622607537931339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 118 (v := 37793070071216473572427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 71 (v := 40154253312651296179275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 32 (v := 42515436554086118786123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 7 (v := 44876619795520941392971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 86 (v := 47237803036955763999819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 30 (v := 49598986278390586606667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 72 (v := 56682536002695054427211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 72 (v := 59043719244129877034059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 170 (v := 61404902485564699640907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 138 (v := 75572001934173635281995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 93 (v := 80294368417043280495691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 189 (v := 113350933797130796991563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 40 (v := 118073300280000442205259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 76 (v := 151129865660087958701131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 182 (v := 152310457280805370004555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 59 (v := 153491048901522781307979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 50 (v := 154671640522240192611403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 15 (v := 155852232142957603914827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 107 (v := 157032823763675015218251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 172 (v := 158213415384392426521675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 7 (v := 159394007005109837825099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 83 (v := 188908797523045120410699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 147 (v := 191269980764479943017547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 63 (v := 193631164005914765624395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 143 (v := 195992347247349588231243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (208, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (224, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (240, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (352, [(0, 8), (1, 10), (2, 11), (3, 10), (4, 12), (5, 12), (6, 7), (7, 10), (8, 12), (9, 10), (10, 12)]), (384, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (416, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (704, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (736, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (864, [(0, 8), (1, 10), (2, 11), (3, 10), (4, 12), (5, 12), (6, 7), (7, 10), (8, 12), (9, 10), (10, 12)]), (896, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (928, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (960, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (992, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (1040, [(0, 10), (1, 8), (2, 7), (4, 12), (6, 11), (7, 8), (8, 12), (9, 12)]), (1104, [(0, 10), (1, 8), (2, 7), (4, 12), (6, 11), (7, 8), (8, 12), (9, 12)]), (3072, [(0, 10), (1, 3), (2, 7), (3, 8), (4, 5), (5, 12), (6, 11), (7, 10), (9, 10), (10, 12)]), (3088, [(0, 10), (1, 3), (2, 7), (3, 8), (4, 5), (5, 12), (6, 11), (7, 10), (9, 10), (10, 12)]), (3136, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3152, [(0, 3), (1, 10), (2, 11), (3, 6), (4, 6), (5, 9), (6, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3584, [(0, 3), (1, 10), (2, 11), (3, 9), (4, 9), (5, 6), (6, 12), (8, 12), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 14138208259311862859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14138208259311862859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14138208259311862859 keys moves eq walked)
end EmberLeaf3x27
namespace EmberLeaf3x28
def keys : List Nat := [15002899387766998091, 2376186140822589604939, 4737369382257412211787, 9459735865127057425483, 18904468830866347852875, 23626835313735993066571, 37793934762344928707659, 40155118003779751314507, 42516301245214573921355, 47238667728084219135051, 56683400693823509562443, 61405767176693154776139, 75572866625302090417227, 80295233108171735630923, 113351798488259252126795, 118074164971128897340491, 151130730351216413836363, 155853096834086059050059, 188909662214173575545931, 193632028697043220759627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 26 (v := 15002899387766998091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 88 (v := 2376186140822589604939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 177 (v := 4737369382257412211787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 123 (v := 9459735865127057425483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 155 (v := 18904468830866347852875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 127 (v := 23626835313735993066571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 151 (v := 37793934762344928707659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 94 (v := 40155118003779751314507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 58 (v := 42516301245214573921355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 111 (v := 47238667728084219135051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 76 (v := 56683400693823509562443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 173 (v := 61405767176693154776139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 169 (v := 75572866625302090417227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 121 (v := 80295233108171735630923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 22 (v := 113351798488259252126795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 59 (v := 118074164971128897340491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 112 (v := 151130730351216413836363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 48 (v := 155853096834086059050059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 114 (v := 188909662214173575545931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 86 (v := 193632028697043220759627) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 11), (5, 12), (6, 8), (7, 12), (8, 12), (9, 10), (10, 11), (11, 12)]), (192, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (224, [(11, 12)]), (288, [(0, 8), (1, 10), (2, 11), (3, 10), (5, 12), (6, 7), (7, 12), (9, 11), (11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (416, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(0, 7), (1, 10), (2, 11), (3, 10), (4, 11), (5, 12), (6, 8), (7, 12), (8, 12), (9, 10), (10, 11), (11, 12)]), (704, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (736, [(11, 12)]), (800, [(0, 8), (1, 10), (2, 11), (3, 10), (5, 12), (6, 7), (7, 12), (9, 11), (11, 12)]), (864, [(11, 12)]), (896, [(0, 7), (2, 10), (3, 11), (4, 10), (5, 12), (6, 8), (8, 11), (9, 10), (10, 12)]), (928, [(11, 12)]), (960, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (992, [(11, 12)]), (3072, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)]), (3136, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)]), (3584, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)]), (3648, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)])]
theorem walked : RowMask.check 15002899387766998091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15002899387766998091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15002899387766998091 keys moves eq walked)
end EmberLeaf3x28
namespace EmberLeaf3x29
def keys : List Nat := [16155820892373845067, 18905621752370954699851, 37795087683849535554635, 56684553615328116409419, 75574019546806697264203, 113352951409763858973771, 151131883272721020683339, 188910815135678182392907, 226689746998635344102475, 264468678861592505812043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 68 (v := 16155820892373845067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 173 (v := 18905621752370954699851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 189 (v := 37795087683849535554635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 82 (v := 56684553615328116409419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 6 (v := 75574019546806697264203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 45 (v := 113352951409763858973771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 152 (v := 151131883272721020683339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 148 (v := 188910815135678182392907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 90 (v := 226689746998635344102475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 177 (v := 264468678861592505812043) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (960, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 16155820892373845067 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16155820892373845067) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16155820892373845067 keys moves eq walked)
end EmberLeaf3x29
namespace EmberLeaf3x30
def keys : List Nat := [17308742396980692043, 2378491983831803298891, 37796240605354142401611, 40157423846788965008459, 75575172468311304111179, 113354104331268465820747]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 96 (v := 17308742396980692043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 132 (v := 2378491983831803298891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 20 (v := 37796240605354142401611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 128 (v := 40157423846788965008459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 26 (v := 75575172468311304111179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 60 (v := 113354104331268465820747) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (160, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (256, [(0, 8), (2, 11), (3, 10), (5, 12), (6, 7), (9, 12), (10, 11)]), (288, [(0, 8), (2, 11), (3, 10), (5, 12), (6, 7), (9, 12), (10, 11)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (672, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (768, [(0, 8), (2, 11), (3, 10), (5, 12), (6, 7), (9, 12), (10, 11)]), (800, [(0, 8), (2, 11), (3, 10), (5, 12), (6, 7), (9, 12), (10, 11)]), (832, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (864, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (896, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (928, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (960, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (992, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2048, [(0, 11), (1, 7), (2, 6), (3, 8), (4, 5), (5, 12), (6, 7), (8, 10), (9, 11), (11, 12)]), (2560, [(0, 11), (1, 7), (2, 6), (3, 8), (4, 5), (5, 12), (6, 7), (8, 10), (9, 11), (11, 12)]), (3072, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)]), (3584, [(0, 10), (1, 5), (2, 7), (3, 8), (4, 8), (5, 12), (6, 11), (7, 10), (8, 12), (9, 10), (10, 12)])]
theorem walked : RowMask.check 17308742396980692043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17308742396980692043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17308742396980692043 keys moves eq walked)
end EmberLeaf3x30
