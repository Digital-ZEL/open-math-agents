import TwinMasks
import CrownUnion
/-! Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace TwinUnion
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := CrownUnion.masks ++ TwinMasks.masks
def large := masks.map DirectJoint.unpack
def pick (x : Nat) : Bool := (if x < 4507999829820491 then decide (x = 4507998215013451) else decide (x = 4507999829820491))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map DirectJoint.unpack CrownUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : CrownUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : TwinMasks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    TwinMasks.masks.length = 2 ∧ large.length = 1600 ∧ large.Nodup ∧
    (∀ P ∈ large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = P) := by
  refine ⟨by decide +kernel, by rw [large,List.length_map]; decide +kernel,?_,?_⟩
  · have b : masks.all (fun m => decide (m < 2^55)) = true := by decide +kernel
    apply List.Nodup.map_on _ unique
    intro x hx y hy
    exact DirectJoint.inject (of_decide_eq_true (List.all_eq_true.mp b x hx))
      (of_decide_eq_true (List.all_eq_true.mp b y hy))
  · intro P mem
    obtain ⟨v,h,rfl⟩ := List.mem_map.mp mem
    rcases List.mem_append.mp h with old|fresh
    · exact CrownUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact TwinMasks.reject v fresh
end TwinUnion
