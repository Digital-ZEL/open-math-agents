import AshBlock000
import AshBlock001
import AshBlock002
import AshBlock003

namespace AshMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := ((AshBlock000.roots ++ AshBlock001.roots) ++ (AshBlock002.roots ++ AshBlock003.roots))
theorem reject : Good masks :=
  (join (join AshBlock000.exclude AshBlock001.exclude) (join AshBlock002.exclude AshBlock003.exclude))
end AshMasks
