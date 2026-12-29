import CedarCount
import DeltaGroups
/-! Extend the previous census without recomputing the old group checks. -/
namespace DeltaCount
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def groups := CedarCount.groups ++ DeltaGroups.groups
def parents := groups.map Prod.fst
def terminals := groups.flatMap Prod.snd
theorem verified :
    parents.length = 1430 ∧ parents.Nodup ∧ terminals.length = 31815 ∧ terminals.Nodup ∧
    groups.all KeyGroups.fits = true ∧
    MergeKeys.projects parents DeltaRoots.roots = true ∧
    DeltaRoots.roots.all (fun r => parents.any (fun p => p % 2^55 == r)) = true := by
  obtain ⟨lp,np,lt,_,ok,project,_⟩ := CedarCount.verified
  have sorted : (DeltaGroups.groups.map Prod.fst).IsChain (· < ·) := by decide +kernel
  have fresh : MergeKeys.projects (DeltaGroups.groups.map Prod.fst) DeltaNew.roots = true :=
    by decide +kernel
  have apart : CedarRoots.roots.Disjoint DeltaNew.roots := by
    exact List.disjoint_iff_ne.mpr (List.nodup_append.mp DeltaRoots.size.2).2.2
  obtain ⟨unique,distinct,checked⟩ := MergeKeys.merge (x := CedarCount.groups)
    (a := CedarRoots.roots) np sorted.pairwise.nodup project fresh apart ok DeltaGroups.fits
  have count : terminals.length = 31815 := by
    rw [terminals,groups,List.flatMap_append,List.length_append]
    change CedarCount.terminals.length + _ = 31815
    rw [lt]
    decide +kernel
  exact ⟨by decide +kernel, unique, count, distinct, checked, by decide +kernel, by decide +kernel⟩
end DeltaCount
