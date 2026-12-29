import FirMasks
import AshUnion
/-! Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace FirUnion
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := AshUnion.masks ++ FirMasks.masks
def large := masks.map DirectJoint.unpack
def pick (x : Nat) : Bool := (if x < 9025342274607179 then (if x < 4508049280862603 then (if x < 4505802962504075 then (if x < 2256202306356299 then (if x < 1146259201132619 then decide (x = 1136933695785035) else decide (x = 1146259201132619)) else (if x < 2270493667887243 then decide (x = 2256202306356299) else decide (x = 2270493667887243))) else (if x < 4508014887587979 then (if x < 4505824437471627 then decide (x = 4505802962504075) else decide (x = 4505824437471627)) else (if x < 4508040640989323 then decide (x = 4508014887587979) else decide (x = 4508040640989323)))) else (if x < 9007758678493259 then (if x < 6757607121487947 then (if x < 4512430096980043 then decide (x = 4508049280862603) else decide (x = 4512430096980043)) else (if x < 9007483800586315 then decide (x = 6757607121487947) else decide (x = 9007483800586315))) else (if x < 9016021134477387 then (if x < 9011640259381323 then decide (x = 9007758678493259) else decide (x = 9011640259381323)) else (if x < 9020402051450955 then decide (x = 9016021134477387) else decide (x = 9020402051450955))))) else (if x < 20268401675210891 then (if x < 9029198085691467 then (if x < 9029190565304395 then (if x < 9026992619984971 then decide (x = 9025342274607179) else decide (x = 9026992619984971)) else (if x < 9029191643240523 then decide (x = 9029190565304395) else decide (x = 9029191643240523))) else (if x < 13515214125402251 then (if x < 13515205552377995 then decide (x = 9029198085691467) else decide (x = 13515205552377995)) else (if x < 13515214242720139 then decide (x = 13515214125402251) else decide (x = 13515214242720139)))) else (if x < 27026004476233803 then (if x < 27023799010527307 then (if x < 27023797936785483 then decide (x = 20268401675210891) else decide (x = 27023797936785483)) else (if x < 27025998033782859 then decide (x = 27023799010527307) else decide (x = 27025998033782859))) else (if x < 27030402455636043 then (if x < 27030396080293963 then decide (x = 27026004476233803) else decide (x = 27030396080293963)) else (if x < 27030411112679499 then decide (x = 27030402455636043) else decide (x = 27030411112679499))))))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map DirectJoint.unpack AshUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : AshUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : FirMasks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    FirMasks.masks.length = 32 ∧ large.length = 1648 ∧ large.Nodup ∧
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
    · exact AshUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact FirMasks.reject v fresh
end FirUnion
