import Batch007
import Batch023
import Batch033
import Batch043
import Batch051
import Batch060
import Batch097
import Batch103
import Batch115
import Batch116
import Batch123
import Batch124
import Batch129
import Batch134
import Batch139
import Batch143
import Batch157
import Batch159
import Batch167
import Batch168
import Batch188
import Batch206
import Batch207
import Batch235
import Batch236
import Batch248
import Batch256
import Batch257
import Batch277
import Batch307
import Batch315
import Batch321
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group11
import Group12
import Group13
import Group14
import Group15
import Group16
import Group17
import Group18
import Group19
import Group20
import Group21
import Group23
import Group24
import Group25
import Group26
import Group28
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf7x23
def keys : List Nat := [19621340667139097675, 2380804582101961704523, 4741987823536784311371, 9464354306406429525067, 28353820237885010379851, 37798553203624300807243, 40159736445059123414091, 42520919686493946020939, 47243286169363591234635, 66132752100842172089419, 75577485066581462516811, 85022218032320752944203, 103911683963799333798987, 151135348792495785935947, 155857715275365431149643, 160580081758235076363339, 179469547689713657218123, 226693212518410109355083, 236137945484149399782475, 255027411415627980637259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 27 (v := 19621340667139097675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 8 (v := 2380804582101961704523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 84 (v := 4741987823536784311371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 27 (v := 9464354306406429525067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 83 (v := 28353820237885010379851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 112 (v := 37798553203624300807243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 177 (v := 40159736445059123414091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 143 (v := 42520919686493946020939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 3 (v := 47243286169363591234635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 47 (v := 66132752100842172089419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 140 (v := 75577485066581462516811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 138 (v := 85022218032320752944203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 191 (v := 103911683963799333798987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 97 (v := 151135348792495785935947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 123 (v := 155857715275365431149643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 111 (v := 160580081758235076363339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 2 (v := 179469547689713657218123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 22 (v := 226693212518410109355083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 5 (v := 236137945484149399782475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 35 (v := 255027411415627980637259) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(11, 12)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (2240, [(5, 6), (11, 12)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2496, [(5, 6), (11, 12)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 19621340667139097675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19621340667139097675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19621340667139097675 keys moves eq walked)
end DeltaLeaf7x23
namespace DeltaLeaf7x24
def keys : List Nat := [19909571043290809419, 610205381401996461131, 1200501191760702112843, 2381092812478113416267, 3561684433195524719691, 4742276053912936023115, 5332571864271641674827, 5922867674630347326539, 7103459295347758629963, 8284050916065169933387, 9464642536782581236811, 10645234157499992540235, 11825825778217403843659, 13006417398934815147083, 14187009019652226450507, 15367600640369637753931, 16548192261087049057355, 17728783881804460360779, 28354108468261162091595, 29534700088978573395019, 30715291709695984698443, 31895883330413396001867, 33076474951130807305291, 34257066571848218608715, 35437658192565629912139, 36618249813283041215563, 37798841434000452518987, 38389137244359158170699, 40160024675435275125835, 42521207916870097732683, 43111503727228803384395, 44882391158304920339531, 47243574399739742946379, 49604757641174565553227, 51965940882609388160075, 54327124124044210766923, 66133040331218323801163, 68494223572653146408011, 70855406814087969014859, 73216590055522791621707, 75577773296957614228555, 76758364917675025531979, 85022506262696904655947, 86203097883414315959371, 103911972194175485510731, 105092563814892896814155, 151135637022871937647691, 152316228643589348951115, 155858003505741582861387, 157038595126458994164811, 160580369988611228075083, 161760961609328639378507, 165302736471480873288779, 166483328092198284592203, 179469835920089808929867, 180650427540807220233291, 184192202402959454143563, 185372794023676865446987, 226693500748786261066827, 227874092369503672370251, 236138233714525551494219, 237318825335242962797643, 255027699646004132349003, 256208291266721543652427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 46 (v := 19909571043290809419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 93 (v := 610205381401996461131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 51 (v := 1200501191760702112843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 33 (v := 2381092812478113416267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 21 (v := 3561684433195524719691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 81 (v := 4742276053912936023115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 5 (v := 5332571864271641674827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 45 (v := 5922867674630347326539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 6 (v := 7103459295347758629963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 60 (v := 8284050916065169933387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 5 (v := 9464642536782581236811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 51 (v := 10645234157499992540235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 92 (v := 11825825778217403843659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 32 (v := 13006417398934815147083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 60 (v := 14187009019652226450507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 82 (v := 15367600640369637753931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 8 (v := 16548192261087049057355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 31 (v := 17728783881804460360779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 17 (v := 28354108468261162091595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 45 (v := 29534700088978573395019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 72 (v := 30715291709695984698443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 95 (v := 31895883330413396001867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 13 (v := 33076474951130807305291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 28 (v := 34257066571848218608715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 42 (v := 35437658192565629912139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 55 (v := 36618249813283041215563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 0 (v := 37798841434000452518987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 30 (v := 38389137244359158170699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 77 (v := 40160024675435275125835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 44 (v := 42521207916870097732683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 62 (v := 43111503727228803384395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 1 (v := 44882391158304920339531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 36 (v := 47243574399739742946379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 76 (v := 49604757641174565553227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 4 (v := 51965940882609388160075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 17 (v := 54327124124044210766923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 92 (v := 66133040331218323801163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 8 (v := 68494223572653146408011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 19 (v := 70855406814087969014859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 31 (v := 73216590055522791621707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 75 (v := 75577773296957614228555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 28 (v := 76758364917675025531979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 91 (v := 85022506262696904655947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 13 (v := 86203097883414315959371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 23 (v := 103911972194175485510731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 33 (v := 105092563814892896814155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 35 (v := 151135637022871937647691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 88 (v := 152316228643589348951115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 92 (v := 155858003505741582861387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 32 (v := 157038595126458994164811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 95 (v := 160580369988611228075083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 20 (v := 161760961609328639378507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 62 (v := 165302736471480873288779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group26.checked 72 (v := 166483328092198284592203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 11 (v := 179469835920089808929867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 22 (v := 180650427540807220233291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 41 (v := 184192202402959454143563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 44 (v := 185372794023676865446987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 31 (v := 226693500748786261066827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 51 (v := 227874092369503672370251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 17 (v := 236138233714525551494219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 23 (v := 237318825335242962797643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 41 (v := 255027699646004132349003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 43 (v := 256208291266721543652427) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (552, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 7), (5, 8), (6, 12), (7, 8), (8, 11), (9, 10), (10, 11), (11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (3328, [(7, 8)]), (3344, [(7, 8)])]
theorem walked : RowMask.check 19909571043290809419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19909571043290809419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19909571043290809419 keys moves eq walked)
end DeltaLeaf7x24
namespace DeltaLeaf7x25
def keys : List Nat := [21927183676352791627, 2383110425111175398475, 7105476907980820612171, 9466660149415643219019, 11827843390850465825867, 28356126080894224073803, 30717309322329046680651, 37800859046633514501195, 40162042288068337108043, 44884408770937982321739, 47245592012372804928587, 49606775253807627535435, 66135057943851385783371, 68496241185286208390219, 75579790909590676210763, 85024523875329966638155, 103913989806808547492939, 151137654635504999629899, 160582387601244290057291, 179471853532722870912075, 226695518361419323049035, 236140251327158613476427, 255029717258637194331211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 133 (v := 21927183676352791627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 70 (v := 2383110425111175398475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 46 (v := 7105476907980820612171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 121 (v := 9466660149415643219019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 47 (v := 11827843390850465825867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 162 (v := 28356126080894224073803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 117 (v := 30717309322329046680651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 1 (v := 37800859046633514501195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 32 (v := 40162042288068337108043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 94 (v := 44884408770937982321739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 73 (v := 47245592012372804928587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 131 (v := 49606775253807627535435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 86 (v := 66135057943851385783371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 94 (v := 68496241185286208390219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 50 (v := 75579790909590676210763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 191 (v := 85024523875329966638155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 36 (v := 103913989806808547492939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 5 (v := 151137654635504999629899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 8 (v := 160582387601244290057291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 75 (v := 179471853532722870912075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 116 (v := 226695518361419323049035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 57 (v := 236140251327158613476427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 71 (v := 255029717258637194331211) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1280, [(7, 8)]), (2304, [(7, 8)]), (3328, [(7, 8)])]
theorem walked : RowMask.check 21927183676352791627 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21927183676352791627) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21927183676352791627 keys moves eq walked)
end DeltaLeaf7x25
