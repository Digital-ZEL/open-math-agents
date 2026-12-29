import AshMasks
import TwinUnion
/-! Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace AshUnion
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := TwinUnion.masks ++ AshMasks.masks
def large := masks.map DirectJoint.unpack
def pick (x : Nat) : Bool := (if x < 9009400434526347 then (if x < 4529996513282443 then (if x < 4512430080272779 then (if x < 4512397885311115 then decide (x = 4505841609345163) else decide (x = 4512397885311115)) else (if x < 4514596908566667 then decide (x = 4512430080272779) else decide (x = 4514596908566667))) else (if x < 9008300922898571 then (if x < 4530013693151307 then decide (x = 4529996513282443) else decide (x = 4530013693151307)) else (if x < 9008300990007435 then decide (x = 9008300922898571) else decide (x = 9008300990007435)))) else (if x < 13515214142179467 then (if x < 9016012545067147 then (if x < 9011601747347595 then decide (x = 9009400434526347) else decide (x = 9011601747347595)) else (if x < 11261202537777291 then decide (x = 9016012545067147) else decide (x = 11261202537777291))) else (if x < 27030402465138763 then (if x < 13537195767961675 then decide (x = 13515214142179467) else decide (x = 13537195767961675)) else (if x < 31529612752197707 then decide (x = 27030402465138763) else decide (x = 31529612752197707)))))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map DirectJoint.unpack TwinUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : TwinUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : AshMasks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    AshMasks.masks.length = 16 ∧ large.length = 1616 ∧ large.Nodup ∧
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
    · exact TwinUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact AshMasks.reject v fresh
end AshUnion
