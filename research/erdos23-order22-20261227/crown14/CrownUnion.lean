import CrownMasks
import OakUnion
/-! Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace CrownUnion
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := OakUnion.masks ++ CrownMasks.masks
def large := masks.map DirectJoint.unpack
def pick (x : Nat) : Bool := (if x < 9016012536087627 then (if x < 9011605899642955 then (if x < 9009399356000331 then (if x < 9007750088557643 then decide (x = 9007475210651723) else (if x < 9007750088558667 then decide (x = 9007750088557643) else decide (x = 9007750088558667))) else (if x < 9009406876387403 then decide (x = 9009399356000331) else (if x < 9011598379254859 then decide (x = 9009406876387403) else decide (x = 9011598379254859)))) else (if x < 9011614489576523 then (if x < 9011605908097099 then decide (x = 9011605899642955) else (if x < 9011614485382219 then decide (x = 9011605908097099) else decide (x = 9011614485382219))) else (if x < 9016003946154059 then decide (x = 9011614489576523) else (if x < 9016012531893323 then decide (x = 9016003946154059) else decide (x = 9016012531893323))))) else (if x < 9020402052366411 then (if x < 9016029715957835 then (if x < 9016012595791947 then decide (x = 9016012536087627) else (if x < 9016029711729739 then decide (x = 9016012595791947) else decide (x = 9016029711729739))) else (if x < 9016029774678091 then decide (x = 9016029715957835) else (if x < 9016029841785931 then decide (x = 9016029774678091) else decide (x = 9016029841785931)))) else (if x < 9024808629109835 then (if x < 9024792518788171 then decide (x = 9020402052366411) else (if x < 9024808624915531 then decide (x = 9024792518788171) else decide (x = 9024808624915531))) else (if x < 9024825804751947 then decide (x = 9024808629109835) else (if x < 9024825934808139 then decide (x = 9024825804751947) else decide (x = 9024825934808139))))))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map DirectJoint.unpack OakUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : OakUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : CrownMasks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    CrownMasks.masks.length = 24 ∧ large.length = 1598 ∧ large.Nodup ∧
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
    · exact OakUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact CrownMasks.reject v fresh
end CrownUnion
