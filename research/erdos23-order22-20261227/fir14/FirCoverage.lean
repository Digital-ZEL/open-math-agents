import BeechCoverage
import FirUnion
/-! Count distinct decoded prefixes and discharge both families together. -/
namespace FirCoverage
set_option maxHeartbeats 120000000
set_option maxRecDepth 120000
theorem coverage :
    BeechCoverage.covered.length = 4095 ∧ BeechCoverage.covered.Nodup ∧
    FirUnion.large.length = 1648 ∧ FirUnion.large.Nodup ∧
    (∀ P ∈ BeechCoverage.covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) ∧
    (∀ P ∈ FirUnion.large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = P) := by
  obtain ⟨_,l,n,e⟩ := FirUnion.exclusions
  exact ⟨BeechCoverage.coverage.1,BeechCoverage.coverage.2.1,l,n,BeechCoverage.valid,e⟩
end FirCoverage
