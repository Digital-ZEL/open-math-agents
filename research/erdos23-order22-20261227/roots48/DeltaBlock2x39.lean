import Batch011
import Batch036
import Batch053
import Batch078
import Batch118
import Batch131
import Batch140
import Batch150
import Batch239
import Batch258
import Batch269
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf2x39
def keys : List Nat := [57660995055032665163, 4780027477924677878859, 9502393960794323092555, 18947126926533613519947, 37836592858012194374731, 42558959340881839588427, 47281325823751484802123, 56726058789490775229515, 151173388446883679503435, 160618121412622969930827, 170062854378362260358219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 64 (v := 57660995055032665163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 3 (v := 4780027477924677878859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 172 (v := 9502393960794323092555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 22 (v := 18947126926533613519947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 115 (v := 37836592858012194374731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 88 (v := 42558959340881839588427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 173 (v := 47281325823751484802123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 135 (v := 56726058789490775229515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 91 (v := 151173388446883679503435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 66 (v := 160618121412622969930827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 92 (v := 170062854378362260358219) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (896, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (960, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 57660995055032665163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57660995055032665163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57660995055032665163 keys moves eq walked)
end DeltaLeaf2x39
