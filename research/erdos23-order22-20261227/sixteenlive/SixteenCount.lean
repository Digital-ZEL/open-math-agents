import KeyCount
import FreshGroups
/-! Extend the previous census without recomputing the old group checks. -/
namespace SixteenCount
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def groups := KeyBundle.groups ++ FreshGroups.groups
def parents := groups.map Prod.fst
def terminals := groups.flatMap Prod.snd
theorem verified :
    parents.length = 281 ∧ parents.Nodup ∧ terminals.length = 4363 ∧ terminals.Nodup ∧
    groups.all KeyGroups.fits = true ∧
    MergeKeys.projects parents SixteenRoots.roots = true ∧
    SixteenRoots.roots.all (fun r => parents.any (fun p => p % 2^55 == r)) = true := by
  obtain ⟨lp,np,lt,_,ok,project,_⟩ := KeyCount.verified
  have sorted : (FreshGroups.groups.map Prod.fst).IsChain (· < ·) := by decide +kernel
  have fresh : MergeKeys.projects (FreshGroups.groups.map Prod.fst) VolumeFour.roots = true :=
    by decide +kernel
  have apart : TwelveRoots.roots.Disjoint VolumeFour.roots := by
    exact List.disjoint_iff_ne.mpr (List.nodup_append.mp SixteenRoots.size.2).2.2
  obtain ⟨unique,distinct,checked⟩ := MergeKeys.merge (x := KeyBundle.groups)
    (a := TwelveRoots.roots) np sorted.pairwise.nodup project fresh apart ok FreshGroups.fits
  have count : terminals.length = 4363 := by
    rw [terminals,groups,List.flatMap_append,List.length_append]
    change KeyCount.terminals.length + _ = 4363
    rw [lt]
    decide +kernel
  exact ⟨by decide +kernel, unique, count, distinct, checked, by decide +kernel, by decide +kernel⟩
end SixteenCount
