import KeyBundle
/-! The sorted low-bit projections separate the parent groups. -/
namespace KeyCount
open KeyBundle
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def parents := groups.map Prod.fst
def terminals := groups.flatMap Prod.snd
theorem verified :
    parents.length = 181 ∧ parents.Nodup ∧ terminals.length = 2404 ∧ terminals.Nodup ∧
    groups.all KeyGroups.fits = true ∧
    parents.all (fun p => TwelveRoots.roots.contains (p % 2^55)) = true ∧
    TwelveRoots.roots.all (fun r => parents.any (fun p => p % 2^55 == r)) = true := by
  have sorted : parents.IsChain (· < ·) := by decide +kernel
  have unique := sorted.pairwise.nodup
  exact ⟨by decide +kernel, unique, by decide +kernel, KeyGroups.distinct groups unique ok,
    ok, by decide +kernel, by decide +kernel⟩
end KeyCount
