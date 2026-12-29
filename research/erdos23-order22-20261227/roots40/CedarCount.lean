import BirchCount
import CedarGroups
/-! Extend the previous census without recomputing the old group checks. -/
namespace CedarCount
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def groups := BirchCount.groups ++ CedarGroups.groups
def parents := groups.map Prod.fst
def terminals := groups.flatMap Prod.snd
theorem verified :
    parents.length = 1092 ∧ parents.Nodup ∧ terminals.length = 22999 ∧ terminals.Nodup ∧
    groups.all KeyGroups.fits = true ∧
    MergeKeys.projects parents CedarRoots.roots = true ∧
    CedarRoots.roots.all (fun r => parents.any (fun p => p % 2^55 == r)) = true := by
  obtain ⟨lp,np,lt,_,ok,project,_⟩ := BirchCount.verified
  have sorted : (CedarGroups.groups.map Prod.fst).IsChain (· < ·) := by decide +kernel
  have fresh : MergeKeys.projects (CedarGroups.groups.map Prod.fst) CedarNew.roots = true :=
    by decide +kernel
  have apart : BirchRoots.roots.Disjoint CedarNew.roots := by
    exact List.disjoint_iff_ne.mpr (List.nodup_append.mp CedarRoots.size.2).2.2
  obtain ⟨unique,distinct,checked⟩ := MergeKeys.merge (x := BirchCount.groups)
    (a := BirchRoots.roots) np sorted.pairwise.nodup project fresh apart ok CedarGroups.fits
  have count : terminals.length = 22999 := by
    rw [terminals,groups,List.flatMap_append,List.length_append]
    change BirchCount.terminals.length + _ = 22999
    rw [lt]
    decide +kernel
  exact ⟨by decide +kernel, unique, count, distinct, checked, by decide +kernel, by decide +kernel⟩
end CedarCount
