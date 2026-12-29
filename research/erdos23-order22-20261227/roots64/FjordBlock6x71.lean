import Batch011
import Batch036
import Batch054
import Batch066
import Batch099
import Batch107
import Batch118
import Batch131
import Batch141
import Batch146
import Batch158
import Batch161
import Batch171
import Batch183
import Batch190
import Batch194
import Batch208
import Batch210
import Batch216
import Batch220
import Batch223
import Batch224
import Batch227
import Batch239
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x70
def keys : List Nat := [69177051010631238731, 9513910016749921666123, 28403375948228502520907, 37848108913967792948299, 47292841879707083375691, 66182307811185664230475, 75627040776924954657867, 85071773742664245085259, 103961239674142825940043, 113405972639882116367435, 122850705605621406794827, 141740171537099987649611, 151184904502839278077003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 114 (v := 69177051010631238731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 19 (v := 9513910016749921666123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 149 (v := 28403375948228502520907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 140 (v := 37848108913967792948299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 3 (v := 47292841879707083375691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 58 (v := 66182307811185664230475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 27 (v := 75627040776924954657867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 87 (v := 85071773742664245085259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 43 (v := 103961239674142825940043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 48 (v := 113405972639882116367435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 21 (v := 122850705605621406794827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 117 (v := 141740171537099987649611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 136 (v := 151184904502839278077003) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1280, [(7, 8)]), (1792, [(7, 8)])]
theorem walked : RowMask.check 69177051010631238731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 69177051010631238731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 69177051010631238731 keys moves eq walked)
end FjordLeaf6x70
namespace FjordLeaf6x71
def keys : List Nat := [71482894019844932683, 4793849376889490146379, 9516215859759135360075, 14238582342628780573771, 28405681791237716214859, 33128048274107361428555, 37850414756977006642251, 42572781239846651855947, 47295147722716297069643, 52017514205585942283339, 66184613654194877924427, 70906980137064523138123, 75629346619934168351819, 80351713102803813565515, 85074079585673458779211, 89796446068543103992907, 103963545517152039633995, 108685912000021684847691, 113408278482891330061387, 118130644965760975275083, 122853011448630620488779, 127575377931500265702475, 141742477380109201343563]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 120 (v := 71482894019844932683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 31 (v := 4793849376889490146379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 24 (v := 9516215859759135360075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 94 (v := 14238582342628780573771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 154 (v := 28405681791237716214859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 89 (v := 33128048274107361428555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 144 (v := 37850414756977006642251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 99 (v := 42572781239846651855947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 8 (v := 47295147722716297069643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 111 (v := 52017514205585942283339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 63 (v := 66184613654194877924427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 62 (v := 70906980137064523138123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 30 (v := 75629346619934168351819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 19 (v := 80351713102803813565515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 89 (v := 85074079585673458779211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 74 (v := 89796446068543103992907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 45 (v := 103963545517152039633995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 113 (v := 108685912000021684847691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 52 (v := 113408278482891330061387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 56 (v := 118130644965760975275083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 25 (v := 122853011448630620488779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 77 (v := 127575377931500265702475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 122 (v := 141742477380109201343563) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2048, [(0, 11), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 12), (8, 11), (9, 11), (10, 11), (11, 12)])]
theorem walked : RowMask.check 71482894019844932683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 71482894019844932683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 71482894019844932683 keys moves eq walked)
end FjordLeaf6x71
