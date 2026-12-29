import Batch011
import Batch025
import Batch054
import Batch061
import Batch078
import Batch085
import Batch099
import Batch118
import Batch125
import Batch140
import Batch144
import Batch171
import Batch176
import Batch190
import Batch192
import Batch199
import Batch202
import Batch208
import Batch216
import Batch217
import Batch223
import Batch239
import Batch269
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf1x39
def keys : List Nat := [61105140462235092043, 2422288381897057698891, 9505838106201525519435, 11867021347636348126283, 18950571071940815946827, 21311754313375638553675, 28395304037680106374219, 37840037003419396801611, 40201220244854219408459, 47284769969158687229003, 49645953210593509835851, 75618968866376558511179, 77980152107811381118027, 85063701832115848938571, 87424885073550671545419, 94508434797855139365963, 96869618039289961972811, 103953167763594429793355, 113397900729333720220747, 115759083970768542827595, 122842633695073010648139, 125203816936507833254987, 151176832592290881930315, 170066298523769462785099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 93 (v := 61105140462235092043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 43 (v := 2422288381897057698891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 6 (v := 9505838106201525519435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 94 (v := 11867021347636348126283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 47 (v := 18950571071940815946827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 40 (v := 21311754313375638553675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 136 (v := 28395304037680106374219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 133 (v := 37840037003419396801611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 36 (v := 40201220244854219408459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 187 (v := 47284769969158687229003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 74 (v := 49645953210593509835851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 16 (v := 75618968866376558511179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 164 (v := 77980152107811381118027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 81 (v := 85063701832115848938571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 100 (v := 87424885073550671545419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 128 (v := 94508434797855139365963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 3 (v := 96869618039289961972811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 37 (v := 103953167763594429793355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 41 (v := 113397900729333720220747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 77 (v := 115759083970768542827595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 14 (v := 122842633695073010648139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 87 (v := 125203816936507833254987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 116 (v := 151176832592290881930315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 113 (v := 170066298523769462785099) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(416, [(11, 12)]), (1440, [(11, 12)])]
theorem walked : RowMask.check 61105140462235092043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 61105140462235092043) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 61105140462235092043 keys moves eq walked)
end DeltaLeaf1x39
