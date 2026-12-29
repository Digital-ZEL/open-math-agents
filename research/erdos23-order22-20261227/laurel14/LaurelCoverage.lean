import JuniperCoverage
import LaurelUnion
/-! Count distinct decoded prefixes and discharge both families together. -/
namespace LaurelCoverage
set_option maxHeartbeats 120000000
set_option maxRecDepth 120000
theorem coverage :
    JuniperCoverage.covered.length = 4559 ∧ JuniperCoverage.covered.Nodup ∧
    LaurelUnion.large.length = 1752 ∧ LaurelUnion.large.Nodup ∧
    (∀ P ∈ JuniperCoverage.covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) ∧
    (∀ P ∈ LaurelUnion.large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
      PrefixTree.slice H 11 = P) := by
  obtain ⟨_,l,n,e⟩ := LaurelUnion.exclusions
  exact ⟨JuniperCoverage.coverage.1,JuniperCoverage.coverage.2.1,l,n,JuniperCoverage.valid,e⟩
end LaurelCoverage
