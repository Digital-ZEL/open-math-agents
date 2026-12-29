import DeepRows
import Direct
namespace Front13B046
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def t0 : DeepRows.Table := [([1856, 1600], [(11, 12)]), ([1472, 1600], [(11, 12)]), ([1856, 1344], [(11, 12)]), ([1472, 1344], [(11, 12)]), ([1856, 832], [(11, 12)]), ([1472, 832], [(11, 12)]), ([1856], [(0, 11), (1, 9), (2, 6), (3, 8), (4, 10), (6, 11), (7, 9), (8, 11), (9, 11)]), ([1856, 1216], [(5, 6), (9, 11), (10, 12)]), ([1472, 1216], [(11, 12)]), ([448], [(5, 6), (9, 11), (10, 11)]), ([1472], [(5, 6), (9, 11), (10, 11)]), ([288], [(10, 11)]), ([160], [(10, 11)]), ([416], [(10, 11)]), ([96], [(10, 11)]), ([352], [(10, 11)]), ([224], [(10, 11)]), ([480], [(10, 11)])]
theorem e0 : ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
    PrefixTree.slice H 11 = Joint.unpack 1136897179060299 :=
  DeepRows.exclude 0 rfl t0 2 11 _ (by decide +kernel)
def roots : List Nat := [1136897179060299]
theorem exclude (m : Nat) (hm : m ∈ roots) :
    ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧
      PrefixTree.slice H 11 = Joint.unpack m := by
  simp only [roots,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl
  · exact e0
end Front13B046
