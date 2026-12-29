import PrefixUnion
import Fjord22
import FjordCount
import Joint14
/-! Count distinct decoded prefixes and discharge both families together. -/
namespace United64
set_option maxHeartbeats 120000000
set_option maxRecDepth 120000
theorem coverage :
    Fjord22.covered.length = 2799 ∧ Fjord22.covered.Nodup ∧
    Joint14.large.length = 966 ∧ Joint14.large.Nodup ∧
    (∀ P ∈ Fjord22.covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) ∧
    (∀ P ∈ Joint14.large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = P) := by
  obtain ⟨_,l,n,e⟩ := Joint14.exclusions
  refine ⟨?_,?_,l,n,Fjord22.valid,e⟩
  · rw [Fjord22.covered,List.length_append,List.length_map,AllRows.distinct.1,FjordRoots.size.1]
  · exact PrefixUnion.join _ FjordRoots.size.2 (by decide +kernel) (by decide +kernel)
end United64
