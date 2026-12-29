import Batch007
import Batch012
import Batch016
import Batch022
import Batch023
import Batch027
import Batch033
import Batch038
import Batch042
import Batch043
import Batch046
import Batch051
import Batch054
import Batch059
import Batch060
import Batch065
import Batch069
import Batch075
import Batch078
import Batch080
import Batch088
import Batch091
import Batch097
import Batch099
import Batch115
import Batch119
import Batch120
import Batch123
import Batch129
import Batch132
import Batch134
import Batch138
import Batch139
import Batch143
import Batch167
import Batch173
import Batch180
import Batch181
import Batch184
import Batch197
import Batch203
import Batch235
import Batch241
import Batch243
import Batch248
import Batch250
import Batch252
import Batch256
import Batch260
import Batch262
import Batch267
import Batch270
import Batch273
import Batch274
import Batch276
import Batch277
import Batch306
import Batch307
import Batch312
import Batch318
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf0x25
def keys : List Nat := [19047148075270734923, 1199638768792682038347, 2380230389510093341771, 4741413630944915948619, 7102596872379738555467, 9463780113814561162315, 11824963355249383769163, 14186146596684206376011, 18908513079553851589707, 23630879562423496803403, 28353246045293142017099, 37797979011032432444491, 38978570631749843747915, 40159162252467255051339, 42520345493902077658187, 44881528735336900265035, 47242711976771722871883, 49603895218206545478731, 75576910873989594154059, 76757502494707005457483, 80299277356859239367755, 94466376805468175008843, 99188743288337820222539, 151134774599903917573195, 153495957841338740180043, 155857141082773562786891, 158218324324208385393739, 160579507565643208000587, 162940690807078030607435, 170024240531382498427979, 174746607014252143641675, 179468973497121788855371, 226692638325818240992331, 231415004808687886206027, 245582104257296821847115, 250304470740166467060811]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 0 (v := 19047148075270734923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 99 (v := 1199638768792682038347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 173 (v := 2380230389510093341771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 62 (v := 4741413630944915948619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 182 (v := 7102596872379738555467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 4 (v := 9463780113814561162315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 186 (v := 11824963355249383769163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 46 (v := 14186146596684206376011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 17 (v := 18908513079553851589707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 158 (v := 23630879562423496803403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 64 (v := 28353246045293142017099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 89 (v := 37797979011032432444491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 126 (v := 38978570631749843747915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 156 (v := 40159162252467255051339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 124 (v := 42520345493902077658187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 54 (v := 44881528735336900265035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 177 (v := 47242711976771722871883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 90 (v := 49603895218206545478731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 116 (v := 75576910873989594154059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 93 (v := 76757502494707005457483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 182 (v := 80299277356859239367755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 150 (v := 94466376805468175008843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 122 (v := 99188743288337820222539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 71 (v := 151134774599903917573195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 122 (v := 153495957841338740180043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 101 (v := 155857141082773562786891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 25 (v := 158218324324208385393739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 90 (v := 160579507565643208000587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 59 (v := 162940690807078030607435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 75 (v := 170024240531382498427979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 52 (v := 174746607014252143641675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 177 (v := 179468973497121788855371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 191 (v := 226692638325818240992331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 48 (v := 231415004808687886206027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 70 (v := 245582104257296821847115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 187 (v := 250304470740166467060811) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (224, [(0, 7), (1, 2), (3, 12), (5, 10), (8, 9)]), (272, [(11, 12)]), (336, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (1104, [(11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (2240, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2272, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (10, 11), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)])]
theorem walked : RowMask.check 19047148075270734923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19047148075270734923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19047148075270734923 keys moves eq walked)
end EmberLeaf0x25
namespace EmberLeaf0x26
def keys : List Nat := [19623608827574158411, 2380806850262396765259, 4741990091697219372107, 9464356574566864585803, 14186723057436509799499, 18909089540306155013195, 23631456023175800226891, 28353822506045445440587, 37798555471784735867979, 42520921954654381081675, 47243288437524026295371, 75577487334741897577547, 80299853817611542791243, 94466953266220478432331, 99189319749090123646027, 151135351060656220996683, 155857717543525866210379, 160580084026395511424075, 165302450509265156637771, 170024816992134801851467, 174747183475004447065163, 179469549957874092278859, 226693214786570544415819, 231415581269440189629515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 30 (v := 19623608827574158411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 11 (v := 2380806850262396765259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 87 (v := 4741990091697219372107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 30 (v := 9464356574566864585803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 63 (v := 14186723057436509799499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 38 (v := 18909089540306155013195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 175 (v := 23631456023175800226891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 86 (v := 28353822506045445440587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 115 (v := 37798555471784735867979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 146 (v := 42520921954654381081675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 6 (v := 47243288437524026295371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 143 (v := 75577487334741897577547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 12 (v := 80299853817611542791243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 159 (v := 94466953266220478432331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 130 (v := 99189319749090123646027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 100 (v := 151135351060656220996683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 126 (v := 155857717543525866210379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 114 (v := 160580084026395511424075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 97 (v := 165302450509265156637771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 96 (v := 170024816992134801851467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 69 (v := 174747183475004447065163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 5 (v := 179469549957874092278859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 25 (v := 226693214786570544415819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 69 (v := 231415581269440189629515) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (544, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3328, [(0, 10), (1, 5), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)]), (3392, [(0, 10), (1, 5), (2, 9), (3, 12), (4, 12), (5, 7), (6, 8), (7, 11), (8, 10), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 19623608827574158411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19623608827574158411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19623608827574158411 keys moves eq walked)
end EmberLeaf0x26
namespace EmberLeaf0x27
def keys : List Nat := [19911839203725870155, 610207649562431521867, 1200503459921137173579, 2381095080638548477003, 3561686701355959780427, 4742278322073371083851, 5922869942790782387275, 7103461563508193690699, 8284053184225604994123, 9464644804943016297547, 10054940615301721949259, 11825828046377838904395, 14187011287812661511243, 16548194529247484118091, 18909377770682306724939, 19499673581041012376651, 20089969391399718028363, 23631744253551951938635, 24812335874269363242059, 28354110736421597152331, 28944406546780302804043, 37798843702160887579723, 38389139512519593231435, 38979435322878298883147, 42521210185030532793419, 43701801805747944096843, 47243576667900178007115, 75577775565118049289291, 76758367185835460592715, 80300142047987694502987, 81480733668705105806411, 151135639291032372708427, 152316230911749784011851, 155858005773902017922123, 157038597394619429225547, 160580372256771663135819, 165302738739641308349515, 170025105222510953563211, 171205696843228364866635, 174747471705380598776907, 175928063326098010080331, 179469838188250243990603]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 44 (v := 19911839203725870155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 137 (v := 610207649562431521867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 116 (v := 1200503459921137173579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 25 (v := 2381095080638548477003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 190 (v := 3561686701355959780427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 100 (v := 4742278322073371083851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 163 (v := 5922869942790782387275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 7 (v := 7103461563508193690699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 4 (v := 8284053184225604994123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 42 (v := 9464644804943016297547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 76 (v := 10054940615301721949259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 9 (v := 11825828046377838904395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 73 (v := 14187011287812661511243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 54 (v := 16548194529247484118091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 49 (v := 18909377770682306724939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 131 (v := 19499673581041012376651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 82 (v := 20089969391399718028363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 183 (v := 23631744253551951938635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 57 (v := 24812335874269363242059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 98 (v := 28354110736421597152331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 171 (v := 28944406546780302804043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 127 (v := 37798843702160887579723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 94 (v := 38389139512519593231435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 138 (v := 38979435322878298883147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 157 (v := 42521210185030532793419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 69 (v := 43701801805747944096843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 16 (v := 47243576667900178007115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 156 (v := 75577775565118049289291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 98 (v := 76758367185835460592715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 24 (v := 80300142047987694502987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 69 (v := 81480733668705105806411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 114 (v := 151135639291032372708427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 29 (v := 152316230911749784011851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 139 (v := 155858005773902017922123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 137 (v := 157038597394619429225547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 126 (v := 160580372256771663135819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 107 (v := 165302738739641308349515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 107 (v := 170025105222510953563211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 34 (v := 171205696843228364866635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 77 (v := 174747471705380598776907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 45 (v := 175928063326098010080331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 17 (v := 179469838188250243990603) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (168, [(11, 12)]), (280, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (536, [(11, 12)]), (544, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (6, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (560, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (568, [(11, 12)]), (608, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (624, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (648, [(0, 3), (1, 10), (2, 11), (4, 12), (5, 6), (7, 9), (8, 9), (9, 10), (10, 11), (11, 12)]), (672, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (680, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 4), (4, 12), (5, 10), (6, 7), (8, 9), (9, 12), (11, 12)]), (736, [(0, 5), (1, 8), (2, 10), (3, 11), (4, 5), (5, 12), (6, 9), (7, 8), (8, 10), (9, 11), (10, 12)]), (1280, [(0, 10), (1, 5), (2, 9), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (9, 10), (11, 12)]), (1296, [(0, 10), (1, 5), (2, 9), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (9, 10), (11, 12)]), (1344, [(0, 10), (1, 5), (2, 9), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (9, 10), (11, 12)]), (1360, [(0, 10), (1, 5), (2, 9), (4, 12), (5, 7), (6, 11), (7, 8), (8, 10), (9, 10), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 12), (5, 10), (6, 7), (9, 12), (11, 12)]), (3072, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3088, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3136, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3152, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3328, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3344, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3392, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)]), (3408, [(0, 10), (1, 3), (2, 5), (3, 9), (4, 7), (5, 12), (6, 11), (7, 10), (8, 9), (9, 12)])]
theorem walked : RowMask.check 19911839203725870155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19911839203725870155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19911839203725870155 keys moves eq walked)
end EmberLeaf0x27
