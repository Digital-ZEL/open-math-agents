import Batch007
import Batch008
import Batch012
import Batch016
import Batch023
import Batch025
import Batch028
import Batch034
import Batch043
import Batch046
import Batch051
import Batch056
import Batch060
import Batch062
import Batch065
import Batch069
import Batch075
import Batch078
import Batch084
import Batch085
import Batch089
import Batch093
import Batch097
import Batch098
import Batch103
import Batch109
import Batch116
import Batch119
import Batch120
import Batch124
import Batch125
import Batch130
import Batch134
import Batch135
import Batch139
import Batch141
import Batch143
import Batch144
import Batch146
import Batch147
import Batch149
import Batch150
import Batch152
import Batch154
import Batch155
import Batch157
import Batch159
import Batch162
import Batch168
import Batch176
import Batch181
import Batch185
import Batch189
import Batch192
import Batch193
import Batch194
import Batch198
import Batch201
import Batch203
import Batch205
import Batch207
import Batch209
import Batch210
import Batch236
import Batch241
import Batch248
import Batch257
import Batch259
import Batch267
import Batch268
import Batch273
import Batch277
import Batch307
import Batch312
import Batch315
import Batch318
import Batch320
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf5x22
def keys : List Nat := [22212598205373252683, 612508408564078904395, 1202804218922784556107, 2383395839640195859531, 2973691649998901511243, 3563987460357607162955, 7105762322509841073227, 8286353943227252376651, 9466945563944663680075, 10647537184662074983499, 11828128805379486286923, 13008720426096897590347, 16550495288249131500619, 18911678529683954107467, 19501974340042659759179, 21272861771118776714315, 21863157581477482366027, 25995228253988421928011, 28356411495423244534859, 30717594736858067141707, 35439961219727712355403, 37801144461162534962251, 38391440271521240613963, 38981736081879946265675, 40162327702597357569099, 40752623512956063220811, 41342919323314768872523, 44884694185467002782795, 46065285806184414086219, 47245877426901825389643, 48426469047619236693067, 49607060668336647996491, 50787652289054059299915, 54329427151206293210187, 56690610392641115817035, 57280906202999821468747, 59051793634075938423883, 59642089444434644075595, 63774160116945583637579, 66135343358380406244427, 68496526599815228851275, 73218893082684874064971, 75580076324119696671819, 77941259565554519278667, 82663626048424164492363, 85024809289858987099211, 87385992531293809706059, 92108359014163454919755, 94469542255598277526603, 96830725497033100133451, 101553091979902745347147, 103914275221337567953995, 106275458462772390560843, 110997824945642035774539, 151137940050034020090955, 152318531670751431394379, 160582673015773310518347, 161763264636490721821771, 170027405981512600945739, 179472138947251891373131, 226695803775948343510091, 236140536741687633937483, 245585269707426924364875, 255030002673166214792267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 142 (v := 22212598205373252683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 150 (v := 612508408564078904395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 151 (v := 1202804218922784556107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 79 (v := 2383395839640195859531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 156 (v := 2973691649998901511243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 22 (v := 3563987460357607162955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 54 (v := 7105762322509841073227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 17 (v := 8286353943227252376651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 130 (v := 9466945563944663680075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 57 (v := 10647537184662074983499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 56 (v := 11828128805379486286923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 123 (v := 13008720426096897590347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 69 (v := 16550495288249131500619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 123 (v := 18911678529683954107467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 132 (v := 19501974340042659759179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 34 (v := 21272861771118776714315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 62 (v := 21863157581477482366027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 15 (v := 25995228253988421928011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 170 (v := 28356411495423244534859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 123 (v := 30717594736858067141707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 52 (v := 35439961219727712355403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 9 (v := 37801144461162534962251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 104 (v := 38391440271521240613963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 161 (v := 38981736081879946265675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 39 (v := 40162327702597357569099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 80 (v := 40752623512956063220811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 182 (v := 41342919323314768872523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 98 (v := 44884694185467002782795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 90 (v := 46065285806184414086219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 81 (v := 47245877426901825389643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 115 (v := 48426469047619236693067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 138 (v := 49607060668336647996491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 110 (v := 50787652289054059299915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 119 (v := 54329427151206293210187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 139 (v := 56690610392641115817035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 186 (v := 57280906202999821468747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 107 (v := 59051793634075938423883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 169 (v := 59642089444434644075595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 99 (v := 63774160116945583637579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 90 (v := 66135343358380406244427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 97 (v := 68496526599815228851275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 5 (v := 73218893082684874064971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 59 (v := 75580076324119696671819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 14 (v := 77941259565554519278667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 164 (v := 82663626048424164492363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 3 (v := 85024809289858987099211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 31 (v := 87385992531293809706059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 182 (v := 92108359014163454919755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 15 (v := 94469542255598277526603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 131 (v := 96830725497033100133451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 78 (v := 101553091979902745347147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 39 (v := 103914275221337567953995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 6 (v := 106275458462772390560843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 159 (v := 110997824945642035774539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 14 (v := 151137940050034020090955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 42 (v := 152318531670751431394379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 17 (v := 160582673015773310518347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 0 (v := 161763264636490721821771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 176 (v := 170027405981512600945739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 82 (v := 179472138947251891373131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 124 (v := 226695803775948343510091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 61 (v := 236140536741687633937483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 118 (v := 245585269707426924364875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 74 (v := 255030002673166214792267) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (64, [(5, 6)]), (72, [(5, 6)]), (80, [(5, 6)]), (88, [(11, 12)]), (104, [(1, 3), (2, 5), (3, 6), (4, 6), (7, 11), (8, 12), (9, 11), (10, 12)]), (120, [(11, 12)]), (192, [(5, 6)]), (208, [(5, 6)]), (240, [(3, 4), (7, 8), (11, 12)]), (320, [(5, 6)]), (328, [(5, 6)]), (360, [(11, 12)]), (448, [(5, 6)]), (536, [(11, 12)]), (568, [(11, 12)]), (576, [(5, 6)]), (584, [(5, 6)]), (592, [(5, 6)]), (600, [(11, 12)]), (616, [(1, 3), (2, 5), (3, 6), (4, 6), (7, 11), (8, 12), (9, 11), (10, 12)]), (632, [(11, 12)]), (704, [(5, 6)]), (720, [(5, 6)]), (752, [(3, 4), (7, 8), (11, 12)]), (832, [(5, 6)]), (840, [(5, 6)]), (872, [(11, 12)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)])]
theorem walked : RowMask.check 22212598205373252683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 22212598205373252683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 22212598205373252683 keys moves eq walked)
end EmberLeaf5x22
namespace EmberLeaf5x23
def keys : List Nat := [23077289333828387915, 9467810255073118815307, 18912543220812409242699, 37802009152290990097483, 47246742118030280524875, 56691475083769570952267, 75580941015248151807051, 85025673980987442234443, 94470406946726732661835, 151138804741162475226187, 170028270672641056080971, 226696668467076798645323, 245586134398555379500107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 172 (v := 23077289333828387915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 151 (v := 9467810255073118815307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 151 (v := 18912543220812409242699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 31 (v := 37802009152290990097483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 98 (v := 47246742118030280524875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 149 (v := 56691475083769570952267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 86 (v := 75580941015248151807051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 21 (v := 85025673980987442234443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 33 (v := 94470406946726732661835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 41 (v := 151138804741162475226187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 9 (v := 170028270672641056080971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 150 (v := 226696668467076798645323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 135 (v := 245586134398555379500107) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (896, [(11, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 23077289333828387915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23077289333828387915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23077289333828387915 keys moves eq walked)
end EmberLeaf5x23
namespace EmberLeaf5x24
def keys : List Nat := [24230210838435234891, 2385413452273257841739, 4746596693708080448587, 9468963176577725662283, 11830146418012548269131, 14191329659447370875979, 18913696142317016089675, 21274879383751838696523, 23636062625186661303371, 28358429108056306517067, 37803162073795596944459, 40164345315230419551307, 42525528556665242158155, 47247895039534887371851, 49609078280969709978699, 51970261522404532585547, 56692628005274177799243, 59053811246709000406091, 61414994488143823012939, 66137360971013468226635, 75582093936752758654027, 77943277178187581260875, 80304460419622403867723, 85026826902492049081419, 87388010143926871688267, 89749193385361694295115, 94471559868231339508811, 96832743109666162115659, 99193926351100984722507, 103916292833970629936203, 151139957662667082073163, 155862324145536727286859, 170029423594145662927947, 174751790077015308141643, 226697821388581405492299, 231420187871451050705995, 245587287320059986347083, 250309653802929631560779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 16 (v := 24230210838435234891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 111 (v := 2385413452273257841739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 19 (v := 4746596693708080448587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 177 (v := 9468963176577725662283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 79 (v := 11830146418012548269131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 112 (v := 14191329659447370875979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 186 (v := 18913696142317016089675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 59 (v := 21274879383751838696523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 40 (v := 23636062625186661303371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 3 (v := 28358429108056306517067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 57 (v := 37803162073795596944459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 61 (v := 40164345315230419551307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 39 (v := 42525528556665242158155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 114 (v := 47247895039534887371851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 154 (v := 49609078280969709978699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 23 (v := 51970261522404532585547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 162 (v := 56692628005274177799243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 116 (v := 59053811246709000406091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 19 (v := 61414994488143823012939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 101 (v := 66137360971013468226635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 115 (v := 75582093936752758654027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 19 (v := 77943277178187581260875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 125 (v := 80304460419622403867723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 36 (v := 85026826902492049081419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 34 (v := 87388010143926871688267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 170 (v := 89749193385361694295115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 54 (v := 94471559868231339508811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 135 (v := 96832743109666162115659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 165 (v := 99193926351100984722507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 52 (v := 103916292833970629936203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 75 (v := 151139957662667082073163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 171 (v := 155862324145536727286859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 42 (v := 170029423594145662927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 98 (v := 174751790077015308141643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 174 (v := 226697821388581405492299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 102 (v := 231420187871451050705995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 150 (v := 245587287320059986347083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 17 (v := 250309653802929631560779) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1248, [(11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(5, 6), (11, 12)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 24230210838435234891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24230210838435234891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24230210838435234891 keys moves eq walked)
end EmberLeaf5x24
