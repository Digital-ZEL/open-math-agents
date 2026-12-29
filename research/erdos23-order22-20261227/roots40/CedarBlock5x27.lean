import Batch011
import Batch025
import Batch036
import Batch054
import Batch061
import Batch066
import Batch099
import Batch104
import Batch107
import Batch141
import Batch144
import Batch146
import Batch158
import Batch159
import Batch161
import Batch227
import Batch239
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x26
def keys : List Nat := [69176065848212751435, 9513909031587503178827, 28403374963066084033611, 47292840894544664888395, 66182306826023245743179, 141740170551937569162315, 151184903517676859589707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 111 (v := 69176065848212751435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 16 (v := 9513909031587503178827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 146 (v := 28403374963066084033611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 0 (v := 47292840894544664888395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 55 (v := 66182306826023245743179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 114 (v := 141740170551937569162315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 133 (v := 151184903517676859589707) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (512, [(3, 4), (7, 9), (8, 10)]), (768, [(7, 8)]), (1024, [(9, 10)]), (1152, [(9, 10)]), (1280, [(9, 10)]), (1408, [(9, 10)]), (1536, [(3, 4), (7, 9), (8, 10)]), (1664, [(3, 4), (7, 9), (8, 10)]), (1792, [(7, 8)])]
theorem walked : RowMask.check 69176065848212751435 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 69176065848212751435) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 69176065848212751435 keys moves eq walked)
end CedarLeaf5x26
namespace CedarLeaf5x27
def keys : List Nat := [70328987352819598411, 2431512228787642205259, 4792695470222464812107, 9515061953092110025803, 11876245194526932632651, 14237428435961755239499, 28404527884570690880587, 30765711126005513487435, 33126894367440336094283, 47293993816049271735371, 49655177057484094342219, 52016360298918916949067, 66183459747527852590155, 68544642988962675197003, 70905826230397497803851, 141741323473442176009291]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 116 (v := 70328987352819598411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 49 (v := 2431512228787642205259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 27 (v := 4792695470222464812107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 21 (v := 9515061953092110025803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 98 (v := 11876245194526932632651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 91 (v := 14237428435961755239499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 151 (v := 28404527884570690880587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 73 (v := 30765711126005513487435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 86 (v := 33126894367440336094283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 5 (v := 47293993816049271735371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 75 (v := 49655177057484094342219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 108 (v := 52016360298918916949067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 60 (v := 66183459747527852590155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 151 (v := 68544642988962675197003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 59 (v := 70905826230397497803851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 119 (v := 141741323473442176009291) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (480, [(11, 12)]), (512, [(3, 4), (7, 9), (8, 10)]), (544, [(3, 4), (7, 9), (8, 10)]), (576, [(3, 4), (7, 9), (8, 10)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(11, 12)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1536, [(3, 4), (7, 9), (8, 10)]), (1568, [(3, 4), (7, 9), (8, 10)]), (1600, [(3, 4), (7, 9), (8, 10)]), (1632, [(11, 12)]), (1664, [(3, 4), (7, 9), (8, 10)]), (1696, [(3, 4), (7, 9), (8, 10)]), (1728, [(3, 4), (7, 9), (8, 10)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (2048, [(0, 11), (1, 7), (2, 8), (3, 9), (4, 5), (5, 10), (6, 12), (8, 11), (9, 11), (10, 11)]), (2112, [(0, 11), (1, 7), (2, 8), (3, 9), (4, 5), (5, 10), (6, 12), (8, 11), (9, 11), (10, 11)])]
theorem walked : RowMask.check 70328987352819598411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 70328987352819598411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 70328987352819598411 keys moves eq walked)
end CedarLeaf5x27
