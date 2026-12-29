import Batch006
import Batch007
import Batch012
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch051
import Batch056
import Batch059
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch097
import Batch100
import Batch103
import Batch104
import Batch106
import Batch108
import Batch109
import Batch115
import Batch119
import Batch123
import Batch129
import Batch134
import Batch138
import Batch143
import Batch145
import Batch147
import Batch157
import Batch159
import Batch160
import Batch161
import Batch167
import Batch180
import Batch188
import Batch193
import Batch206
import Batch210
import Batch214
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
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
import Batch258
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch276
import Batch278
import Batch279
import Batch280
import Batch306
import Batch307
import Batch312
import Batch314
import Batch315
import Batch316
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf3x31
def keys : List Nat := [18448715914162504779, 37797380578871324214347, 75576312441828485923915, 151134176167742809343051, 226692039893657132762187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 120 (v := 18448715914162504779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 38 (v := 37797380578871324214347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 47 (v := 75576312441828485923915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 191 (v := 151134176167742809343051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 124 (v := 226692039893657132762187) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18448715914162504779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18448715914162504779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18448715914162504779 keys moves eq walked)
end FjordLeaf3x31
namespace FjordLeaf3x32
def keys : List Nat := [18736946290314216523, 609032756649019868235, 1199328567007725519947, 2379920187725136823371, 3560511808442548126795, 4741103429159959430219, 5921695049877370733643, 7102286670594782037067, 8282878291312193340491, 9463469912029604643915, 10644061532747015947339, 11824653153464427250763, 13005244774181838554187, 14185836394899249857611, 15366428015616661161035, 16547019636334072464459, 17727611257051483767883, 28352935843508185498699, 29533527464225596802123, 30714119084943008105547, 31894710705660419408971, 33075302326377830712395, 34255893947095242015819, 35436485567812653319243, 36617077188530064622667, 37797668809247475926091, 38387964619606181577803, 40158852050682298532939, 42520035292117121139787, 44881218533551943746635, 47242401774986766353483, 49603585016421588960331, 51964768257856411567179, 54325951499291234174027, 66131867706465347208267, 68493050947900169815115, 70854234189334992421963, 73215417430769815028811, 75576600672204637635659, 80298967155074282849355, 85021333637943928063051, 89743700120813573276747, 103910799569422508917835, 108633166052292154131531, 113355532535161799345227, 118077899018031444558923, 122800265500901089772619, 127522631983770734986315, 141689731432379670627403, 146412097915249315841099, 151134464398118961054795, 152315056018836372358219, 153495647639553783661643, 154676239260271194965067, 155856830880988606268491, 157037422501706017571915, 158218014122423428875339, 159398605743140840178763, 160579197363858251482187, 161759788984575662785611, 162940380605293074089035, 164120972226010485392459, 165301563846727896695883, 166482155467445307999307, 167662747088162719302731, 168843338708880130606155, 179468663295336832336971, 180649254916054243640395, 181829846536771654943819, 183010438157489066247243, 184191029778206477550667, 185371621398923888854091, 186552213019641300157515, 187732804640358711460939, 226692328124033284473931, 231414694606902929687627, 236137061089772574901323, 240859427572642220115019, 255026527021251155756107, 259748893504120800969803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 164 (v := 18736946290314216523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 109 (v := 609032756649019868235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 71 (v := 1199328567007725519947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 147 (v := 2379920187725136823371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 162 (v := 3560511808442548126795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 37 (v := 4741103429159959430219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 141 (v := 5921695049877370733643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 158 (v := 7102286670594782037067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 177 (v := 8282878291312193340491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 175 (v := 9463469912029604643915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 19 (v := 10644061532747015947339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 168 (v := 11824653153464427250763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 96 (v := 13005244774181838554187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 31 (v := 14185836394899249857611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 70 (v := 15366428015616661161035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 27 (v := 16547019636334072464459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 63 (v := 17727611257051483767883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 44 (v := 28352935843508185498699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 170 (v := 29533527464225596802123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 63 (v := 30714119084943008105547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 184 (v := 31894710705660419408971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 119 (v := 33075302326377830712395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 0 (v := 34255893947095242015819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 18 (v := 35436485567812653319243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 141 (v := 36617077188530064622667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 68 (v := 37797668809247475926091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 71 (v := 38387964619606181577803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 141 (v := 40158852050682298532939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 106 (v := 42520035292117121139787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 41 (v := 44881218533551943746635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 162 (v := 47242401774986766353483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 78 (v := 49603585016421588960331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 170 (v := 51964768257856411567179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 91 (v := 54325951499291234174027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 29 (v := 66131867706465347208267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 62 (v := 68493050947900169815115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 148 (v := 70854234189334992421963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 176 (v := 73215417430769815028811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 90 (v := 75576600672204637635659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 159 (v := 80298967155074282849355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 113 (v := 85021333637943928063051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 128 (v := 89743700120813573276747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 175 (v := 103910799569422508917835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 4 (v := 108633166052292154131531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 69 (v := 113355532535161799345227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 88 (v := 118077899018031444558923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 40 (v := 122800265500901089772619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 16 (v := 127522631983770734986315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 13 (v := 141689731432379670627403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 65 (v := 146412097915249315841099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 43 (v := 151134464398118961054795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 2 (v := 152315056018836372358219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 96 (v := 153495647639553783661643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 59 (v := 154676239260271194965067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 76 (v := 155856830880988606268491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 117 (v := 157037422501706017571915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 1 (v := 158218014122423428875339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 15 (v := 159398605743140840178763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 69 (v := 160579197363858251482187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 167 (v := 161759788984575662785611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 41 (v := 162940380605293074089035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 12 (v := 164120972226010485392459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 68 (v := 165301563846727896695883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 35 (v := 166482155467445307999307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 141 (v := 167662747088162719302731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 20 (v := 168843338708880130606155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 157 (v := 179468663295336832336971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 63 (v := 180649254916054243640395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 1 (v := 181829846536771654943819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 84 (v := 183010438157489066247243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 23 (v := 184191029778206477550667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 93 (v := 185371621398923888854091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 134 (v := 186552213019641300157515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 162 (v := 187732804640358711460939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 167 (v := 226692328124033284473931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 28 (v := 231414694606902929687627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 174 (v := 236137061089772574901323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 59 (v := 240859427572642220115019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 19 (v := 255026527021251155756107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 162 (v := 259748893504120800969803) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(11, 12)]), (584, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 18736946290314216523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18736946290314216523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18736946290314216523 keys moves eq walked)
end FjordLeaf3x32
namespace FjordLeaf3x33
def keys : List Nat := [19601637418769351755, 2380784878853591958603, 4741968120288414565451, 9464334603158059779147, 14186701086027704992843, 28353800534636640633931, 33076167017506285847627, 37798533500375931061323, 40159716741810753668171, 42520899983245576275019, 47243266466115221488715, 51965632948984866702411, 66132732397593802343499, 70855098880463447557195, 75577465363333092770891, 80299831846202737984587, 85022198329072383198283, 89744564811942028411979, 103911664260550964053067, 108634030743420609266763, 113356397226290254480459, 118078763709159899694155, 122801130192029544907851, 127523496674899190121547, 141690596123508125762635, 146412962606377770976331, 151135329089247416190027, 155857695572117061403723, 160580062054986706617419, 165302428537856351831115, 179469527986465287472203, 184191894469334932685899, 226693192815161739609163, 231415559298031384822859, 236137925780901030036555, 240860292263770675250251, 255027391712379610891339, 259749758195249256105035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 15 (v := 19601637418769351755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 188 (v := 2380784878853591958603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 72 (v := 4741968120288414565451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 17 (v := 9464334603158059779147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 54 (v := 14186701086027704992843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 76 (v := 28353800534636640633931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 135 (v := 33076167017506285847627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 102 (v := 37798533500375931061323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 167 (v := 40159716741810753668171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 133 (v := 42520899983245576275019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 188 (v := 47243266466115221488715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 179 (v := 51965632948984866702411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 43 (v := 66132732397593802343499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 154 (v := 70855098880463447557195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 128 (v := 75577465363333092770891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 191 (v := 80299831846202737984587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 133 (v := 85022198329072383198283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 138 (v := 89744564811942028411979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 188 (v := 103911664260550964053067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 11 (v := 108634030743420609266763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 80 (v := 113356397226290254480459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 95 (v := 118078763709159899694155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 46 (v := 122801130192029544907851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 18 (v := 127523496674899190121547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 15 (v := 141690596123508125762635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 67 (v := 146412962606377770976331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 85 (v := 151135329089247416190027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 111 (v := 155857695572117061403723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 102 (v := 160580062054986706617419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 89 (v := 165302428537856351831115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 188 (v := 179469527986465287472203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 37 (v := 184191894469334932685899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 10 (v := 226693192815161739609163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 56 (v := 231415559298031384822859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 1 (v := 236137925780901030036555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 67 (v := 240860292263770675250251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 32 (v := 255027391712379610891339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 168 (v := 259749758195249256105035) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(11, 12)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)])]
theorem walked : RowMask.check 19601637418769351755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19601637418769351755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19601637418769351755 keys moves eq walked)
end FjordLeaf3x33
