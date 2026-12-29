import Batch007
import Batch009
import Batch012
import Batch016
import Batch017
import Batch023
import Batch024
import Batch028
import Batch033
import Batch034
import Batch039
import Batch043
import Batch046
import Batch051
import Batch052
import Batch054
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch075
import Batch076
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch097
import Batch098
import Batch101
import Batch103
import Batch105
import Batch106
import Batch107
import Batch108
import Batch109
import Batch116
import Batch119
import Batch124
import Batch130
import Batch134
import Batch139
import Batch140
import Batch143
import Batch168
import Batch169
import Batch171
import Batch173
import Batch181
import Batch182
import Batch184
import Batch189
import Batch190
import Batch191
import Batch214
import Batch215
import Batch219
import Batch222
import Batch236
import Batch237
import Batch241
import Batch243
import Batch244
import Batch245
import Batch248
import Batch249
import Batch250
import Batch252
import Batch253
import Batch257
import Batch262
import Batch268
import Batch270
import Batch271
import Batch273
import Batch277
import Batch280
import Batch286
import Batch288
import Batch291
import Batch295
import Batch307
import Batch309
import Batch312
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf1x31
def keys : List Nat := [23068722898059854923, 9467801688637350282315, 18912534654376640709707, 37802000585855221564491, 47246733551594511991883, 75580932448812383274059, 85025665414551673701451, 113359864311769544983627, 151138796174726706693195, 170028262106205287547979, 226696659900641030112331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 164 (v := 23068722898059854923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 147 (v := 9467801688637350282315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 143 (v := 18912534654376640709707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 25 (v := 37802000585855221564491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 95 (v := 47246733551594511991883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 78 (v := 75580932448812383274059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 18 (v := 85025665414551673701451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 135 (v := 113359864311769544983627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 33 (v := 151138796174726706693195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 1 (v := 170028262106205287547979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 142 (v := 226696659900641030112331) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1664, [(11, 12)])]
theorem walked : RowMask.check 23068722898059854923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23068722898059854923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23068722898059854923 keys moves eq walked)
end EmberLeaf1x31
namespace EmberLeaf1x32
def keys : List Nat := [23356953274211566667, 613652763632917218379, 1203948573991622870091, 2384540194709034173515, 3565131815426445476939, 4745723436143856780363, 5926315056861268083787, 7106906677578679387211, 8287498298296090690635, 9468089919013501994059, 10058385729372207645771, 10648681539730913297483, 11829273160448324600907, 13009864781165735904331, 14190456401883147207755, 15371048022600558511179, 16551639643317969814603, 18912822884752792421451, 20093414505470203724875, 21274006126187615028299, 22454597746905026331723, 23635189367622437635147, 24815780988339848938571, 25996372609057260241995, 27176964229774671545419, 28357555850492082848843, 29538147471209494152267, 30718739091926905455691, 31899330712644316759115, 33079922333361728062539, 34260513954079139365963, 35441105574796550669387, 37802288816231373276235, 38392584626590078927947, 40163472057666195883083, 42524655299101018489931, 44885838540535841096779, 47247021781970663703627, 49608205023405486310475, 75581220679188534985803, 76171516489547240637515, 76761812299905946289227, 80303587162058180199499, 81484178782775591502923, 85025953644927825413195, 85616249455286531064907, 86206545265645236716619, 113360152542145696695371, 118082519025015341909067, 151139084405102858404939, 152319676025820269708363, 153500267646537681011787, 154680859267255092315211, 155861450887972503618635, 157042042508689914922059, 158222634129407326225483, 159403225750124737528907, 170028550336581439259723, 171209141957298850563147, 172389733578016261866571, 173570325198733673169995, 226696948131017181824075, 227877539751734593127499, 231419314613886827037771, 232599906234604238341195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 184 (v := 23356953274211566667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 155 (v := 613652763632917218379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 159 (v := 1203948573991622870091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 87 (v := 2384540194709034173515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 30 (v := 3565131815426445476939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 190 (v := 4745723436143856780363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 4 (v := 5926315056861268083787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 62 (v := 7106906677578679387211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 23 (v := 8287498298296090690635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 160 (v := 9468089919013501994059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 80 (v := 10058385729372207645771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 63 (v := 10648681539730913297483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 62 (v := 11829273160448324600907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 129 (v := 13009864781165735904331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 104 (v := 14190456401883147207755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 92 (v := 15371048022600558511179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 75 (v := 16551639643317969814603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 163 (v := 18912822884752792421451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 102 (v := 20093414505470203724875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 39 (v := 21274006126187615028299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 20 (v := 22454597746905026331723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 22 (v := 23635189367622437635147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 68 (v := 24815780988339848938571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 19 (v := 25996372609057260241995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 150 (v := 27176964229774671545419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 178 (v := 28357555850492082848843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 8 (v := 29538147471209494152267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 129 (v := 30718739091926905455691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 16 (v := 31899330712644316759115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 168 (v := 33079922333361728062539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 16 (v := 34260513954079139365963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 56 (v := 35441105574796550669387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 40 (v := 37802288816231373276235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 108 (v := 38392584626590078927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 46 (v := 40163472057666195883083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 24 (v := 42524655299101018489931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 104 (v := 44885838540535841096779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 102 (v := 47247021781970663703627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 144 (v := 49608205023405486310475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 97 (v := 75581220679188534985803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 87 (v := 76171516489547240637515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 116 (v := 76761812299905946289227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 110 (v := 80303587162058180199499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 84 (v := 81484178782775591502923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 26 (v := 85025953644927825413195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 108 (v := 85616249455286531064907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 54 (v := 86206545265645236716619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 142 (v := 113360152542145696695371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 115 (v := 118082519025015341909067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 53 (v := 151139084405102858404939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 46 (v := 152319676025820269708363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 149 (v := 153500267646537681011787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 79 (v := 154680859267255092315211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 151 (v := 155861450887972503618635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 142 (v := 157042042508689914922059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 33 (v := 158222634129407326225483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 26 (v := 159403225750124737528907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 21 (v := 170028550336581439259723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 42 (v := 171209141957298850563147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 60 (v := 172389733578016261866571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 163 (v := 173570325198733673169995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 160 (v := 226696948131017181824075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 12 (v := 227877539751734593127499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 90 (v := 231419314613886827037771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 6 (v := 232599906234604238341195) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12)]), (552, [(11, 12)]), (648, [(0, 9), (1, 11), (2, 12), (3, 12), (5, 8), (6, 7), (7, 12), (8, 9), (9, 11), (10, 11), (11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1544, [(0, 9), (1, 8), (2, 12), (3, 12), (5, 11), (6, 10), (7, 12), (8, 9), (10, 11)]), (1664, [(0, 2), (1, 9), (2, 7), (3, 10), (4, 7), (5, 6), (6, 12), (7, 11)]), (1672, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2384, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2416, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 23356953274211566667 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23356953274211566667) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23356953274211566667 keys moves eq walked)
end EmberLeaf1x32
namespace EmberLeaf1x33
def keys : List Nat := [37480241705645442123, 1218071862423056745547, 2398663483140468048971, 4759846724575290655819, 9482213207444935869515, 14204579690314581083211, 18926946173184226296907, 23649312656053871510603, 28371679138923516724299, 33094045621793161937995, 37816412104662807151691, 40177595346097629758539, 42538778587532452365387, 47261145070402097579083, 75595343967619968861259, 76775935588337380164683, 80317710450489614074955, 85040076933359259288651, 113374275830577130570827, 118096642313446775784523, 122819008796316420998219, 151153207693534292280395, 153514390934969114887243, 155875574176403937494091, 160597940659273582707787, 165320307142143227921483, 170042673625012873135179, 174765040107882518348875, 179487406590752163562571, 184209773073621808776267, 188932139556491453989963, 191293322797926276596811, 193654506039361099203659, 198376872522230744417355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 35 (v := 37480241705645442123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 38 (v := 1218071862423056745547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 18 (v := 2398663483140468048971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 128 (v := 4759846724575290655819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 95 (v := 9482213207444935869515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 168 (v := 14204579690314581083211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 120 (v := 18926946173184226296907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 104 (v := 23649312656053871510603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 103 (v := 28371679138923516724299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 24 (v := 33094045621793161937995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 186 (v := 37816412104662807151691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 129 (v := 40177595346097629758539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 117 (v := 42538778587532452365387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 0 (v := 47261145070402097579083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 92 (v := 75595343967619968861259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 153 (v := 76775935588337380164683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 28 (v := 80317710450489614074955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 106 (v := 85040076933359259288651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 19 (v := 113374275830577130570827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 159 (v := 118096642313446775784523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 106 (v := 122819008796316420998219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 80 (v := 151153207693534292280395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 10 (v := 153514390934969114887243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 33 (v := 155875574176403937494091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 75 (v := 160597940659273582707787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 134 (v := 165320307142143227921483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 95 (v := 170042673625012873135179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 117 (v := 174765040107882518348875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 101 (v := 179487406590752163562571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 62 (v := 184209773073621808776267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 2 (v := 188932139556491453989963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 176 (v := 191293322797926276596811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 120 (v := 193654506039361099203659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 47 (v := 198376872522230744417355) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (9, 10), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (9, 10), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (9, 10), (11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (288, [(4, 5), (9, 10), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (9, 10), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (9, 10), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (9, 10), (11, 12)]), (496, [(11, 12)]), (608, [(4, 5), (9, 10), (11, 12)]), (672, [(4, 5), (9, 10), (11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(4, 5), (9, 10), (11, 12)]), (1104, [(11, 12)]), (1168, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (9, 10), (11, 12)]), (2208, [(4, 5), (9, 10), (11, 12)]), (2272, [(4, 5), (9, 10), (11, 12)]), (2336, [(4, 5), (9, 10), (11, 12)]), (2400, [(4, 5), (9, 10), (11, 12)]), (2464, [(4, 5), (9, 10), (11, 12)]), (2528, [(4, 5), (9, 10), (11, 12)]), (2656, [(4, 5), (9, 10), (11, 12)]), (2720, [(4, 5), (9, 10), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2784, [(4, 5), (9, 10), (11, 12)])]
theorem walked : RowMask.check 37480241705645442123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37480241705645442123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37480241705645442123 keys moves eq walked)
end EmberLeaf1x33
