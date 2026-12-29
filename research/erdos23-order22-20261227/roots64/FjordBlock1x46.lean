import Batch011
import Batch036
import Batch054
import Batch066
import Batch078
import Batch090
import Batch099
import Batch107
import Batch118
import Batch131
import Batch140
import Batch141
import Batch146
import Batch150
import Batch154
import Batch158
import Batch161
import Batch216
import Batch220
import Batch223
import Batch224
import Batch225
import Batch226
import Batch227
import Batch239
import Batch269
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x44
def keys : List Nat := [62259099770525090891, 4784625582640170304587, 9506992065509815518283, 14229358548379460731979, 18951725031249105945675, 23674091514118751159371, 28396457996988396373067, 37841190962727686800459, 42563557445597332014155, 47285923928466977227851, 52008290411336622441547, 56730656894206267655243, 61453023377075912868939, 66175389859945558082635, 113399054688642010219595, 118121421171511655433291, 122843787654381300646987, 127566154137250945860683, 132288520620120591074379, 137010887102990236288075, 141733253585859881501771, 151177986551599171929163, 170067452483077752783947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 95 (v := 62259099770525090891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 18 (v := 4784625582640170304587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 7 (v := 9506992065509815518283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 85 (v := 14229358548379460731979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 49 (v := 18951725031249105945675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 45 (v := 23674091514118751159371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 137 (v := 28396457996988396373067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 134 (v := 37841190962727686800459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 93 (v := 42563557445597332014155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 188 (v := 47285923928466977227851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 104 (v := 52008290411336622441547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 143 (v := 56730656894206267655243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 102 (v := 61453023377075912868939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 47 (v := 66175389859945558082635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 42 (v := 113399054688642010219595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 50 (v := 118121421171511655433291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 15 (v := 122843787654381300646987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 71 (v := 127566154137250945860683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 47 (v := 132288520620120591074379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 11 (v := 137010887102990236288075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 107 (v := 141733253585859881501771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 118 (v := 151177986551599171929163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 115 (v := 170067452483077752783947) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (960, [(11, 12)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(4, 5), (9, 10)]), (1344, [(4, 5), (9, 10)]), (1408, [(4, 5), (9, 10)]), (1472, [(11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 62259099770525090891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 62259099770525090891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 62259099770525090891 keys moves eq walked)
end FjordLeaf1x44
namespace FjordLeaf1x45
def keys : List Nat := [69176628798166172747, 9513909594537456600139, 28403375526016037454923, 37848108491755327882315, 47292841457494618309707, 66182307388973199164491, 113405972217669651301451, 122850705183408941728843, 141740171114887522583627, 151184904080626813011019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 112 (v := 69176628798166172747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 17 (v := 9513909594537456600139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 147 (v := 28403375526016037454923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 138 (v := 37848108491755327882315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 1 (v := 47292841457494618309707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 56 (v := 66182307388973199164491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 46 (v := 113405972217669651301451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 19 (v := 122850705183408941728843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 115 (v := 141740171114887522583627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 134 (v := 151184904080626813011019) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1024, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1792, [(7, 8)])]
theorem walked : RowMask.check 69176628798166172747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 69176628798166172747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 69176628798166172747 keys moves eq walked)
end FjordLeaf1x45
namespace FjordLeaf1x46
def keys : List Nat := [71482471807379866699, 4793848954677025080395, 9516215437546670294091, 14238581920416315507787, 28405681369025251148875, 33128047851894896362571, 37850414334764541576267, 42572780817634186789963, 47295147300503832003659, 52017513783373477217355, 66184613231982412858443, 70906979714852058072139, 113408278060678864995403, 118130644543548510209099, 122853011026418155422795, 127575377509287800636491, 141742476957896736277579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 118 (v := 71482471807379866699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 29 (v := 4793848954677025080395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 22 (v := 9516215437546670294091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 92 (v := 14238581920416315507787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 152 (v := 28405681369025251148875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 87 (v := 33128047851894896362571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 142 (v := 37850414334764541576267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 97 (v := 42572780817634186789963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 6 (v := 47295147300503832003659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 109 (v := 52017513783373477217355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 61 (v := 66184613231982412858443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 60 (v := 70906979714852058072139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 50 (v := 113408278060678864995403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 54 (v := 118130644543548510209099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 23 (v := 122853011026418155422795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 75 (v := 127575377509287800636491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 120 (v := 141742476957896736277579) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (1024, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2048, [(0, 11), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 12), (8, 11), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 71482471807379866699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 71482471807379866699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 71482471807379866699 keys moves eq walked)
end FjordLeaf1x46
