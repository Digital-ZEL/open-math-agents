import SixteenCount
import AtlasGroups
/-! Extend the previous census without recomputing the old group checks. -/
namespace AtlasCount
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def groups := SixteenCount.groups ++ AtlasGroups.groups
def parents := groups.map Prod.fst
def terminals := groups.flatMap Prod.snd
theorem verified :
    parents.length = 516 ∧ parents.Nodup ∧ terminals.length = 9056 ∧ terminals.Nodup ∧
    groups.all KeyGroups.fits = true ∧
    MergeKeys.projects parents AtlasRoots.roots = true ∧
    AtlasRoots.roots.all (fun r => parents.any (fun p => p % 2^55 == r)) = true := by
  obtain ⟨lp,np,lt,_,ok,project,_⟩ := SixteenCount.verified
  have sorted : (AtlasGroups.groups.map Prod.fst).IsChain (· < ·) := by decide +kernel
  have fresh : MergeKeys.projects (AtlasGroups.groups.map Prod.fst) AtlasNew.roots = true :=
    by decide +kernel
  have apart : SixteenRoots.roots.Disjoint AtlasNew.roots := by
    exact List.disjoint_iff_ne.mpr (List.nodup_append.mp AtlasRoots.size.2).2.2
  obtain ⟨unique,distinct,checked⟩ := MergeKeys.merge (x := SixteenCount.groups)
    (a := SixteenRoots.roots) np sorted.pairwise.nodup project fresh apart ok AtlasGroups.fits
  have count : terminals.length = 9056 := by
    rw [terminals,groups,List.flatMap_append,List.length_append]
    change SixteenCount.terminals.length + _ = 9056
    rw [lt]
    decide +kernel
  exact ⟨by decide +kernel, unique, count, distinct, checked, by decide +kernel, by decide +kernel⟩
end AtlasCount
