import Batch001
import Batch002
import Batch013
import Batch014
import Batch019
import Batch026
import Batch029
import Batch030
import Batch037
import Batch040
import Batch045
import Batch047
import Batch057
import Batch071
import Batch079
import Batch081
import Batch085
import Batch086
import Batch087
import Batch090
import Batch091
import Batch092
import Batch093
import Batch110
import Batch111
import Batch121
import Batch126
import Batch127
import Batch132
import Batch133
import Batch136
import Batch142
import Batch162
import Batch163
import Batch171
import Batch172
import Batch178
import Batch183
import Batch211
import Batch217
import Batch218
import Batch230
import Batch240
import Batch242
import Batch246
import Batch250
import Batch254
import Batch259
import Batch264
import Batch265
import Batch269
import Batch270
import Batch272
import Batch274
import Batch281
import Batch282
import Batch288
import Batch290
import Batch293
import Batch294
import Batch296
import Batch302
import Batch303
import Batch308
import Batch310
import Batch312
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf6x4
def keys : List Nat := [1456089297634919499, 1182047710015046222923, 2362639330732457526347, 3543230951449868829771, 4723822572167280133195, 5904414192884691436619, 7085005813602102740043, 8265597434319514043467, 9446189055036925346891, 11807372296471747953739, 18890922020776215774283, 20071513641493627077707, 21252105262211038381131, 22432696882928449684555, 23613288503645860987979, 24793880124363272291403, 25974471745080683594827, 27155063365798094898251, 37780387952254796629067, 40141571193689619235915, 42502754435124441842763, 44863937676559264449611, 47225120917994087056459, 49586304159428909663307, 75559319815211958338635, 76739911435929369642059, 80281686298081603552331, 81462277918799014855755, 113338251678169120048203, 118060618161038765261899, 151117183541126281757771, 152297775161843693061195, 155839550023995926971467, 157020141644713338274891, 160561916506865572185163, 170006649472604862612555, 171187241093322273915979, 174729015955474507826251, 175909607576191919129675, 188896115404083443467339, 193618481886953088681035, 198340848369822733894731, 226675047267040605176907, 227855638887758016480331, 231397413749910250390603, 232578005370627661694027, 264453979129997766886475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 66 (v := 1456089297634919499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 160 (v := 1182047710015046222923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 60 (v := 2362639330732457526347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 64 (v := 3543230951449868829771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 133 (v := 4723822572167280133195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 13 (v := 5904414192884691436619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 89 (v := 7085005813602102740043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 20 (v := 8265597434319514043467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 46 (v := 9446189055036925346891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 82 (v := 11807372296471747953739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 51 (v := 18890922020776215774283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 2 (v := 20071513641493627077707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 127 (v := 21252105262211038381131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 91 (v := 22432696882928449684555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 168 (v := 23613288503645860987979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 111 (v := 24793880124363272291403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 191 (v := 25974471745080683594827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 108 (v := 27155063365798094898251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 132 (v := 37780387952254796629067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 115 (v := 40141571193689619235915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 147 (v := 42502754435124441842763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 184 (v := 44863937676559264449611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 25 (v := 47225120917994087056459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 10 (v := 49586304159428909663307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 190 (v := 75559319815211958338635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 153 (v := 76739911435929369642059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 19 (v := 80281686298081603552331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 84 (v := 81462277918799014855755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 75 (v := 113338251678169120048203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 168 (v := 118060618161038765261899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 1 (v := 151117183541126281757771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 62 (v := 152297775161843693061195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 107 (v := 155839550023995926971467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 34 (v := 157020141644713338274891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 14 (v := 160561916506865572185163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 173 (v := 170006649472604862612555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 168 (v := 171187241093322273915979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 92 (v := 174729015955474507826251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 13 (v := 175909607576191919129675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 135 (v := 188896115404083443467339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 18 (v := 193618481886953088681035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 121 (v := 198340848369822733894731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 103 (v := 226675047267040605176907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 136 (v := 227855638887758016480331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 133 (v := 231397413749910250390603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 159 (v := 232578005370627661694027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 92 (v := 264453979129997766886475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1456089297634919499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1456089297634919499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1456089297634919499 keys moves eq walked)
end BirchLeaf6x4
namespace BirchLeaf6x5
def keys : List Nat := [1744319673786631243, 1182335940391197934667, 2362927561108609238091, 3543519181826020541515, 4724110802543431844939, 5904702423260843148363, 7085294043978254451787, 9446477285413077058635, 11807660526847899665483, 18891210251152367486027, 20071801871869778789451, 21252393492587190092875, 23613576734022012699723, 24794168354739424003147, 25974759975456835306571, 37780676182630948340811, 40141859424065770947659, 42503042665500593554507, 44864225906935416161355, 47225409148370238768203, 49586592389805061375051, 75559608045588110050379, 76740199666305521353803, 80281974528457755264075, 81462566149175166567499, 113338539908545271759947, 118060906391414916973643, 151117471771502433469515, 155839838254372078683211, 160562204737241723896907, 170006937702981014324299, 174729304185850659537995, 188896403634459595179083, 193618770117329240392779, 198341136600198885606475, 226675335497416756888651, 231397701980286402102347, 264454267360373918598219, 269176633843243563811915]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 116 (v := 1744319673786631243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 12 (v := 1182335940391197934667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 97 (v := 2362927561108609238091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 103 (v := 3543519181826020541515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 180 (v := 4724110802543431844939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 50 (v := 5904702423260843148363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 124 (v := 7085294043978254451787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 86 (v := 9446477285413077058635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 112 (v := 11807660526847899665483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 89 (v := 18891210251152367486027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 27 (v := 20071801871869778789451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 153 (v := 21252393492587190092875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 7 (v := 23613576734022012699723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 130 (v := 24794168354739424003147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 19 (v := 25974759975456835306571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 174 (v := 37780676182630948340811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 138 (v := 40141859424065770947659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 185 (v := 42503042665500593554507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 12 (v := 44864225906935416161355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 52 (v := 47225409148370238768203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 27 (v := 49586592389805061375051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 36 (v := 75559608045588110050379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 183 (v := 76740199666305521353803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 55 (v := 80281974528457755264075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 109 (v := 81462566149175166567499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 104 (v := 113338539908545271759947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 0 (v := 118060906391414916973643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 50 (v := 151117471771502433469515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 153 (v := 155839838254372078683211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 53 (v := 160562204737241723896907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 18 (v := 170006937702981014324299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 122 (v := 174729304185850659537995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 173 (v := 188896403634459595179083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 52 (v := 193618770117329240392779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 146 (v := 198341136600198885606475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 141 (v := 226675335497416756888651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 169 (v := 231397701980286402102347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 118 (v := 264454267360373918598219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 116 (v := 269176633843243563811915) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2752, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1744319673786631243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1744319673786631243) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1744319673786631243 keys moves eq walked)
end BirchLeaf6x5
namespace BirchLeaf6x6
def keys : List Nat := [2320780426090054731, 4724687263295735268427, 9447053746165380482123, 18891786711904670909515, 37781252643383251764299, 47225985609122542191691, 75560184506340413473867, 113339116369297575183435, 151118048232254736893003, 160562781197994027320395, 170007514163733317747787, 188896980095211898602571, 198341713060951189029963, 226675911958169060312139, 264454843821126222021707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 181 (v := 2320780426090054731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 45 (v := 4724687263295735268427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 143 (v := 9447053746165380482123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 131 (v := 18891786711904670909515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 35 (v := 37781252643383251764299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 89 (v := 47225985609122542191691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 85 (v := 75560184506340413473867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 139 (v := 113339116369297575183435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 113 (v := 151118048232254736893003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 107 (v := 160562781197994027320395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 60 (v := 170007514163733317747787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 32 (v := 188896980095211898602571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 181 (v := 198341713060951189029963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 190 (v := 226675911958169060312139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 153 (v := 264454843821126222021707) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1600, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 2320780426090054731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2320780426090054731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2320780426090054731 keys moves eq walked)
end BirchLeaf6x6
namespace BirchLeaf6x7
def keys : List Nat := [2897241178393478219, 1183488861895804781643, 2364080482613216085067, 4725263724048038691915, 5905855344765449995339, 7086446965482861298763, 9447630206917683905611, 11808813448352506512459, 18892363172656974333003, 20072954793374385636427, 21253546414091796939851, 23614729655526619546699, 25975912896961442153547, 37781829104135555187787, 40143012345570377794635, 42504195587005200401483, 44865378828440023008331, 47226562069874845615179, 49587745311309668222027, 75560760967092716897355, 76741352587810128200779, 80283127449962362111051, 113339692830049878606923, 118062059312919523820619, 151118624693007040316491, 153479807934441862923339, 160563357658746330743883, 162924540900181153350731, 170008090624485621171275, 172369273865920443778123, 188897556555964202026059, 191258739797399024632907, 198342289521703492453451, 200703472763138315060299, 226676488418921363735627, 264455420281878525445195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 42 (v := 2897241178393478219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 77 (v := 1183488861895804781643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 154 (v := 2364080482613216085067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 94 (v := 4725263724048038691915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 109 (v := 5905855344765449995339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 178 (v := 7086446965482861298763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 191 (v := 9447630206917683905611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 163 (v := 11808813448352506512459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 166 (v := 18892363172656974333003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 58 (v := 20072954793374385636427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 183 (v := 21253546414091796939851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 34 (v := 23614729655526619546699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 37 (v := 25975912896961442153547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 78 (v := 37781829104135555187787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 174 (v := 40143012345570377794635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 42 (v := 42504195587005200401483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 39 (v := 44865378828440023008331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 122 (v := 47226562069874845615179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 59 (v := 49587745311309668222027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 132 (v := 75560760967092716897355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 30 (v := 76741352587810128200779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 110 (v := 80283127449962362111051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 169 (v := 113339692830049878606923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 27 (v := 118062059312919523820619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 165 (v := 151118624693007040316491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 73 (v := 153479807934441862923339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 154 (v := 160563357658746330743883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 139 (v := 162924540900181153350731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 95 (v := 170008090624485621171275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 147 (v := 172369273865920443778123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 74 (v := 188897556555964202026059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 44 (v := 191258739797399024632907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 21 (v := 198342289521703492453451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 32 (v := 200703472763138315060299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 44 (v := 226676488418921363735627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 182 (v := 264455420281878525445195) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (1104, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 2897241178393478219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2897241178393478219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2897241178393478219 keys moves eq walked)
end BirchLeaf6x7
