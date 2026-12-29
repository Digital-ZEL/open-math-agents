import DeepRows
import DuoSeven
/-! Two further rows, using only single-swap hints. -/
namespace Corner0
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def moves : DeepRows.Table := [([768], [(11, 12)]), ([1280], [(11, 12)]), ([1792], [(11, 12)])]
theorem excluded : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack 9228444086149712011 :=
  DeepRows.exclude 0 rfl moves 2 12 _ (by decide +kernel)
end Corner0
