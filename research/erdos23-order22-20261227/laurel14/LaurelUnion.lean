import LaurelMasks
import RowanUnion
/-! Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace LaurelUnion
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := RowanUnion.masks ++ LaurelMasks.masks
def large := masks.map DirectJoint.unpack
def pick (x : Nat) : Bool := (if x < 13515205535991947 then (if x < 4508014987982923 then (if x < 2262799258751115 then (if x < 2254003232837771 then decide (x = 2254003148818507) else (if x < 2256223646849099 then decide (x = 2254003232837771) else decide (x = 2256223646849099))) else (if x < 2271595326474379 then decide (x = 2262799258751115) else (if x < 4505841617209739 then decide (x = 2271595326474379) else decide (x = 4505841617209739)))) else (if x < 4512412975827019 then (if x < 4512397943441483 then decide (x = 4508014987982923) else (if x < 4512412967641483 then decide (x = 4512397943441483) else decide (x = 4512412967641483))) else (if x < 4522293481572491 then decide (x = 4512412975827019) else (if x < 4523392993200267 then decide (x = 4522293481572491) else decide (x = 4523392993200267))))) else (if x < 22522398348281995 then (if x < 22519134164158539 then (if x < 13529492802832459 then decide (x = 13515205535991947) else (if x < 19158992270002315 then decide (x = 13529492802832459) else decide (x = 19158992270002315))) else (if x < 22520233675786315 then decide (x = 22519134164158539) else (if x < 22520240118237259 then decide (x = 22520233675786315) else decide (x = 22520240118237259)))) else (if x < 31529604095215691 then (if x < 22539990592456779 then decide (x = 22522398348281995) else (if x < 31527405013239883 then decide (x = 22539990592456779) else decide (x = 31527405013239883))) else (if x < 31529604095281227 then decide (x = 31529604095215691) else (if x < 31529612686133323 then decide (x = 31529604095281227) else decide (x = 31529612686133323))))))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map DirectJoint.unpack RowanUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : RowanUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : LaurelMasks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    LaurelMasks.masks.length = 24 ∧ large.length = 1752 ∧ large.Nodup ∧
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
    · exact RowanUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact LaurelMasks.reject v fresh
end LaurelUnion
