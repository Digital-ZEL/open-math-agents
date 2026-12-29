import Batch007
import Batch008
import Batch009
import Batch017
import Batch023
import Batch024
import Batch028
import Batch034
import Batch039
import Batch043
import Batch052
import Batch060
import Batch075
import Batch076
import Batch080
import Batch084
import Batch089
import Batch091
import Batch093
import Batch116
import Batch117
import Batch124
import Batch130
import Batch134
import Batch168
import Batch169
import Batch173
import Batch176
import Batch177
import Batch182
import Batch184
import Batch185
import Batch186
import Batch198
import Batch200
import Batch201
import Batch204
import Batch205
import Batch215
import Batch217
import Batch219
import Batch220
import Batch235
import Batch237
import Batch244
import Batch249
import Batch252
import Batch257
import Batch267
import Batch268
import Batch271
import Batch273
import Batch274
import Batch285
import Batch286
import Batch288
import Batch291
import Batch292
import Batch307
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x23
def keys : List Nat := [21910321701304337483, 2383093563136126944331, 18911376253179885192267, 21272559494614707799115, 75579774047615627756619, 77940957289050450363467, 94469239979094208611403, 96830423220529031218251, 151137637773529951175755, 170027103705008532030539, 226695501499444274594891, 245584967430922855449675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 123 (v := 21910321701304337483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 60 (v := 2383093563136126944331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 108 (v := 18911376253179885192267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 21 (v := 21272559494614707799115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 40 (v := 75579774047615627756619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 8 (v := 77940957289050450363467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 8 (v := 94469239979094208611403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 128 (v := 96830423220529031218251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 187 (v := 151137637773529951175755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 162 (v := 170027103705008532030539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 106 (v := 226695501499444274594891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 113 (v := 245584967430922855449675) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (11, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (160, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12)]), (1120, [(0, 6), (4, 11), (5, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 21910321701304337483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21910321701304337483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21910321701304337483 keys moves eq walked)
end CedarLeaf3x23
namespace CedarLeaf3x24
def keys : List Nat := [36898301261193348171, 75594762027175516767307, 151152625753089840186443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 174 (v := 36898301261193348171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 59 (v := 75594762027175516767307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 27 (v := 151152625753089840186443) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36898301261193348171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36898301261193348171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36898301261193348171 keys moves eq walked)
end CedarLeaf3x24
namespace CedarLeaf3x25
def keys : List Nat := [37474762013496771659, 1218066382730908075083, 2398658003448319378507, 4759841244883141985355, 7121024486317964592203, 9482207727752787199051, 11843390969187609805899, 18926940693492077626443, 21288123934926900233291, 23649307176361722840139, 26010490417796545446987, 37816406624970658481227, 40177589866405481088075, 42538773107840303694923, 44899956349275126301771, 75595338487927820190795, 76775930108645231494219, 77956521729362642797643, 80317704970797465404491, 82678888212232288011339, 94484804419406401045579, 96845987660841223652427, 99207170902276046259275, 101568354143710868866123, 113374270350884981900363, 115735453592319804507211, 118096636833754627114059, 120457820075189449720907, 151153202213842143609931, 153514385455276966216779, 155875568696711788823627, 158236751938146611430475, 170042668145320724464715, 172403851386755547071563, 174765034628190369678411, 177126217869625192285259, 188932134076799305319499, 191293317318234127926347, 193654500559668950533195, 196015683801103773140043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 30 (v := 37474762013496771659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 34 (v := 1218066382730908075083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 13 (v := 2398658003448319378507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 124 (v := 4759841244883141985355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 129 (v := 7121024486317964592203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 92 (v := 9482207727752787199051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 141 (v := 11843390969187609805899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 116 (v := 18926940693492077626443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 115 (v := 21288123934926900233291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 101 (v := 23649307176361722840139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 46 (v := 26010490417796545446987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 182 (v := 37816406624970658481227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 128 (v := 40177589866405481088075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 113 (v := 42538773107840303694923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 138 (v := 44899956349275126301771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 88 (v := 75595338487927820190795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 149 (v := 76775930108645231494219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 47 (v := 77956521729362642797643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 24 (v := 80317704970797465404491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 186 (v := 82678888212232288011339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 131 (v := 94484804419406401045579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 148 (v := 96845987660841223652427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 23 (v := 99207170902276046259275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 85 (v := 101568354143710868866123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 15 (v := 113374270350884981900363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 51 (v := 115735453592319804507211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 155 (v := 118096636833754627114059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 125 (v := 120457820075189449720907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 75 (v := 151153202213842143609931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 5 (v := 153514385455276966216779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 29 (v := 155875568696711788823627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 65 (v := 158236751938146611430475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 91 (v := 170042668145320724464715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 75 (v := 172403851386755547071563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 114 (v := 174765034628190369678411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 158 (v := 177126217869625192285259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 190 (v := 188932134076799305319499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 175 (v := 191293317318234127926347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 116 (v := 193654500559668950533195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 155 (v := 196015683801103773140043) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1296, [(11, 12)]), (1328, [(11, 12)]), (1360, [(11, 12)]), (1392, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2272, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37474762013496771659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37474762013496771659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37474762013496771659 keys moves eq walked)
end CedarLeaf3x25
namespace CedarLeaf3x26
def keys : List Nat := [38051222765800195147, 2399234464200622801995, 4760417705635445408843, 18927517154244381049931, 23649883637114026263627, 37816983085722961904715, 42539349568592607118411, 75595914948680123614283, 77957098190114946221131, 80318281431549768827979, 94485380880158704469067, 99207747363028349682763, 113374846811637285323851, 118097213294506930537547, 151153778674594447033419, 155876145157464092247115, 170043244606073027888203, 174765611088942673101899, 188932710537551608742987, 193655077020421253956683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 66 (v := 38051222765800195147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 49 (v := 2399234464200622801995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 157 (v := 4760417705635445408843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 145 (v := 18927517154244381049931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 125 (v := 23649883637114026263627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 20 (v := 37816983085722961904715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 140 (v := 42539349568592607118411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 111 (v := 75595914948680123614283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 61 (v := 77957098190114946221131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 45 (v := 80318281431549768827979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 141 (v := 94485380880158704469067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 31 (v := 99207747363028349682763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 33 (v := 113374846811637285323851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 170 (v := 118097213294506930537547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 110 (v := 151153778674594447033419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 61 (v := 155876145157464092247115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 119 (v := 170043244606073027888203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 135 (v := 174765611088942673101899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 28 (v := 188932710537551608742987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 143 (v := 193655077020421253956683) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (160, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (1568, [(11, 12)]), (1632, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 38051222765800195147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38051222765800195147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38051222765800195147 keys moves eq walked)
end CedarLeaf3x26
namespace CedarLeaf3x27
def keys : List Nat := [38627683518103618635, 1219219304235514922059, 2399810924952926225483, 3580402545670337528907, 4760994166387748832331, 5941585787105160135755, 7122177407822571439179, 9483360649257394046027, 11844543890692216652875, 18928093614996684473419, 20108685235714095776843, 21289276856431507080267, 23650460097866329687115, 24831051718583740990539, 26011643339301152293963, 37817559546475265328203, 40178742787910087935051, 42539926029344910541899, 44901109270779733148747, 75596491409432427037771, 76777083030149838341195, 77957674650867249644619, 79138266271584660948043, 80318857892302072251467, 81499449513019483554891, 82680041133736894858315, 94485957340911007892555, 95666548961628419195979, 96847140582345830499403, 99208323823780653106251, 100388915444498064409675, 101569507065215475713099, 113375423272389588747339, 115736606513824411354187, 118097789755259233961035, 120458972996694056567883, 151154355135346750456907, 155876721618216395670603, 160599088101086040884299, 170043821066825331311691, 174766187549694976525387, 188933286998303912166475, 193655653481173557380171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 88 (v := 38627683518103618635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 68 (v := 1219219304235514922059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 66 (v := 2399810924952926225483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 79 (v := 3580402545670337528907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 175 (v := 4760994166387748832331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 48 (v := 5941585787105160135755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 156 (v := 7122177407822571439179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 131 (v := 9483360649257394046027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 165 (v := 11844543890692216652875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 161 (v := 18928093614996684473419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 147 (v := 20108685235714095776843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 134 (v := 21289276856431507080267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 138 (v := 23650460097866329687115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 95 (v := 24831051718583740990539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 58 (v := 26011643339301152293963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 33 (v := 37817559546475265328203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 148 (v := 40178742787910087935051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 150 (v := 42539926029344910541899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 154 (v := 44901109270779733148747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 125 (v := 75596491409432427037771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 170 (v := 76777083030149838341195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 75 (v := 77957674650867249644619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 52 (v := 79138266271584660948043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 57 (v := 80318857892302072251467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 110 (v := 81499449513019483554891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 3 (v := 82680041133736894858315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 151 (v := 94485957340911007892555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 117 (v := 95666548961628419195979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 151 (v := 96847140582345830499403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 38 (v := 99208323823780653106251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 0 (v := 100388915444498064409675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 86 (v := 101569507065215475713099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 41 (v := 113375423272389588747339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 53 (v := 115736606513824411354187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 174 (v := 118097789755259233961035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 126 (v := 120458972996694056567883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 132 (v := 151154355135346750456907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 79 (v := 155876721618216395670603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 107 (v := 160599088101086040884299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 135 (v := 170043821066825331311691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 148 (v := 174766187549694976525387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 40 (v := 188933286998303912166475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 152 (v := 193655653481173557380171) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(11, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1392, [(11, 12)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 38627683518103618635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38627683518103618635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38627683518103618635 keys moves eq walked)
end CedarLeaf3x27
