import YewMasks
import FirUnion
/-! Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace YewUnion
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := FirUnion.masks ++ YewMasks.masks
def large := masks.map DirectJoint.unpack
def pick (x : Nat) : Bool := (if x < 9015997579266443 then (if x < 4530005161871435 then (if x < 4512430080265099 then (if x < 4512406533376075 then (if x < 2282594797355083 then decide (x = 2256206517311563) else decide (x = 2282594797355083)) else (if x < 4512421524021643 then decide (x = 4512406533376075) else decide (x = 4512421524021643))) else (if x < 4525598483685771 then (if x < 4512430081182603 then decide (x = 4512430080265099) else decide (x = 4512430081182603)) else (if x < 4529990129485899 then decide (x = 4525598483685771) else decide (x = 4529990129485899)))) else (if x < 9011599532755339 then (if x < 9008300997872011 then (if x < 5634999248357515 then decide (x = 4530005161871435) else decide (x = 5634999248357515)) else (if x < 9009400509499787 then decide (x = 9008300997872011) else decide (x = 9009400509499787))) else (if x < 9011605975206283 then (if x < 9011605908228491 then decide (x = 9011599532755339) else decide (x = 9011605908228491)) else (if x < 9011605992120715 then decide (x = 9011605975206283) else decide (x = 9011605992120715))))) else (if x < 13515205585799563 then (if x < 9016004021717387 then (if x < 9016003955657099 then (if x < 9016003954608523 then decide (x = 9015997579266443) else decide (x = 9016003954608523)) else (if x < 9016003971522955 then decide (x = 9016003955657099) else decide (x = 9016003971522955))) else (if x < 9016012545722763 then (if x < 9016004139157899 then decide (x = 9016004021717387) else decide (x = 9016004139157899)) else (if x < 9016012611651979 then decide (x = 9016012545722763) else decide (x = 9016012611651979)))) else (if x < 27026004417714251 then (if x < 13524001678821451 then (if x < 13524001678755915 then decide (x = 13515205585799563) else decide (x = 13524001678755915)) else (if x < 19140582962169931 then decide (x = 13524001678821451) else decide (x = 19140582962169931))) else (if x < 27030411104491595 then (if x < 27026004434491467 then decide (x = 27026004417714251) else decide (x = 27026004434491467)) else (if x < 31526299059161163 then decide (x = 27030411104491595) else decide (x = 31526299059161163))))))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map DirectJoint.unpack FirUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : FirUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : YewMasks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    YewMasks.masks.length = 32 ∧ large.length = 1680 ∧ large.Nodup ∧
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
    · exact FirUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact YewMasks.reject v fresh
end YewUnion
