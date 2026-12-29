import Batch006
import Batch022
import Batch032
import Batch050
import Batch059
import Batch074
import Batch083
import Batch088
import Batch097
import Batch103
import Batch114
import Batch115
import Batch123
import Batch129
import Batch138
import Batch143
import Batch166
import Batch167
import Batch175
import Batch180
import Batch197
import Batch201
import Batch203
import Batch234
import Batch248
import Batch285
import Batch291
import Batch306
import Batch312
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group12
import Group13
import Group14
import Group15
import Group17
import Group18
import Group19
import Group20
import Group21
import Group23
import Group24
import Group25
import Group28
import Group29
import Group30
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x30
def keys : List Nat := [15011359854864827467, 2376194601289687434315, 4737377842724510041163, 9459744325594155254859, 11820927567028977861707, 18904477291333445682251, 21265660532768268289099, 23626843774203090895947, 28349210257072736109643, 30710393498507558716491, 37793943222812026537035, 40155126464246849143883, 42516309705681671750731, 47238676188551316964427, 49599859429986139571275, 75572875085769188246603, 77934058327204010853451, 80295241568638833460299, 94462341017247769101387, 96823524258682591708235, 99184707500117414315083, 151130738811683511665739, 155853105294553156879435, 188909670674640673375307, 193632037157510318589003, 226688602537597835084875, 231410969020467480298571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 32 (v := 15011359854864827467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 94 (v := 2376194601289687434315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 183 (v := 4737377842724510041163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 126 (v := 9459744325594155254859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 137 (v := 11820927567028977861707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 159 (v := 18904477291333445682251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 146 (v := 21265660532768268289099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 131 (v := 23626843774203090895947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 5 (v := 28349210257072736109643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 36 (v := 30710393498507558716491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 157 (v := 37793943222812026537035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 100 (v := 40155126464246849143883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 64 (v := 42516309705681671750731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 114 (v := 47238676188551316964427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 51 (v := 49599859429986139571275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 174 (v := 75572875085769188246603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 152 (v := 77934058327204010853451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 125 (v := 80295241568638833460299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 118 (v := 94462341017247769101387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 117 (v := 96823524258682591708235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 102 (v := 99184707500117414315083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 117 (v := 151130738811683511665739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 53 (v := 155853105294553156879435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 119 (v := 188909670674640673375307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 91 (v := 193632037157510318589003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 66 (v := 226688602537597835084875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 10 (v := 231410969020467480298571) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (736, [(11, 12)]), (1120, [(11, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 15011359854864827467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15011359854864827467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15011359854864827467 keys moves eq walked)
end FjordLeaf0x30
namespace FjordLeaf0x31
def keys : List Nat := [15299590231016539211, 605595400589722190923, 1195891210948427842635, 2376482831665839146059, 2966778642024544797771, 3557074452383250449483, 4737666073100661752907, 5918257693818073056331, 7098849314535484359755, 8279440935252895663179, 9460032555970306966603, 10050328366329012618315, 10640624176687718270027, 11821215797405129573451, 13001807418122540876875, 18904765521709597393995, 19495061332068303045707, 21265948763144420000843, 21856244573503125652555, 23627132004579242607691, 25988315246014065214539, 28349498487448887821387, 30710681728883710428235, 37794231453188178248779, 38384527263546883900491, 38974823073905589552203, 40155414694623000855627, 40745710504981706507339, 41336006315340412159051, 42516597936057823462475, 43697189556775234765899, 44877781177492646069323, 46058372798210057372747, 47238964418927468676171, 48419556039644879979595, 49600147660362291283019, 75573163316145339958347, 77934346557580162565195, 80295529799014985172043, 82656713040449807778891, 94462629247623920813131, 96823812489058743419979, 99184995730493566026827, 101546178971928388633675, 151131027042059663377483, 152311618662777074680907, 155853393524929308591179, 157033985145646719894603, 188909958905016825087051, 190090550525734236390475, 193632325387886470300747, 194812917008603881604171, 226688890767973986796619, 231411257250843632010315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 38 (v := 15299590231016539211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group00.checked 88 (v := 605595400589722190923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 45 (v := 1195891210948427842635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 28 (v := 2376482831665839146059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 69 (v := 2966778642024544797771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 15 (v := 3557074452383250449483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 74 (v := 4737666073100661752907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 41 (v := 5918257693818073056331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 1 (v := 7098849314535484359755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 56 (v := 8279440935252895663179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 94 (v := 9460032555970306966603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 31 (v := 10050328366329012618315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 46 (v := 10640624176687718270027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 87 (v := 11821215797405129573451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 27 (v := 13001807418122540876875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 65 (v := 18904765521709597393995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 88 (v := 19495061332068303045707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 52 (v := 21265948763144420000843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 68 (v := 21856244573503125652555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 17 (v := 23627132004579242607691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group10.checked 74 (v := 25988315246014065214539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 11 (v := 28349498487448887821387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 68 (v := 30710681728883710428235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 92 (v := 37794231453188178248779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 27 (v := 38384527263546883900491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 45 (v := 38974823073905589552203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 75 (v := 40155414694623000855627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 95 (v := 40745710504981706507339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 7 (v := 41336006315340412159051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 40 (v := 42516597936057823462475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 73 (v := 43697189556775234765899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 95 (v := 44877781177492646069323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 14 (v := 46058372798210057372747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 32 (v := 47238964418927468676171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 59 (v := 48419556039644879979595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 74 (v := 49600147660362291283019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 70 (v := 75573163316145339958347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 56 (v := 77934346557580162565195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 13 (v := 80295529799014985172043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 67 (v := 82656713040449807778891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 57 (v := 94462629247623920813131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 84 (v := 96823812489058743419979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 0 (v := 99184995730493566026827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group21.checked 17 (v := 101546178971928388633675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 30 (v := 151131027042059663377483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 85 (v := 152311618662777074680907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 87 (v := 155853393524929308591179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 29 (v := 157033985145646719894603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 77 (v := 188909958905016825087051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 93 (v := 190090550525734236390475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 38 (v := 193632325387886470300747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 48 (v := 194812917008603881604171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 26 (v := 226688890767973986796619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 84 (v := 231411257250843632010315) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(0, 3), (1, 11), (2, 12), (4, 6), (5, 10), (6, 10), (8, 11), (9, 12)]), (184, [(11, 12)]), (192, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (208, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (224, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (240, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (392, [(0, 7), (1, 11), (2, 12), (3, 11), (4, 12), (5, 10), (6, 8), (7, 11), (8, 11), (9, 12)]), (424, [(0, 3), (1, 11), (2, 12), (4, 6), (5, 10), (6, 10), (8, 11), (9, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (536, [(11, 12)]), (568, [(11, 12)]), (648, [(0, 7), (1, 10), (2, 12), (3, 12), (4, 10), (5, 11), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (664, [(11, 12)]), (680, [(0, 3), (1, 10), (2, 12), (3, 11), (4, 11), (5, 6), (6, 7), (7, 9), (8, 11), (11, 12)]), (688, [(0, 7), (1, 10), (2, 12), (3, 12), (4, 11), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (696, [(11, 12)]), (704, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (720, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (736, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)]), (752, [(0, 7), (3, 12), (4, 11), (5, 10), (10, 12)])]
theorem walked : RowMask.check 15299590231016539211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15299590231016539211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15299590231016539211 keys moves eq walked)
end FjordLeaf0x31
namespace FjordLeaf0x32
def keys : List Nat := [16164281359471674443, 18905630212838052529227, 37795096144316633384011, 75574028007273795093579, 94463493938752375948363, 151131891733188118512715, 188910823596145280222283, 226689755459102441931851]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 71 (v := 16164281359471674443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 175 (v := 18905630212838052529227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 0 (v := 37795096144316633384011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 9 (v := 75574028007273795093579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 130 (v := 94463493938752375948363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 155 (v := 151131891733188118512715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 151 (v := 188910823596145280222283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 93 (v := 226689755459102441931851) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 16164281359471674443 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16164281359471674443) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16164281359471674443 keys moves eq walked)
end FjordLeaf0x32
namespace FjordLeaf0x33
def keys : List Nat := [17317202864078521419, 2378500444298901128267, 18906783134342659376203, 21267966375777481983051, 37796249065821240230987, 40157432307256062837835, 75575180928778401940555, 77936364170213224547403, 94464646860256982795339, 96825830101691805402187, 151133044654692725359691, 188911976517649887069259, 226690908380607048778827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 100 (v := 17317202864078521419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 136 (v := 2378500444298901128267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 182 (v := 18906783134342659376203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 162 (v := 21267966375777481983051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 24 (v := 37796249065821240230987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 132 (v := 40157432307256062837835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 30 (v := 75575180928778401940555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 167 (v := 77936364170213224547403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 133 (v := 94464646860256982795339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 121 (v := 96825830101691805402187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 173 (v := 151133044654692725359691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 167 (v := 188911976517649887069259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 108 (v := 226690908380607048778827) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (160, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (672, [(0, 7), (3, 11), (4, 10), (5, 12), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 17317202864078521419 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17317202864078521419) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17317202864078521419 keys moves eq walked)
end FjordLeaf0x33
