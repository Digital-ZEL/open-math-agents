import EmberRoots
import FjordNew
/-! The two disjoint batches of selected roots. -/
namespace FjordRoots
def roots := EmberRoots.roots ++ FjordNew.roots
theorem size : roots.length = 64 ∧ roots.Nodup := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  rcases List.mem_append.mp h with a|b
  · exact EmberRoots.sound H peak v a he
  · exact FjordNew.sound H peak v b he
end FjordRoots
