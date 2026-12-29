import Batch007
import Batch016
import Batch023
import Batch028
import Batch033
import Batch038
import Batch043
import Batch046
import Batch075
import Batch084
import Batch115
import Batch120
import Batch123
import Batch124
import Batch125
import Batch129
import Batch132
import Batch134
import Batch135
import Batch149
import Batch152
import Batch167
import Batch173
import Batch181
import Batch184
import Batch235
import Batch241
import Batch248
import Batch250
import Batch267
import Batch307
import Batch309
import Batch312
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x20
def keys : List Nat := [19627953955776431179, 2380811195390599038027, 4741994436825421644875, 18909093885434357285963, 37798559816912938140747, 40159743058347760747595, 42520926299782583354443, 56688025748391518995531, 75577491679870099850315, 80299858162739745064011, 151135355405784423269451, 155857721888654068483147, 170024821337263004124235, 226693219131698746688587, 231415585614568391902283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 33 (v := 19627953955776431179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 14 (v := 2380811195390599038027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 90 (v := 4741994436825421644875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 41 (v := 18909093885434357285963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 116 (v := 37798559816912938140747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 180 (v := 40159743058347760747595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 147 (v := 42520926299782583354443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 105 (v := 56688025748391518995531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 146 (v := 75577491679870099850315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 15 (v := 80299858162739745064011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 103 (v := 151135355405784423269451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 129 (v := 155857721888654068483147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 99 (v := 170024821337263004124235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 28 (v := 226693219131698746688587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 72 (v := 231415585614568391902283) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(6, 7)]), (160, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (384, [(6, 7)]), (416, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(6, 7)]), (672, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(11, 12)]), (896, [(6, 7)]), (928, [(11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(11, 12)]), (1152, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19627953955776431179 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19627953955776431179) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19627953955776431179 keys moves eq walked)
end CedarLeaf1x20
namespace CedarLeaf1x21
def keys : List Nat := [19916184331928142923, 1200507805049339446347, 2381099425766750749771, 3561691046484162053195, 4742282667201573356619, 5922874287918984660043, 7103465908636395963467, 8284057529353807266891, 18909382115810508997707, 21270565357245331604555, 37798848047289089852491, 38979439668006501155915, 40160031288723912459339, 41340622909441323762763, 42521214530158735066187, 43701806150876146369611, 44882397771593557673035, 46062989392310968976459, 56688313978767670707275, 59049497220202493314123, 75577779910246251562059, 76758371530963662865483, 80300146393115896775755, 81480738013833308079179, 151135643636160574981195, 152316235256877986284619, 155858010119030220194891, 157038601739747631498315, 170025109567639155835979, 226693507362074898400331, 227874098982792309703755, 231415873844944543614027, 232596465465661954917451]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 47 (v := 19916184331928142923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 119 (v := 1200507805049339446347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 28 (v := 2381099425766750749771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 1 (v := 3561691046484162053195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 103 (v := 4742282667201573356619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 165 (v := 5922874287918984660043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 10 (v := 7103465908636395963467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 6 (v := 8284057529353807266891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 52 (v := 18909382115810508997707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 4 (v := 21270565357245331604555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 128 (v := 37798848047289089852491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 139 (v := 38979439668006501155915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 191 (v := 40160031288723912459339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 169 (v := 41340622909441323762763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 158 (v := 42521214530158735066187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 70 (v := 43701806150876146369611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 68 (v := 44882397771593557673035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 84 (v := 46062989392310968976459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 110 (v := 56688313978767670707275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 91 (v := 59049497220202493314123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 159 (v := 75577779910246251562059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 101 (v := 76758371530963662865483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 27 (v := 80300146393115896775755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 71 (v := 81480738013833308079179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 117 (v := 151135643636160574981195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 32 (v := 152316235256877986284619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 142 (v := 155858010119030220194891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 139 (v := 157038601739747631498315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 110 (v := 170025109567639155835979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 37 (v := 226693507362074898400331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 7 (v := 227874098982792309703755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 80 (v := 231415873844944543614027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 3 (v := 232596465465661954917451) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(8, [(1, 3), (4, 5), (8, 11), (9, 12)]), (24, [(11, 12)]), (40, [(1, 3), (2, 3), (4, 5), (8, 11), (9, 12), (10, 11), (11, 12)]), (56, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (264, [(1, 3), (4, 5), (8, 11), (9, 12)]), (296, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (520, [(1, 3), (4, 5), (8, 11), (9, 12)]), (536, [(11, 12)]), (552, [(1, 3), (2, 3), (4, 5), (8, 11), (9, 12), (10, 11), (11, 12)]), (568, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (776, [(1, 3), (4, 5), (8, 11), (9, 12)]), (808, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1032, [(1, 3), (4, 5), (8, 11), (9, 12)]), (1048, [(11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19916184331928142923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19916184331928142923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19916184331928142923 keys moves eq walked)
end CedarLeaf1x21
namespace CedarLeaf1x22
def keys : List Nat := [20204414708079854667, 1200796035425491158091, 2381387656142902461515, 3561979276860313764939, 4742570897577725068363, 5923162518295136371787, 7103754139012547675211, 18909670346186660709451, 21270853587621483316299, 37799136277665241564235, 38979727898382652867659, 40160319519100064171083, 41340911139817475474507, 42521502760534886777931, 43702094381252298081355, 44882686001969709384779, 56688602209143822419019, 59049785450578645025867, 75578068140622403273803, 76758659761339814577227, 80300434623492048487499, 81481026244209459790923, 151135931866536726692939, 155858298349406371906635, 170025397798015307547723, 226693795592451050112075, 231416162075320695325771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 54 (v := 20204414708079854667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 126 (v := 1200796035425491158091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 34 (v := 2381387656142902461515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 8 (v := 3561979276860313764939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 109 (v := 4742570897577725068363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 171 (v := 5923162518295136371787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 15 (v := 7103754139012547675211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 58 (v := 18909670346186660709451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 8 (v := 21270853587621483316299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 135 (v := 37799136277665241564235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 145 (v := 38979727898382652867659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 4 (v := 40160319519100064171083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 174 (v := 41340911139817475474507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 164 (v := 42521502760534886777931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 75 (v := 43702094381252298081355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 72 (v := 44882686001969709384779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 114 (v := 56688602209143822419019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 94 (v := 59049785450578645025867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 165 (v := 75578068140622403273803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 104 (v := 76758659761339814577227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 33 (v := 80300434623492048487499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 74 (v := 81481026244209459790923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 124 (v := 151135931866536726692939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 148 (v := 155858298349406371906635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 116 (v := 170025397798015307547723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 42 (v := 226693795592451050112075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 85 (v := 231416162075320695325771) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (624, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 20204414708079854667 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20204414708079854667) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20204414708079854667 keys moves eq walked)
end CedarLeaf1x22
