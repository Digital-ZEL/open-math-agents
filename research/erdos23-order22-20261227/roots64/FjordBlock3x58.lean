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
import Batch171
import Batch183
import Batch190
import Batch194
import Batch199
import Batch204
import Batch208
import Batch210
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
namespace FjordLeaf3x56
def keys : List Nat := [62259733089222689867, 4784626215958867903563, 9506992698828513117259, 14229359181698158330955, 18951725664567803544651, 23674092147437448758347, 28396458630307093972043, 37841191596046384399435, 42563558078916029613131, 47285924561785674826827, 52008291044655320040523, 56730657527524965254219, 61453024010394610467915, 66175390493264255681611, 75620123459003546109003, 80342489941873191322699, 85064856424742836536395, 89787222907612481750091, 94509589390482126963787, 99231955873351772177483, 103954322356221417391179, 113399055321960707818571, 118121421804830353032267, 122843788287699998245963, 127566154770569643459659, 132288521253439288673355, 137010887736308933887051, 141733254219178579100747, 151177987184917869528139, 170067453116396450382923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 98 (v := 62259733089222689867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 21 (v := 4784626215958867903563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 10 (v := 9506992698828513117259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 88 (v := 14229359181698158330955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 52 (v := 18951725664567803544651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 48 (v := 23674092147437448758347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 140 (v := 28396458630307093972043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 137 (v := 37841191596046384399435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 96 (v := 42563558078916029613131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 191 (v := 47285924561785674826827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 107 (v := 52008291044655320040523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 146 (v := 56730657527524965254219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 105 (v := 61453024010394610467915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 50 (v := 66175390493264255681611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 19 (v := 75620123459003546109003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 14 (v := 80342489941873191322699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 83 (v := 85064856424742836536395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 71 (v := 89787222907612481750091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 131 (v := 94509589390482126963787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 90 (v := 99231955873351772177483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 39 (v := 103954322356221417391179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 45 (v := 113399055321960707818571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 53 (v := 118121421804830353032267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 18 (v := 122843788287699998245963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 74 (v := 127566154770569643459659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 50 (v := 132288521253439288673355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 14 (v := 137010887736308933887051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 110 (v := 141733254219178579100747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 121 (v := 151177987184917869528139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 118 (v := 170067453116396450382923) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(448, [(11, 12)]), (960, [(11, 12)]), (1472, [(11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 62259733089222689867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 62259733089222689867) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 62259733089222689867 keys moves eq walked)
end FjordLeaf3x56
namespace FjordLeaf3x57
def keys : List Nat := [69177262116863771723, 9513910227856154199115, 28403376159334735053899, 37848109125074025481291, 47292842090813315908683, 66182308022291896763467, 75627040988031187190859, 85071773953770477618251, 103961239885249058473035, 113405972850988348900427, 122850705816727639327819, 141740171748206220182603, 151184904713945510609995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 115 (v := 69177262116863771723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 20 (v := 9513910227856154199115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 150 (v := 28403376159334735053899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 141 (v := 37848109125074025481291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 4 (v := 47292842090813315908683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 59 (v := 66182308022291896763467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 28 (v := 75627040988031187190859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 88 (v := 85071773953770477618251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 44 (v := 103961239885249058473035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 49 (v := 113405972850988348900427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 22 (v := 122850705816727639327819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 118 (v := 141740171748206220182603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 137 (v := 151184904713945510609995) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (768, [(7, 8)]), (1280, [(7, 8)]), (1792, [(7, 8)])]
theorem walked : RowMask.check 69177262116863771723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 69177262116863771723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 69177262116863771723 keys moves eq walked)
end FjordLeaf3x57
namespace FjordLeaf3x58
def keys : List Nat := [71483105126077465675, 4793849587995722679371, 9516216070865367893067, 14238582553735013106763, 28405682002343948747851, 33128048485213593961547, 37850414968083239175243, 42572781450952884388939, 47295147933822529602635, 52017514416692174816331, 66184613865301110457419, 70906980348170755671115, 75629346831040400884811, 80351713313910046098507, 85074079796779691312203, 89796446279649336525899, 103963545728258272166987, 108685912211127917380683, 113408278693997562594379, 118130645176867207808075, 122853011659736853021771, 127575378142606498235467, 141742477591215433876555, 151187210556954724303947]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 121 (v := 71483105126077465675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 32 (v := 4793849587995722679371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 25 (v := 9516216070865367893067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 95 (v := 14238582553735013106763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 155 (v := 28405682002343948747851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 90 (v := 33128048485213593961547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 145 (v := 37850414968083239175243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 100 (v := 42572781450952884388939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 9 (v := 47295147933822529602635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 112 (v := 52017514416692174816331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 64 (v := 66184613865301110457419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 63 (v := 70906980348170755671115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 31 (v := 75629346831040400884811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 20 (v := 80351713313910046098507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 90 (v := 85074079796779691312203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 75 (v := 89796446279649336525899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 46 (v := 103963545728258272166987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 114 (v := 108685912211127917380683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 53 (v := 113408278693997562594379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 57 (v := 118130645176867207808075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 26 (v := 122853011659736853021771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 78 (v := 127575378142606498235467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 123 (v := 141742477591215433876555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 138 (v := 151187210556954724303947) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (320, [(7, 8)]), (768, [(7, 8)]), (832, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 71483105126077465675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 71483105126077465675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 71483105126077465675 keys moves eq walked)
end FjordLeaf3x58
