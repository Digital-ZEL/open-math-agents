import SmallMasks
import AllRows
namespace More13
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := AllRows.left ++ SmallMasks.masks
def excluded := masks.map Joint.unpack

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map Joint.unpack AllRows.distinct.2.1, by decide +kernel,?_⟩
  have sep : AllRows.left.all (fun m => !(SmallMasks.masks.contains m)) = true := by decide +kernel
  intro x hx y hy h
  subst y
  have n := List.all_eq_true.mp sep x hx
  simp at n
  exact n hy

theorem exclusions :
    SmallMasks.masks.length = 512 ∧ excluded.length = 3247 ∧ excluded.Nodup ∧
    (∀ P ∈ excluded, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = P) := by
  refine ⟨by decide +kernel, by rw [excluded,List.length_map]; decide +kernel,
    Joint.distinct unique (by decide +kernel),?_⟩
  intro P mem
  obtain ⟨v,h,rfl⟩ := List.mem_map.mp mem
  rcases List.mem_append.mp h with old|fresh
  · exact AllRows.exclusions.2.2.2.2.1 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
  · exact SmallMasks.reject v fresh
end More13
