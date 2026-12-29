import CypressCoverage
import RowanUnion
/-! Count distinct decoded prefixes and discharge both families together. -/
namespace RowanCoverage
set_option maxHeartbeats 120000000
set_option maxRecDepth 120000
theorem coverage :
    CypressCoverage.covered.length = 4463 ∧ CypressCoverage.covered.Nodup ∧
    RowanUnion.large.length = 1728 ∧ RowanUnion.large.Nodup ∧
    (∀ P ∈ CypressCoverage.covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) ∧
    (∀ P ∈ RowanUnion.large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = P) := by
  obtain ⟨_,l,n,e⟩ := RowanUnion.exclusions
  exact ⟨CypressCoverage.coverage.1,CypressCoverage.coverage.2.1,l,n,CypressCoverage.valid,e⟩
end RowanCoverage
