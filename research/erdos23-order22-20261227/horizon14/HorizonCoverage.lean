import PrefixUnion
import Fjord22
import FjordCount
import HorizonUnion
/-! Count distinct decoded prefixes and discharge both families together. -/
namespace HorizonCoverage
set_option maxHeartbeats 120000000
set_option maxRecDepth 120000
theorem coverage :
    Fjord22.covered.length = 2799 ∧ Fjord22.covered.Nodup ∧
    HorizonUnion.large.length = 1478 ∧ HorizonUnion.large.Nodup ∧
    (∀ P ∈ Fjord22.covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) ∧
    (∀ P ∈ HorizonUnion.large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = P) := by
  obtain ⟨_,l,n,e⟩ := HorizonUnion.exclusions
  refine ⟨?_,?_,l,n,Fjord22.valid,e⟩
  · rw [Fjord22.covered,List.length_append,List.length_map,AllRows.distinct.1,FjordRoots.size.1]
  · exact PrefixUnion.join _ FjordRoots.size.2 (by decide +kernel) (by decide +kernel)
end HorizonCoverage
