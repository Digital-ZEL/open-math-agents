import Deeper14
import AllRows
namespace Extended14
set_option maxHeartbeats 90000000
set_option maxRecDepth 32000
def masks := AllRows.right ++ Deeper14.masks
def large := masks.map DirectJoint.unpack

theorem exclusions :
    Deeper14.masks.length = 64 ∧ large.length = 518 ∧ large.Nodup ∧
    (∀ P ∈ large, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = P) := by
  have distinct : masks.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨List.Nodup.of_map DirectJoint.unpack AllRows.distinct.2.2.2, by decide +kernel,?_⟩
    have sep : AllRows.right.all (fun m => !(Deeper14.masks.contains m)) = true := by decide +kernel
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
    · exact AllRows.exclusions.2.2.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact Deeper14.reject v fresh
end Extended14
