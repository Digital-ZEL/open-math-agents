import DeepRows
/-! At the last vertex, even adding every incident edge must reach the lower bound. -/
namespace Mass
open BaseCut PrefixTree Finset
variable {n a lo hi : ℕ}
theorem upper (E : Edges n) : volume E ≤ 2 * E.card := by
  have sum : (∑ i : Fin n, ∑ j : Fin n, if (i,j) ∈ E then 1 else 0) = E.card := by
    rw [← Finset.sum_product _ _ (fun p => if p ∈ E then (1:ℕ) else 0)]
    simp
  unfold volume
  simp only [card_filter]
  calc
    _ ≤ ∑ i : Fin n, ∑ j : Fin n,
      ((if (i,j) ∈ E then 1 else 0) + (if (j,i) ∈ E then 1 else 0)) := by
      refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
      split_ifs <;> simp_all
    _ = 2 * E.card := by
      simp_rw [sum_add_distrib]
      rw [sum, sum_comm, sum, two_mul]

theorem last {H : Matrix n} (h : RangeTree.Peak H a lo hi)
    (k : Nat) (r : Fin n) (J : Finset (Fin n))
    (eq : Eligible.add (PrefixTree.slice H k) r J = PrefixTree.slice H (k+1))
    (hk : k+1 = n) : lo ≤ 2*((PrefixTree.slice H k).card+J.card) := by
  have room := (of_decide_eq_true (RangeTree.room_safe h.1 (k+1))).2
  have emp : late n (k+1) = ∅ := by ext i; simp [late,hk]
  rw [emp, card_empty,zero_mul,mul_zero,add_zero,←eq] at room
  refine room.trans ((upper _).trans (Nat.mul_le_mul_left 2 ?_))
  exact (card_union_le _ _).trans (Nat.add_le_add_left card_image_le _)
end Mass
