import Batch004
import Batch005
import Batch021
import Batch022
import Batch032
import Batch042
import Batch050
import Batch059
import Batch073
import Batch074
import Batch083
import Batch088
import Batch092
import Batch096
import Batch103
import Batch113
import Batch114
import Batch122
import Batch123
import Batch128
import Batch133
import Batch138
import Batch143
import Batch149
import Batch152
import Batch156
import Batch213
import Batch217
import Batch221
import Batch224
import Batch225
import Batch226
import Batch232
import Batch233
import Batch247
import Batch256
import Batch284
import Batch285
import Batch291
import Batch295
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x14
def keys : List Nat := [9224429637656937547, 18898690361116237792331, 37788156292594818647115, 151124951881466303775819, 188903883744423465485387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 61 (v := 9224429637656937547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 135 (v := 18898690361116237792331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 29 (v := 37788156292594818647115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 163 (v := 151124951881466303775819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 11 (v := 188903883744423465485387) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(768, [(11, 12)]), (1024, [(9, 10)]), (1280, [(11, 12)]), (1536, [(8, 9), (11, 12)]), (1792, [(11, 12)]), (3072, [(9, 10)]), (3584, [(8, 9), (11, 12)])]
theorem walked : RowMask.check 9224429637656937547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9224429637656937547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9224429637656937547 keys moves eq walked)
end BirchLeaf0x14
namespace BirchLeaf0x15
def keys : List Nat := [10377351142263784523, 2371560592577086391371, 4732743834011908998219, 18899843282620844639307, 21261026524055667246155, 23622209765490489853003, 37789309214099425494091, 40150492455534248100939, 42511675696969070707787, 56678775145578006348875, 113347172940013748913227, 132236638871492329768011, 151126104802970910622795, 155848471285840555836491, 188905036665928072332363, 193627403148797717546059, 264462900391842395751499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 159 (v := 10377351142263784523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 114 (v := 2371560592577086391371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 14 (v := 4732743834011908998219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 8 (v := 18899843282620844639307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 48 (v := 21261026524055667246155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 59 (v := 23622209765490489853003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 120 (v := 37789309214099425494091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 189 (v := 40150492455534248100939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 113 (v := 42511675696969070707787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 21 (v := 56678775145578006348875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 55 (v := 113347172940013748913227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 164 (v := 132236638871492329768011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 66 (v := 151126104802970910622795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 145 (v := 155848471285840555836491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 100 (v := 188905036665928072332363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 16 (v := 193627403148797717546059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 32 (v := 264462900391842395751499) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(6, 7)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(6, 7)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (640, [(6, 7)]), (672, [(11, 12)]), (704, [(5, 6), (11, 12)]), (736, [(11, 12)]), (800, [(11, 12)]), (832, [(5, 6), (11, 12)]), (864, [(11, 12)]), (896, [(6, 7)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(11, 12)]), (1152, [(9, 10)]), (1184, [(11, 12)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(11, 12)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(11, 12)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1568, [(8, 9), (11, 12)]), (1600, [(5, 6), (8, 9), (11, 12)]), (1632, [(11, 12)]), (1664, [(6, 7)]), (1696, [(11, 12)]), (1728, [(5, 6), (11, 12)]), (1760, [(11, 12)]), (1824, [(11, 12)]), (1856, [(5, 6), (11, 12)]), (1888, [(11, 12)]), (1920, [(6, 7)]), (1952, [(11, 12)]), (1984, [(5, 6), (11, 12)]), (2016, [(11, 12)]), (2176, [(6, 7)]), (2240, [(5, 6), (11, 12)]), (2688, [(6, 7)]), (2752, [(5, 6), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3648, [(5, 6), (8, 9), (11, 12)]), (3712, [(6, 7)]), (3776, [(5, 6), (11, 12)])]
theorem walked : RowMask.check 10377351142263784523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10377351142263784523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10377351142263784523 keys moves eq walked)
end BirchLeaf0x15
namespace BirchLeaf0x16
def keys : List Nat := [12683194151477478475, 2373866435586300085323, 7096232918455945299019, 9457416159890767905867, 11818599401325590512715, 18902149125630058333259, 21263332367064880940107, 25985698849934526153803, 28346882091369348760651, 30708065332804171367499, 37791615057108639188043, 40152798298543461794891, 44875164781413107008587, 47236348022847929615435, 49597531264282752222283, 56681080988587220042827, 59042264230022042649675, 66125813954326510470219, 113349478783022962607179, 115710662024457785214027, 122794211748762253034571, 132238944714501543461963, 134600127955936366068811, 141683677680240833889355, 151128410645980124316747, 160573143611719414744139, 188907342508937286026315, 198352075474676576453707, 264465206234851609445451, 273909939200590899872843]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 95 (v := 12683194151477478475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 9 (v := 2373866435586300085323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 78 (v := 7096232918455945299019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 41 (v := 9457416159890767905867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 79 (v := 11818599401325590512715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 94 (v := 18902149125630058333259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 106 (v := 21263332367064880940107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 160 (v := 25985698849934526153803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 141 (v := 28346882091369348760651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 0 (v := 30708065332804171367499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 43 (v := 37791615057108639188043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 47 (v := 40152798298543461794891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 182 (v := 44875164781413107008587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 40 (v := 47236348022847929615435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 16 (v := 49597531264282752222283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 55 (v := 56681080988587220042827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 66 (v := 59042264230022042649675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 172 (v := 66125813954326510470219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 134 (v := 113349478783022962607179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 24 (v := 115710662024457785214027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 164 (v := 122794211748762253034571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 172 (v := 132238944714501543461963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 105 (v := 134600127955936366068811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 175 (v := 141683677680240833889355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 189 (v := 151128410645980124316747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 33 (v := 160573143611719414744139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 14 (v := 188907342508937286026315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 16 (v := 198352075474676576453707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 99 (v := 264465206234851609445451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 183 (v := 273909939200590899872843) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (320, [(5, 6)]), (448, [(5, 6)]), (480, [(11, 12)]), (576, [(5, 6)]), (704, [(5, 6)]), (736, [(11, 12)]), (832, [(5, 6)]), (864, [(11, 12)]), (928, [(6, 7), (11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1600, [(5, 6)]), (1632, [(8, 9), (11, 12)]), (1696, [(6, 7), (8, 9), (11, 12)]), (1728, [(5, 6)]), (1760, [(11, 12)]), (1856, [(5, 6)]), (1888, [(11, 12)]), (1952, [(6, 7), (11, 12)]), (1984, [(5, 6)]), (3072, [(9, 10)]), (3200, [(9, 10)])]
theorem walked : RowMask.check 12683194151477478475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12683194151477478475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12683194151477478475 keys moves eq walked)
end BirchLeaf0x16
