import PineCoverage
import TwinUnion
/-! Count distinct decoded prefixes and discharge both families together. -/
namespace TwinCoverage
set_option maxHeartbeats 120000000
set_option maxRecDepth 120000
theorem coverage :
    PineCoverage.covered.length = 3951 ∧ PineCoverage.covered.Nodup ∧
    TwinUnion.large.length = 1600 ∧ TwinUnion.large.Nodup ∧
    (∀ P ∈ PineCoverage.covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) ∧
    (∀ P ∈ TwinUnion.large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = P) := by
  obtain ⟨_,l,n,e⟩ := TwinUnion.exclusions
  exact ⟨PineCoverage.coverage.1,PineCoverage.coverage.2.1,l,n,PineCoverage.valid,e⟩
end TwinCoverage
