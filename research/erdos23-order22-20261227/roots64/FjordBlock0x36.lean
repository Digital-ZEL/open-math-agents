import Batch006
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
import Batch075
import Batch083
import Batch088
import Batch092
import Batch097
import Batch103
import Batch106
import Batch109
import Batch115
import Batch119
import Batch120
import Batch123
import Batch125
import Batch129
import Batch132
import Batch134
import Batch135
import Batch138
import Batch143
import Batch145
import Batch147
import Batch167
import Batch175
import Batch180
import Batch185
import Batch197
import Batch201
import Batch203
import Batch205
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
import Batch267
import Batch271
import Batch273
import Batch274
import Batch276
import Batch279
import Batch280
import Batch306
import Batch309
import Batch312
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x34
def keys : List Nat := [18470124368685368395, 37797401987325847077963, 75576333850283008787531, 151134197576197332206667, 226692061302111655625803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 149 (v := 18470124368685368395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 57 (v := 37797401987325847077963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 76 (v := 75576333850283008787531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 28 (v := 151134197576197332206667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 153 (v := 226692061302111655625803) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18470124368685368395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18470124368685368395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18470124368685368395 keys moves eq walked)
end FjordLeaf0x34
namespace FjordLeaf0x35
def keys : List Nat := [18758354744837080139, 609054165103542731851, 1199349975462248383563, 2379941596179659686987, 3560533216897070990411, 4741124837614482293835, 5921716458331893597259, 7102308079049304900683, 8282899699766716204107, 9463491320484127507531, 10644082941201538810955, 11824674561918950114379, 13005266182636361417803, 14185857803353772721227, 15366449424071184024651, 16547041044788595328075, 17727632665506006631499, 18908224286223417934923, 21269407527658240541771, 23630590769093063148619, 25991774010527885755467, 28352957251962708362315, 30714140493397530969163, 33075323734832353576011, 35436506976267176182859, 37797690217701998789707, 38387986028060704441419, 38978281838419410093131, 40158873459136821396555, 41339465079854232699979, 42520056700571644003403, 43700648321289055306827, 44881239942006466610251, 46061831562723877913675, 47242423183441289217099, 49603606424876111823947, 51964789666310934430795, 54325972907745757037643, 75576622080659160499275, 77937805322093983106123, 80298988563528805712971, 82660171804963628319819, 94466088012137741354059, 96827271253572563960907, 99188454495007386567755, 101549637736442209174603, 151134485806573483918411, 152315077427290895221835, 153495669048008306525259, 154676260668725717828683, 155856852289443129132107, 157037443910160540435531, 158218035530877951738955, 159398627151595363042379, 160579218772312774345803, 161759810393030185649227, 162940402013747596952651, 164120993634465008256075, 165301585255182419559499, 166482176875899830862923, 167662768496617242166347, 168843360117334653469771, 170023951738052064773195, 172385134979486887380043, 174746318220921709986891, 177107501462356532593739, 179468684703791355200587, 181829867945226177807435, 184191051186661000414283, 186552234428095823021131, 226692349532487807337547, 229053532773922629944395, 231414716015357452551243, 233775899256792275158091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 173 (v := 18758354744837080139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 117 (v := 609054165103542731851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 80 (v := 1199349975462248383563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 154 (v := 2379941596179659686987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 168 (v := 3560533216897070990411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 44 (v := 4741124837614482293835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 146 (v := 5921716458331893597259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 165 (v := 7102308079049304900683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 182 (v := 8282899699766716204107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 182 (v := 9463491320484127507531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 24 (v := 10644082941201538810955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 174 (v := 11824674561918950114379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 101 (v := 13005266182636361417803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 36 (v := 14185857803353772721227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 73 (v := 15366449424071184024651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 33 (v := 16547041044788595328075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 67 (v := 17727632665506006631499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 1 (v := 18908224286223417934923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 171 (v := 21269407527658240541771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 146 (v := 23630590769093063148619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 182 (v := 25991774010527885755467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 51 (v := 28352957251962708362315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 69 (v := 30714140493397530969163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 124 (v := 33075323734832353576011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 24 (v := 35436506976267176182859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 75 (v := 37797690217701998789707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 77 (v := 38387986028060704441419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 113 (v := 38978281838419410093131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 147 (v := 40158873459136821396555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 158 (v := 41339465079854232699979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 111 (v := 42520056700571644003403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 60 (v := 43700648321289055306827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 47 (v := 44881239942006466610251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 76 (v := 46061831562723877913675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 168 (v := 47242423183441289217099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 83 (v := 49603606424876111823947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 173 (v := 51964789666310934430795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 96 (v := 54325972907745757037643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 98 (v := 75576622080659160499275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 173 (v := 77937805322093983106123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 164 (v := 80298988563528805712971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 140 (v := 82660171804963628319819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 139 (v := 94466088012137741354059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 124 (v := 96827271253572563960907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 113 (v := 99188454495007386567755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 75 (v := 101549637736442209174603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 52 (v := 151134485806573483918411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 11 (v := 152315077427290895221835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 103 (v := 153495669048008306525259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 64 (v := 154676260668725717828683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 83 (v := 155856852289443129132107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 122 (v := 157037443910160540435531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 8 (v := 158218035530877951738955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 19 (v := 159398627151595363042379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 76 (v := 160579218772312774345803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 172 (v := 161759810393030185649227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 47 (v := 162940402013747596952651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 16 (v := 164120993634465008256075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 73 (v := 165301585255182419559499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 38 (v := 166482176875899830862923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 147 (v := 167662768496617242166347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 23 (v := 168843360117334653469771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 59 (v := 170023951738052064773195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 35 (v := 172385134979486887380043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 41 (v := 174746318220921709986891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 144 (v := 177107501462356532593739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 164 (v := 179468684703791355200587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 7 (v := 181829867945226177807435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 26 (v := 184191051186661000414283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 138 (v := 186552234428095823021131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 175 (v := 226692349532487807337547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 153 (v := 229053532773922629944395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 33 (v := 231414716015357452551243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 84 (v := 233775899256792275158091) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 8), (5, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12)]), (664, [(11, 12)]), (680, [(11, 12)]), (688, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 8), (5, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12)]), (696, [(11, 12)]), (720, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 8), (5, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12)]), (752, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 8), (5, 11), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12)]), (3328, [(0, 10), (1, 9), (2, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3360, [(0, 10), (1, 9), (2, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3392, [(0, 10), (1, 3), (2, 12), (3, 9), (5, 7), (6, 11), (7, 11), (8, 10), (9, 10), (11, 12)]), (3424, [(0, 10), (1, 3), (2, 12), (3, 9), (5, 7), (6, 11), (7, 11), (8, 10), (9, 11)])]
theorem walked : RowMask.check 18758354744837080139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18758354744837080139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18758354744837080139 keys moves eq walked)
end FjordLeaf0x35
namespace FjordLeaf0x36
def keys : List Nat := [19046585120988791883, 1199638205838400095307, 2380229826555811398731, 4741413067990634005579, 7102596309425456612427, 9463779550860279219275, 11824962792295101826123, 14186146033729924432971, 16547329275164747039819, 18908512516599569646667, 21269695758034392253515, 23630878999469214860363, 25992062240904037467211, 28353245482338860074059, 30714428723773682680907, 33075611965208505287755, 35436795206643327894603, 37797978448078150501451, 40159161689512973108299, 42520344930947795715147, 44881528172382618321995, 47242711413817440928843, 49603894655252263535691, 51965077896687086142539, 54326261138121908749387, 75576910311035312211019, 77938093552470134817867, 80299276793904957424715, 82660460035339780031563, 151134774036949635630155, 153495957278384458237003, 155857140519819280843851, 158218323761254103450699, 160579507002688926057547, 162940690244123748664395, 165301873485558571271243, 167663056726993393878091, 170024239968428216484939, 172385423209863039091787, 174746606451297861698635, 177107789692732684305483, 179468972934167506912331, 181830156175602329519179, 184191339417037152126027, 186552522658471974732875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 189 (v := 19046585120988791883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 96 (v := 1199638205838400095307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 170 (v := 2380229826555811398731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 59 (v := 4741413067990634005579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 179 (v := 7102596309425456612427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 1 (v := 9463779550860279219275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 183 (v := 11824962792295101826123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 43 (v := 14186146033729924432971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 39 (v := 16547329275164747039819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 14 (v := 18908512516599569646667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 181 (v := 21269695758034392253515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 155 (v := 23630878999469214860363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 188 (v := 25992062240904037467211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 61 (v := 28353245482338860074059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 76 (v := 30714428723773682680907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 128 (v := 33075611965208505287755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 27 (v := 35436795206643327894603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 87 (v := 37797978448078150501451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 154 (v := 40159161689512973108299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 122 (v := 42520344930947795715147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 52 (v := 44881528172382618321995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 175 (v := 47242711413817440928843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 88 (v := 49603894655252263535691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 176 (v := 51965077896687086142539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 98 (v := 54326261138121908749387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 113 (v := 75576910311035312211019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 178 (v := 77938093552470134817867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 179 (v := 80299276793904957424715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 145 (v := 82660460035339780031563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 68 (v := 151134774036949635630155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 119 (v := 153495957278384458237003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 98 (v := 155857140519819280843851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 22 (v := 158218323761254103450699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 87 (v := 160579507002688926057547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 56 (v := 162940690244123748664395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 80 (v := 165301873485558571271243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 151 (v := 167663056726993393878091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 72 (v := 170024239968428216484939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 45 (v := 172385423209863039091787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 49 (v := 174746606451297861698635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 149 (v := 177107789692732684305483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 174 (v := 179468972934167506912331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 14 (v := 181830156175602329519179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 30 (v := 184191339417037152126027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 141 (v := 186552522658471974732875) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (528, [(0, 4), (1, 8), (2, 10), (3, 11), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (656, [(11, 12)]), (688, [(11, 12)]), (720, [(11, 12)]), (752, [(11, 12)]), (1280, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1312, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1344, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (1376, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (10, 12)]), (3072, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3104, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3136, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3168, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (10, 12), (11, 12)]), (3328, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 12)]), (3360, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 12)]), (3392, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 12)]), (3424, [(0, 10), (1, 4), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 12), (10, 12)])]
theorem walked : RowMask.check 19046585120988791883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19046585120988791883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19046585120988791883 keys moves eq walked)
end FjordLeaf0x36
