import Batch010
import Batch017
import Batch024
import Batch035
import Batch039
import Batch044
import Batch053
import Batch077
import Batch099
import Batch118
import Batch131
import Batch238
import Batch258
import Batch287
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf7x36
def keys : List Nat := [48446647535814509643, 4770813130405459723339, 9493179613275104937035, 18937912579014395364427, 28382645544753685791819, 37827378510492976219211, 42549744993362621432907, 151164174099364461347915, 160608907065103751775307, 188943105962321623057483]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 132 (v := 48446647535814509643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 142 (v := 4770813130405459723339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 103 (v := 9493179613275104937035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 164 (v := 18937912579014395364427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 68 (v := 28382645544753685791819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 29 (v := 37827378510492976219211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 53 (v := 42549744993362621432907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 166 (v := 151164174099364461347915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 27 (v := 160608907065103751775307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 23 (v := 188943105962321623057483) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 48446647535814509643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48446647535814509643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48446647535814509643 keys moves eq walked)
end BirchLeaf7x36
namespace BirchLeaf7x37
def keys : List Nat := [49023108288117933131, 1229614729005529236555, 2410206349722940539979, 4771389591157763146827, 5951981211875174450251, 7132572832592585753675]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 143 (v := 49023108288117933131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 163 (v := 1229614729005529236555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 191 (v := 2410206349722940539979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 149 (v := 4771389591157763146827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 110 (v := 5951981211875174450251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 53 (v := 7132572832592585753675) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (128, [(0, 10), (1, 11), (2, 9), (4, 7), (6, 8)]), (160, [(0, 10), (1, 11), (2, 9), (4, 7), (6, 8)]), (192, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (256, [(0, 10), (1, 11), (2, 9), (4, 7), (6, 8)]), (272, [(0, 4), (1, 7), (2, 9), (3, 4), (4, 11), (5, 12), (6, 9), (7, 10), (8, 10), (9, 10), (10, 11), (11, 12)]), (288, [(0, 10), (1, 11), (2, 9), (4, 7), (6, 8)]), (304, [(11, 12)]), (320, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 4), (1, 7), (2, 9), (3, 4), (4, 11), (5, 12), (6, 9), (7, 10), (8, 10), (9, 10), (10, 11), (11, 12)]), (352, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (10, 11)]), (416, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (10, 11)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (512, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 8), (5, 12), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)]), (544, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 8), (5, 12), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)]), (576, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 8), (5, 12), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)]), (608, [(0, 9), (1, 4), (2, 10), (3, 10), (4, 8), (5, 12), (6, 7), (7, 11), (8, 9), (9, 10), (10, 12), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (2048, [(0, 10), (1, 9), (2, 11), (3, 7), (4, 7), (6, 7), (7, 8), (8, 11), (9, 11), (10, 12), (11, 12)]), (2080, [(0, 10), (1, 9), (2, 11), (3, 7), (4, 7), (6, 7), (7, 8), (8, 11), (9, 11), (10, 12), (11, 12)]), (2176, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2208, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 9), (9, 11), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (9, 10), (10, 12)]), (2592, [(0, 9), (1, 4), (2, 8), (3, 10), (4, 8), (5, 12), (6, 11), (7, 9), (9, 10), (10, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 49023108288117933131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49023108288117933131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49023108288117933131 keys moves eq walked)
end BirchLeaf7x37
