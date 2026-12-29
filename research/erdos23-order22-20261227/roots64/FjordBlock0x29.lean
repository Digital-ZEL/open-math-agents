import Batch005
import Batch012
import Batch016
import Batch022
import Batch027
import Batch032
import Batch038
import Batch042
import Batch045
import Batch050
import Batch054
import Batch055
import Batch059
import Batch062
import Batch074
import Batch078
import Batch083
import Batch088
import Batch092
import Batch096
import Batch103
import Batch114
import Batch119
import Batch120
import Batch123
import Batch125
import Batch129
import Batch132
import Batch134
import Batch135
import Batch138
import Batch141
import Batch143
import Batch144
import Batch166
import Batch175
import Batch180
import Batch185
import Batch197
import Batch201
import Batch203
import Batch205
import Batch233
import Batch234
import Batch240
import Batch243
import Batch245
import Batch248
import Batch250
import Batch251
import Batch253
import Batch256
import Batch284
import Batch285
import Batch287
import Batch288
import Batch289
import Batch291
import Batch292
import Batch294
import Batch295
import Batch305
import Batch306
import Batch309
import Batch311
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x26
def keys : List Nat := [11552595341044286539, 4733919078210689500235, 9456285561080334713931, 18901018526819625141323, 28345751492558915568715, 37790484458298205996107, 47235217424037496423499, 75569416321255367705675, 80291782804125012919371, 94458882252733948560459, 151127280047169691124811, 160572013012908981552203, 188906211910126852834379, 198350944875866143261771, 226685143773084014543947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 64 (v := 11552595341044286539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 90 (v := 4733919078210689500235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 12 (v := 9456285561080334713931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 72 (v := 18901018526819625141323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 122 (v := 28345751492558915568715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 14 (v := 37790484458298205996107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 18 (v := 47235217424037496423499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 45 (v := 75569416321255367705675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 48 (v := 80291782804125012919371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 52 (v := 94458882252733948560459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 158 (v := 151127280047169691124811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 4 (v := 160572013012908981552203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 177 (v := 188906211910126852834379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 186 (v := 198350944875866143261771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 136 (v := 226685143773084014543947) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 11552595341044286539 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11552595341044286539) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11552595341044286539 keys moves eq walked)
end FjordLeaf0x26
namespace FjordLeaf0x27
def keys : List Nat := [12705516845651133515, 2373888758280473740363, 4735071999715296347211, 7096255241150118954059, 9457438482584941560907, 11818621724019764167755, 18902171448324231988299, 21263354689759054595147, 28346904414063522415691, 30708087655498345022539, 37791637379802812843083, 40152820621237635449931, 47236370345542103270475, 49597553586976925877323, 75570569242759974552651, 77931752484194797159499, 80292935725629619766347, 82654118967064442373195, 94460035174238555407435, 96821218415673378014283, 151128432968674297971787, 160573165934413588399179, 188907364831631459681355, 198352097797370750108747, 226686296694588621390923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 117 (v := 12705516845651133515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 31 (v := 2373888758280473740363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 128 (v := 4735071999715296347211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 94 (v := 7096255241150118954059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 59 (v := 9457438482584941560907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 97 (v := 11818621724019764167755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 106 (v := 18902171448324231988299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 118 (v := 21263354689759054595147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 152 (v := 28346904414063522415691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 7 (v := 30708087655498345022539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 61 (v := 37791637379802812843083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 59 (v := 40152820621237635449931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 52 (v := 47236370345542103270475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 24 (v := 49597553586976925877323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 91 (v := 75570569242759974552651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 127 (v := 77931752484194797159499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 81 (v := 80292935725629619766347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 118 (v := 82654118967064442373195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 78 (v := 94460035174238555407435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 103 (v := 96821218415673378014283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 17 (v := 151128432968674297971787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 51 (v := 160573165934413588399179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 32 (v := 188907364831631459681355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 28 (v := 198352097797370750108747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 182 (v := 226686296694588621390923) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 12705516845651133515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12705516845651133515) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12705516845651133515 keys moves eq walked)
end FjordLeaf0x27
namespace FjordLeaf0x28
def keys : List Nat := [13858438350257980491, 9458591404089548407883, 18903324369828838835275, 28348057335568129262667, 37792790301307419690059, 47237523267046710117451, 75571722164264581399627, 94461188095743162254411, 151129585890178904818763, 188908517753136066528331, 226687449616093228237899]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 167 (v := 13858438350257980491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 91 (v := 9458591404089548407883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 129 (v := 18903324369828838835275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 172 (v := 28348057335568129262667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 104 (v := 37792790301307419690059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 79 (v := 47237523267046710117451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 128 (v := 75571722164264581399627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 96 (v := 94461188095743162254411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 62 (v := 151129585890178904818763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 70 (v := 188908517753136066528331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 26 (v := 226687449616093228237899) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13858438350257980491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13858438350257980491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13858438350257980491 keys moves eq walked)
end FjordLeaf0x28
namespace FjordLeaf0x29
def keys : List Nat := [14146668726409692235, 604442479085115343947, 1194738289443820995659, 2375329910161232299083, 3555921530878643602507, 4736513151596054905931, 5917104772313466209355, 7097696393030877512779, 8278288013748288816203, 9458879634465700119627, 10049175444824405771339, 10639471255183111423051, 11820062875900522726475, 13000654496617934029899, 18903612600204990547019, 19493908410563696198731, 21264795841639813153867, 23625979083074635760715, 25987162324509458367563, 28348345565944280974411, 30709528807379103581259, 37793078531683571401803, 38383374342042277053515, 38973670152400982705227, 40154261773118394008651, 41334853393835805312075, 42515445014553216615499, 43696036635270627918923, 44876628255988039222347, 46057219876705450525771, 47237811497422861829195, 48418403118140273132619, 49598994738857684436043, 50779586359575095739467, 75572010394640733111371, 77933193636075555718219, 80294376877510378325067, 82655560118945200931915, 94461476326119313966155, 96822659567554136573003, 99183842808988959179851, 101545026050423781786699, 151129874120555056530507, 152310465741272467833931, 153491057361989879137355, 154671648982707290440779, 155852240603424701744203, 157032832224142113047627, 158213423844859524351051, 159394015465576935654475, 188908805983512218240075, 190089397604229629543499, 191269989224947040846923, 192450580845664452150347, 193631172466381863453771, 194811764087099274757195, 195992355707816686060619, 226687737846469379949643, 229048921087904202556491, 231410104329339025163339, 233771287570773847770187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 183 (v := 14146668726409692235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 101 (v := 604442479085115343947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 12 (v := 1194738289443820995659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 53 (v := 2375329910161232299083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 133 (v := 3555921530878643602507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 146 (v := 4736513151596054905931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 112 (v := 5917104772313466209355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 113 (v := 7097696393030877512779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 165 (v := 8278288013748288816203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 99 (v := 9458879634465700119627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 68 (v := 10049175444824405771339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 165 (v := 10639471255183111423051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 111 (v := 11820062875900522726475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 74 (v := 13000654496617934029899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 140 (v := 18903612600204990547019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 122 (v := 19493908410563696198731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 130 (v := 21264795841639813153867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 118 (v := 23625979083074635760715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 168 (v := 25987162324509458367563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 176 (v := 28348345565944280974411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 15 (v := 30709528807379103581259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 120 (v := 37793078531683571401803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 63 (v := 38383374342042277053515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 99 (v := 38973670152400982705227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 73 (v := 40154261773118394008651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 152 (v := 41334853393835805312075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 34 (v := 42515445014553216615499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 53 (v := 43696036635270627918923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 9 (v := 44876628255988039222347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 73 (v := 46057219876705450525771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 87 (v := 47237811497422861829195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 92 (v := 48418403118140273132619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 31 (v := 49598994738857684436043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 101 (v := 50779586359575095739467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 140 (v := 75572010394640733111371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 136 (v := 77933193636075555718219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 95 (v := 80294376877510378325067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 125 (v := 82655560118945200931915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 104 (v := 94461476326119313966155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 108 (v := 96822659567554136573003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 93 (v := 99183842808988959179851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 69 (v := 101545026050423781786699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 78 (v := 151129874120555056530507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 184 (v := 152310465741272467833931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 61 (v := 153491057361989879137355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 52 (v := 154671648982707290440779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 17 (v := 155852240603424701744203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 109 (v := 157032832224142113047627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 174 (v := 158213423844859524351051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 9 (v := 159394015465576935654475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 85 (v := 188908805983512218240075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 148 (v := 190089397604229629543499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 149 (v := 191269989224947040846923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 73 (v := 192450580845664452150347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 64 (v := 193631172466381863453771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 41 (v := 194811764087099274757195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 144 (v := 195992355707816686060619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 36 (v := 226687737846469379949643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 140 (v := 229048921087904202556491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 176 (v := 231410104329339025163339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 75 (v := 233771287570773847770187) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (208, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (224, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (240, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (296, [(11, 12)]), (392, [(0, 7), (1, 11), (2, 12), (3, 11), (4, 12), (5, 10), (6, 8), (7, 11), (8, 11), (9, 12)]), (424, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(0, 7), (1, 10), (2, 12), (3, 12), (4, 10), (5, 11), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (664, [(11, 12)]), (680, [(11, 12)]), (696, [(11, 12)]), (704, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (720, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (736, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (752, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (2672, [(0, 12), (1, 4), (2, 9), (3, 11), (4, 5), (5, 6), (6, 8), (7, 10), (8, 12), (10, 12)])]
theorem walked : RowMask.check 14146668726409692235 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14146668726409692235) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14146668726409692235 keys moves eq walked)
end FjordLeaf0x29
