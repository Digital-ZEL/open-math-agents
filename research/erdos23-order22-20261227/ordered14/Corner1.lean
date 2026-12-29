import DeepRows
import DuoSeven
/-! Two further rows, using only single-swap hints. -/
namespace Corner1
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def moves : DeepRows.Table := [([2560, 512], [(12, 13)]), ([384], [(11, 12)]), ([640], [(11, 12)]), ([896], [(11, 12)])]
theorem excluded : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack 41516434268730034315 :=
  DeepRows.exclude 0 rfl moves 2 12 _ (by decide +kernel)
end Corner1
