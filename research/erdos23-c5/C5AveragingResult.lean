import C5CertificateTable
import CompactAveragingBridge

namespace Erdos23Compact

/-- Every listed C5 certificate gives a cut of mixed cost at most 17 for any
    eleven independent-set neighborhoods represented by their multiplicities. -/
theorem c5_good_cut (record : Certificate)
    (hrecord : record ∈ c5Records)
    (multiplicities : List (Nat × Nat))
    (hsum : (multiplicities.map Prod.snd).sum = 11)
    (hrange : ∀ pair ∈ multiplicities, 0 < pair.2 → pair.1 < 1024)
    (hindependent : ∀ pair ∈ multiplicities, 0 < pair.2 →
      independent record.edges pair.1 = true) :
    ∃ cut ∈ record.cuts, 0 < cut.2 ∧
      mixedCost record.edges multiplicities cut.1 ≤ 17 := by
  have hall : ∀ candidate ∈ c5Records, check candidate = true := by
    simpa only [List.all_eq_true] using c5Records_checked
  exact checked_exists_good_cut record (hall record hrecord)
    multiplicities hsum hrange hindependent

#print axioms c5_good_cut

end Erdos23Compact
