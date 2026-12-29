import MapleCoverage
import CrownUnion
/-! Count distinct decoded prefixes and discharge both families together. -/
namespace CrownCoverage
set_option maxHeartbeats 120000000
set_option maxRecDepth 120000
theorem coverage :
    MapleCoverage.covered.length = 3823 ∧ MapleCoverage.covered.Nodup ∧
    CrownUnion.large.length = 1598 ∧ CrownUnion.large.Nodup ∧
    (∀ P ∈ MapleCoverage.covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) ∧
    (∀ P ∈ CrownUnion.large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = P) := by
  obtain ⟨_,l,n,e⟩ := CrownUnion.exclusions
  exact ⟨MapleCoverage.coverage.1,MapleCoverage.coverage.2.1,l,n,MapleCoverage.valid,e⟩
end CrownCoverage
