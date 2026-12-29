import RowanMasks
import YewUnion
/-! Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace RowanUnion
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := YewUnion.masks ++ RowanMasks.masks
def large := masks.map DirectJoint.unpack
def pick (x : Nat) : Bool := (if x < 4525594171803787 then (if x < 4512400024406155 then (if x < 4508014987969611 then (if x < 2256215174289483 then (if x < 2254007502440523 then decide (x = 2254007494051915) else (if x < 2254009649924171 then decide (x = 2254007502440523) else decide (x = 2254009649924171))) else (if x < 2262816421709963 then decide (x = 2256215174289483) else (if x < 4505820133984395 then decide (x = 2262816421709963) else decide (x = 4505820133984395)))) else (if x < 4508014987974731 then (if x < 4508014987970635 then decide (x = 4508014987969611) else (if x < 4508014987971467 then decide (x = 4508014987970635) else decide (x = 4508014987971467))) else (if x < 4508014987979147 then decide (x = 4508014987974731) else (if x < 4508014987993483 then decide (x = 4508014987979147) else decide (x = 4508014987993483))))) else (if x < 4512412967903627 then (if x < 4512404377706891 then (if x < 4512400032270731 then decide (x = 4512400024406155) else (if x < 4512404327762059 then decide (x = 4512400032270731) else decide (x = 4512404327762059))) else (if x < 4512404377969035 then decide (x = 4512404377706891) else (if x < 4512412917696651 then decide (x = 4512404377969035) else decide (x = 4512412917696651)))) else (if x < 4512421507238283 then (if x < 4512413035536779 then decide (x = 4512412967903627) else (if x < 4512421507107211 then decide (x = 4512413035536779) else decide (x = 4512421507107211))) else (if x < 4513497388550283 then decide (x = 4512421507238283) else (if x < 4516802374273163 then decide (x = 4513497388550283) else decide (x = 4516802374273163)))))) else (if x < 20284892176844939 then (if x < 4530005221574731 then (if x < 4529996563548235 then (if x < 4525598466771019 then decide (x = 4525594171803787) else (if x < 4525598466771339 then decide (x = 4525598466771019) else decide (x = 4525598466771339))) else (if x < 4529996563613771 then decide (x = 4529996563548235) else (if x < 4530005153548363 then decide (x = 4529996563613771) else decide (x = 4530005153548363)))) else (if x < 9020402051385419 then (if x < 6756501117212747 then decide (x = 4530005221574731) else (if x < 9018196526958667 then decide (x = 6756501117212747) else decide (x = 9018196526958667))) else (if x < 13513000069761419 then decide (x = 9020402051385419) else (if x < 20266757746919499 then decide (x = 13513000069761419) else decide (x = 20266757746919499))))) else (if x < 27026000122746955 then (if x < 27023801099491403 then (if x < 27022148598044747 then decide (x = 20284892176844939) else (if x < 27023798943422539 then decide (x = 27022148598044747) else decide (x = 27023798943422539))) else (if x < 27025996888741963 then decide (x = 27023801099491403) else (if x < 27025997966678091 then decide (x = 27025996888741963) else decide (x = 27025997966678091)))) else (if x < 27030402464028747 then (if x < 27026004409129035 then decide (x = 27026000122746955) else (if x < 27026004417517643 then decide (x = 27026004409129035) else decide (x = 27026004417517643))) else (if x < 27030411053963339 then decide (x = 27030402464028747) else (if x < 27030411104294987 then decide (x = 27030411053963339) else decide (x = 27030411104294987)))))))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map DirectJoint.unpack YewUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : YewUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : RowanMasks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    RowanMasks.masks.length = 48 ∧ large.length = 1728 ∧ large.Nodup ∧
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
    · exact YewUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact RowanMasks.reject v fresh
end RowanUnion
