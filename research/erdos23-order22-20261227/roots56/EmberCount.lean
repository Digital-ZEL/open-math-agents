import DeltaCount
import EmberGroups
/-! Extend the previous census without recomputing the old group checks. -/
namespace EmberCount
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def groups := DeltaCount.groups ++ EmberGroups.groups
def parents := groups.map Prod.fst
def terminals := groups.flatMap Prod.snd
private theorem length_join (x y : List KeyGroups.Group) (a b c : Nat)
    (lx : (x.flatMap Prod.snd).length = a) (ly : (y.flatMap Prod.snd).length = b)
    (sum : a + b = c) : ((x ++ y).flatMap Prod.snd).length = c := by
  rw [List.flatMap_append,List.length_append,lx,ly,sum]

theorem verified :
    parents.length = 1817 ∧ parents.Nodup ∧ terminals.length = 44032 ∧ terminals.Nodup ∧
    groups.all KeyGroups.fits = true ∧
    MergeKeys.projects parents EmberRoots.roots = true ∧
    EmberRoots.roots.all (fun r => parents.any (fun p => p % 2^55 == r)) = true := by
  obtain ⟨lp,np,lt,_,ok,project,_⟩ := DeltaCount.verified
  have sorted : (EmberGroups.groups.map Prod.fst).IsChain (· < ·) := by decide +kernel
  have fresh : MergeKeys.projects (EmberGroups.groups.map Prod.fst) EmberNew.roots = true :=
    by decide +kernel
  have apart : DeltaRoots.roots.Disjoint EmberNew.roots := by
    exact List.disjoint_iff_ne.mpr (List.nodup_append.mp EmberRoots.size.2).2.2
  obtain ⟨unique,distinct,checked⟩ := MergeKeys.merge (x := DeltaCount.groups)
    (a := DeltaRoots.roots) np sorted.pairwise.nodup project fresh apart ok EmberGroups.fits
  have count : terminals.length = 44032 := by
    unfold terminals groups
    unfold DeltaCount.terminals at lt
    have freshCount : (EmberGroups.groups.flatMap Prod.snd).length = 12217 := by
      rw [List.length_flatMap]
      decide +kernel
    exact length_join DeltaCount.groups EmberGroups.groups 31815 12217 44032 lt freshCount (by decide)
  exact ⟨by decide +kernel, unique, count, distinct, checked, by decide +kernel, by decide +kernel⟩
end EmberCount
