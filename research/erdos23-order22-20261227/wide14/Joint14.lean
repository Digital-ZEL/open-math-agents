import Wider14
import Extended14
namespace Joint14
set_option maxHeartbeats 200000000
set_option maxRecDepth 120000
def masks := Extended14.masks ++ Wider14.masks
def large := masks.map DirectJoint.unpack

theorem exclusions :
    Wider14.masks.length = 448 ∧ large.length = 966 ∧ large.Nodup ∧
    (∀ P ∈ large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = P) := by
  have distinct : masks.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨List.Nodup.of_map DirectJoint.unpack Extended14.exclusions.2.2.1, by decide +kernel,?_⟩
    have sep : Extended14.masks.all (fun m => !(Wider14.masks.contains m)) = true := by decide +kernel
    intro x hx y hy h
    subst y
    have n := List.all_eq_true.mp sep x hx
    simp at n
    exact n hy
  refine ⟨by decide +kernel, by rw [large,List.length_map]; decide +kernel,?_,?_⟩
  · have b : masks.all (fun m => decide (m < 2^55)) = true := by decide +kernel
    apply List.Nodup.map_on _ distinct
    intro x hx y hy
    exact DirectJoint.inject (of_decide_eq_true (List.all_eq_true.mp b x hx))
      (of_decide_eq_true (List.all_eq_true.mp b y hy))
  · intro P mem
    obtain ⟨v,h,rfl⟩ := List.mem_map.mp mem
    rcases List.mem_append.mp h with old|fresh
    · exact Extended14.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact Wider14.reject v fresh
end Joint14
