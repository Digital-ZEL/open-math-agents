import Live22
/-! Relate full-graph bit decoding to the eleven-vertex prefix decoder. -/
namespace PrefixUnion
set_option maxHeartbeats 12000000
set_option maxRecDepth 32000

theorem same (m : Nat) (b : m < 2^55) : LiveBranch.unpack m = Joint.unpack m := by
  ext ⟨i,j⟩
  simp only [LiveBranch.unpack, Joint.unpack, Finset.mem_filter, Finset.mem_univ, true_and]
  by_cases lt : j < i
  · have h : j.val < i.val := lt
    simp only [lt, true_and, Aligned.graph, max_eq_left h.le, min_eq_right h.le]
    by_cases low : i.val < 11
    · simp [low, ne_of_gt h]
    · have z : 55 ≤ i.val * (i.val - 1) / 2 + j.val := by
        have t := Nat.mul_le_mul (show 11 ≤ i.val by omega) (show 10 ≤ i.val-1 by omega)
        omega
      have small := b.trans_le (Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) z)
      simp [low, Nat.testBit_eq_false_of_lt small]
  · simp [lt]

theorem join (xs : List Nat) (unique : xs.Nodup)
    (bound : xs.all (fun m => decide (m < 2^55)) = true)
    (apart : AllRows.left.all (fun m => !(xs.contains m)) = true) :
    (AllRows.small ++ xs.map LiveBranch.unpack).Nodup := by
  have eq : xs.map LiveBranch.unpack = xs.map Joint.unpack := by
    exact List.map_congr_left fun x hx => same x (of_decide_eq_true (List.all_eq_true.mp bound x hx))
  rw [eq,AllRows.small,← List.map_append]
  apply Joint.distinct
  · apply List.nodup_append.mpr
    refine ⟨List.Nodup.of_map Joint.unpack AllRows.distinct.2.1,unique,?_⟩
    intro x hx y hy h
    subst y
    have n := List.all_eq_true.mp apart x hx
    simp at n
    exact n hy
  · rw [List.all_append,bound]
    decide +kernel
end PrefixUnion
