import Batch010
import Batch011
import Batch017
import Batch028
import Batch035
import Batch053
import Batch054
import Batch056
import Batch062
import Batch077
import Batch078
import Batch081
import Batch086
import Batch099
import Batch101
import Batch105
import Batch118
import Batch150
import Batch170
import Batch171
import Batch174
import Batch199
import Batch200
import Batch215
import Batch225
import Batch239
import Batch258
import Batch269
import Batch278
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x39
def keys : List Nat := [50156883171009299531, 1230748503888420602955, 3591931745323243209803, 9494889848910299726923, 10675481469627711030347, 13036664711062533637195, 18939622814649590154315, 20120214435367001457739, 22481397676801824064587, 28384355780388880581707, 29564947401106291885131, 31926130642541114491979, 37829088746128171009099, 56718554677606751863883, 75608020609085332718667, 76788612229802744022091, 94497486540563913573451, 95678078161281324876875, 113386952472042494428235, 132276418403521075283019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 150 (v := 50156883171009299531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 164 (v := 1230748503888420602955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 105 (v := 3591931745323243209803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 116 (v := 9494889848910299726923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 146 (v := 10675481469627711030347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 164 (v := 13036664711062533637195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 176 (v := 18939622814649590154315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 19 (v := 20120214435367001457739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 47 (v := 22481397676801824064587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 78 (v := 28384355780388880581707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 62 (v := 29564947401106291885131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 39 (v := 31926130642541114491979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 42 (v := 37829088746128171009099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 128 (v := 56718554677606751863883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 117 (v := 75608020609085332718667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 45 (v := 76788612229802744022091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 92 (v := 94497486540563913573451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 158 (v := 95678078161281324876875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 179 (v := 113386952472042494428235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 40 (v := 132276418403521075283019) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (80, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (160, [(4, 5)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(4, 5)]), (368, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (416, [(4, 5)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(4, 5)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(4, 5)]), (1136, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1312, [(4, 5)]), (1328, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(4, 5)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 50156883171009299531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 50156883171009299531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 50156883171009299531 keys moves eq walked)
end DeltaLeaf3x39
namespace DeltaLeaf3x40
def keys : List Nat := [55345029941740110923, 75613208755856063530059, 151171072481770386949195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 7 (v := 55345029941740110923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 164 (v := 75613208755856063530059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 35 (v := 151171072481770386949195) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55345029941740110923 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55345029941740110923) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55345029941740110923 keys moves eq walked)
end DeltaLeaf3x40
namespace DeltaLeaf3x41
def keys : List Nat := [57650872950953804875, 4780017355820599018571, 9502383838690244232267, 18947116804429534659659, 28391849770168825087051, 75615514598865277224011, 94504980530343858078795, 151173378324779600643147, 160618111290518891070539, 170062844256258181497931, 179507577221997471925323]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 53 (v := 57650872950953804875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 189 (v := 4780017355820599018571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 162 (v := 9502383838690244232267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 13 (v := 18947116804429534659659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 119 (v := 28391849770168825087051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 189 (v := 75615514598865277224011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 115 (v := 94504980530343858078795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 81 (v := 151173378324779600643147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 57 (v := 160618111290518891070539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 84 (v := 170062844256258181497931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 8 (v := 179507577221997471925323) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 57650872950953804875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57650872950953804875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57650872950953804875 keys moves eq walked)
end DeltaLeaf3x41
namespace DeltaLeaf3x42
def keys : List Nat := [64568401978594886731, 18954034333457175741515, 75622432127892918305867, 94511898059371499160651, 151180295853807241725003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 103 (v := 64568401978594886731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 57 (v := 18954034333457175741515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 21 (v := 75622432127892918305867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 133 (v := 94511898059371499160651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 125 (v := 151180295853807241725003) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 64568401978594886731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 64568401978594886731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 64568401978594886731 keys moves eq walked)
end DeltaLeaf3x42
namespace DeltaLeaf3x43
def keys : List Nat := [66874244987808580683, 9511607210727099008075, 18956340176466389435467, 28401073142205679862859, 75624737970902131999819, 94514203902380712854603, 151182601696816455418955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 107 (v := 66874244987808580683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 13 (v := 9511607210727099008075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 61 (v := 18956340176466389435467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 143 (v := 28401073142205679862859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 24 (v := 75624737970902131999819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 136 (v := 94514203902380712854603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 129 (v := 151182601696816455418955) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2176, [(0, 11), (1, 9), (2, 10), (3, 6), (4, 8), (5, 12), (8, 11)])]
theorem walked : RowMask.check 66874244987808580683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 66874244987808580683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 66874244987808580683 keys moves eq walked)
end DeltaLeaf3x43
