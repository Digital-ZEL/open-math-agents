import EmberCount
import FjordGroups
/-! Extend the previous census without recomputing the old group checks. -/
namespace FjordCount
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def groups := EmberCount.groups ++ FjordGroups.groups
def parents := groups.map Prod.fst
def terminals := groups.flatMap Prod.snd
private theorem length_join (x y : List KeyGroups.Group) (a b c : Nat)
    (lx : (x.flatMap Prod.snd).length = a) (ly : (y.flatMap Prod.snd).length = b)
    (sum : a + b = c) : ((x ++ y).flatMap Prod.snd).length = c := by
  rw [List.flatMap_append,List.length_append,lx,ly,sum]

theorem verified :
    parents.length = 2318 ∧ parents.Nodup ∧ terminals.length = 66072 ∧ terminals.Nodup ∧
    groups.all KeyGroups.fits = true ∧
    MergeKeys.projects parents FjordRoots.roots = true ∧
    FjordRoots.roots.all (fun r => parents.any (fun p => p % 2^55 == r)) = true := by
  obtain ⟨lp,np,lt,_,ok,project,_⟩ := EmberCount.verified
  have sorted : (FjordGroups.groups.map Prod.fst).IsChain (· < ·) := by decide +kernel
  have fresh : MergeKeys.projects (FjordGroups.groups.map Prod.fst) FjordNew.roots = true :=
    by decide +kernel
  have apart : EmberRoots.roots.Disjoint FjordNew.roots := by
    exact List.disjoint_iff_ne.mpr (List.nodup_append.mp FjordRoots.size.2).2.2
  obtain ⟨unique,distinct,checked⟩ := MergeKeys.merge (x := EmberCount.groups)
    (a := EmberRoots.roots) np sorted.pairwise.nodup project fresh apart ok FjordGroups.fits
  have count : terminals.length = 66072 := by
    unfold terminals groups
    unfold EmberCount.terminals at lt
    have freshCount : (FjordGroups.groups.flatMap Prod.snd).length = 22040 := by
      rw [List.length_flatMap]
      decide +kernel
    exact length_join EmberCount.groups FjordGroups.groups 44032 22040 66072 lt freshCount (by decide)
  exact ⟨by decide +kernel, unique, count, distinct, checked, by decide +kernel, by decide +kernel⟩
end FjordCount
