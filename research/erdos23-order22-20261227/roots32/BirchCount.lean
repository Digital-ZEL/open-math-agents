import AtlasCount
import BirchGroups
/-! Extend the previous census without recomputing the old group checks. -/
namespace BirchCount
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def groups := AtlasCount.groups ++ BirchGroups.groups
def parents := groups.map Prod.fst
def terminals := groups.flatMap Prod.snd
theorem verified :
    parents.length = 792 ∧ parents.Nodup ∧ terminals.length = 15386 ∧ terminals.Nodup ∧
    groups.all KeyGroups.fits = true ∧
    MergeKeys.projects parents BirchRoots.roots = true ∧
    BirchRoots.roots.all (fun r => parents.any (fun p => p % 2^55 == r)) = true := by
  obtain ⟨lp,np,lt,_,ok,project,_⟩ := AtlasCount.verified
  have sorted : (BirchGroups.groups.map Prod.fst).IsChain (· < ·) := by decide +kernel
  have fresh : MergeKeys.projects (BirchGroups.groups.map Prod.fst) BirchNew.roots = true :=
    by decide +kernel
  have apart : AtlasRoots.roots.Disjoint BirchNew.roots := by
    exact List.disjoint_iff_ne.mpr (List.nodup_append.mp BirchRoots.size.2).2.2
  obtain ⟨unique,distinct,checked⟩ := MergeKeys.merge (x := AtlasCount.groups)
    (a := AtlasRoots.roots) np sorted.pairwise.nodup project fresh apart ok BirchGroups.fits
  have count : terminals.length = 15386 := by
    rw [terminals,groups,List.flatMap_append,List.length_append]
    change AtlasCount.terminals.length + _ = 15386
    rw [lt]
    decide +kernel
  exact ⟨by decide +kernel, unique, count, distinct, checked, by decide +kernel, by decide +kernel⟩
end BirchCount
