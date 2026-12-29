import AlderCoverage
import AshUnion
/-! Count distinct decoded prefixes and discharge both families together. -/
namespace AshCoverage
set_option maxHeartbeats 120000000
set_option maxRecDepth 120000
theorem coverage :
    AlderCoverage.covered.length = 3999 ∧ AlderCoverage.covered.Nodup ∧
    AshUnion.large.length = 1616 ∧ AshUnion.large.Nodup ∧
    (∀ P ∈ AlderCoverage.covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) ∧
    (∀ P ∈ AshUnion.large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = P) := by
  obtain ⟨_,l,n,e⟩ := AshUnion.exclusions
  exact ⟨AlderCoverage.coverage.1,AlderCoverage.coverage.2.1,l,n,AlderCoverage.valid,e⟩
end AshCoverage
