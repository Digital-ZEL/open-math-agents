import SweepReduction
/-! Unequal positive cut weights for order-13 prefixes and the conditional order-22 reduction. -/
namespace Tilt
open Finset PrefixSweep PrefixCutBudget
open scoped Classical
set_option maxHeartbeats 60000000
set_option maxRecDepth 120000
structure Entry where
  row : Row 13
  p : ℕ
  q : ℕ

def fee (e : Entry) (U : Part 13) :=
  let i := (U ∩ e.row.left).card
  let j := (U ∩ e.row.right).card
  e.p * min i (1+j+2) + e.q * min j (1+i+2)

def search (e : Entry) : Tree 13 → Part 13 → Bool
  | .tip, U => decide (fee e U ≤ e.row.v)
  | .node x l r, U =>
    search e l (U.erase x) &&
    search e r (U.filter fun y => (x,y) ∉ e.row.edges ∧ (y,x) ∉ e.row.edges)

theorem sound (e : Entry) (t : Tree 13) (U : Part 13)
    (h : search e t U = true) (K : Part 13) (sub : K ⊆ U)
    (free : independent K e.row.edges) : fee e K ≤ e.row.v := by
  induction t generalizing U with
  | tip =>
    have a := card_le_card (inter_subset_inter sub (Subset.refl e.row.left))
    have b := card_le_card (inter_subset_inter sub (Subset.refl e.row.right))
    rw [search] at h
    have hu : fee e U ≤ e.row.v := of_decide_eq_true h
    apply le_trans _ hu
    unfold fee
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (min_le_min a (by omega)))
      (Nat.mul_le_mul_left _ (min_le_min b (by omega)))
  | node x l r il ir =>
    rw [search,Bool.and_eq_true] at h
    by_cases hx : x ∈ K
    · apply ir _ h.2
      intro y hy
      exact mem_filter.mpr ⟨sub hy,fun i => free (x,y) i hx hy,fun i => free (y,x) i hy hx⟩
    · apply il _ h.1
      intro y hy
      exact mem_erase.mpr ⟨fun eq => hx (eq ▸ hy),sub hy⟩

def valid (e : Entry) : Bool :=
  decide (e.row.left ≠ e.row.right ∧ (univ \ (e.row.left ∪ e.row.right)).card ≤ 2 ∧
    (e.p+e.q)*(27-(both e.row).card) + 8*e.row.v < 18*(e.p+e.q)) &&
    search e e.row.tree (e.row.left ∪ e.row.right)

theorem solve (e : Entry) (ok : valid e = true)
    (H : BaseCut.Matrix 13) (h : RangeTree.Band H 8 36 54)
    (old : e.row.edges ⊆ PrefixTree.slice H 13) : BaseCut.Weights H 8 := by
  unfold valid at ok
  obtain ⟨d,tree⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨neq,late,margin⟩ := of_decide_eq_true d
  refine ⟨{e.row.left,e.row.right},fun S => if S = e.row.left then e.p else e.q,?_⟩
  intro J free
  have f : independent J e.row.edges := by
    intro z hz hi hj
    exact free _ hi _ hj (mem_filter.mp (old hz)).2.2.2
  have u := sound e _ _ tree (J ∩ (e.row.left ∪ e.row.right)) inter_subset_right
    (fun z hz hi hj => f z hz (mem_inter.mp hi).1 (mem_inter.mp hj).1)
  have eqS : J ∩ (e.row.left ∪ e.row.right) ∩ e.row.left = J ∩ e.row.left := by ext; simp
  have eqT : J ∩ (e.row.left ∪ e.row.right) ∩ e.row.right = J ∩ e.row.right := by ext; simp
  unfold fee at u
  simp only [eqS,eqT] at u
  have k := (card_le_card (sdiff_subset_sdiff (subset_univ J) (Subset.refl _))).trans late
  have prices := (Nat.add_le_add (Nat.mul_le_mul_left e.p (capPrice J _ _ _ k))
    (Nat.mul_le_mul_left e.q (capPrice J e.row.right e.row.left 2 (by rw [union_comm]; exact k)))).trans u
  have sub : both e.row ⊆ PrefixTree.slice H 13 := Subset.trans (filter_subset _ _) old
  have limit := SweepTransfer.cap H 8 27 h
  have a := Nat.mul_le_mul_left e.p (capCost (S:=e.row.left) sub limit (fun _ he => (mem_filter.mp he).2.1))
  have b := Nat.mul_le_mul_left e.q (capCost (S:=e.row.right) sub limit (fun _ he => (mem_filter.mp he).2.2))
  rw [sum_pair neq,sum_pair neq,SweepTransfer.cost_eq H 8 27 h,SweepTransfer.cost_eq H 8 27 h]
  simp only [if_neg (Ne.symm neq)]
  change e.p * (2 * _ + 8 * (2 * PrefixCutBudget.price J e.row.left)) +
    e.q * (2 * _ + 8 * (2 * PrefixCutBudget.price J e.row.right)) < e.p * 36 + e.q * 36
  linarith only [a,b,prices,margin]

def entries : List Entry := [
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 6),(10, 1),(10, 2)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 6, (.node 0 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) .tip) .tip)⟩, 1, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 1),(10, 2),(10, 3),(10, 4),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 6, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 2, 1⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(10, 4),(10, 5),(10, 9)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 1),(10, 2),(10, 3)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 1),(10, 2),(10, 3),(10, 4)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) (.node 6 .tip .tip)) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(8, 7),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 6),(9, 7),(10, 1),(10, 2),(10, 3),(10, 4)}, {1,2,3,4,5,6,7}, {0,8,9,10}, 9, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 5 .tip .tip)) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 1),(10, 2),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 3),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 5 .tip .tip)) .tip) .tip) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 1),(10, 2),(10, 3),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) (.node 6 .tip .tip)) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(10, 4),(10, 5)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) .tip) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(9, 5),(10, 4),(10, 5)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 1),(10, 2),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 1),(10, 2),(10, 3),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) (.node 6 .tip .tip)) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 5),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 5 .tip .tip)) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 1),(10, 5),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 6),(10, 1),(10, 2),(10, 3),(10, 4),(10, 5),(10, 6)}, {1,2,3,4,5,6,7}, {0,8,9,10}, 9, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(10, 3),(10, 4),(10, 9)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 5),(10, 3),(10, 4),(10, 9)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(10, 4),(10, 5),(10, 9)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 6),(10, 9)}, {0,7,8,9}, {1,2,3,4,5,6,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) .tip) (.node 9 .tip .tip))⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(10, 4),(10, 5),(10, 6),(10, 9)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 5),(9, 6),(10, 1),(10, 2),(10, 3)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 2),(10, 4)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 5),(9, 6),(10, 1),(10, 2),(10, 4)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(10, 3),(10, 4)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 10 .tip .tip)) .tip) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 5),(10, 3),(10, 4)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 1 (.node 2 (.node 3 (.node 4 (.node 5 .tip .tip) .tip) .tip) (.node 3 .tip .tip)) (.node 10 .tip .tip))⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(8, 1),(8, 2),(8, 3),(8, 5),(9, 1),(9, 2),(9, 4),(9, 5),(10, 3),(10, 4)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 1 (.node 2 (.node 3 (.node 4 (.node 5 .tip .tip) .tip) .tip) (.node 3 .tip .tip)) (.node 10 .tip .tip))⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(8, 7),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 6),(10, 1),(10, 2),(10, 3),(10, 4)}, {1,2,3,4,5,6,7}, {0,8,9,10}, 9, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 5),(10, 3),(10, 5)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 1 (.node 2 (.node 3 (.node 5 (.node 4 .tip .tip) .tip) .tip) (.node 3 .tip .tip)) (.node 10 .tip .tip))⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 3),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 5 .tip .tip)) .tip) (.node 6 .tip .tip)) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(10, 4),(10, 5)}, {1,2,3,4,5}, {0,6,7,8,9,10}, 9, (.node 1 (.node 2 (.node 3 (.node 4 (.node 5 .tip .tip) .tip) .tip) (.node 4 .tip .tip)) (.node 10 .tip .tip))⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(10, 1),(10, 4),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 10 .tip .tip)) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 4),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 5),(9, 6),(10, 1),(10, 4),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(9, 5),(10, 1),(10, 2),(10, 4),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) (.node 5 .tip .tip)) .tip) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 5),(10, 1),(10, 2),(10, 4),(10, 5)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) .tip) (.node 6 .tip .tip)) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 6),(10, 1),(10, 2),(10, 3),(10, 4),(10, 5)}, {1,2,3,4,5,6,7}, {0,8,9,10}, 9, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 6 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 1),(10, 2),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 3),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 6 .tip .tip)) .tip) (.node 6 .tip .tip)) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 4),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 5),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 1),(10, 5),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 5),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 5 .tip .tip)) .tip) (.node 6 .tip .tip)) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(10, 4),(10, 5),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 10 .tip .tip)) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 4),(10, 5),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 5),(9, 6),(10, 4),(10, 5),(10, 6)}, {1,2,3,4,5,6}, {0,7,8,9,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(8, 7),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 6),(10, 1),(10, 2),(10, 3),(10, 7)}, {1,2,3,4,5,6,7}, {0,8,9,10}, 9, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip)⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 9)}, {0,7,8,9}, {1,2,3,4,5,6,10}, 9, (.node 0 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) .tip) (.node 9 .tip .tip))⟩, 2, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 5),(10, 8),(10, 9)}, {0,6,7,8,9}, {1,2,3,4,5,10}, 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) .tip) (.node 8 .tip .tip)) (.node 10 .tip .tip))⟩, 2, 3⟩]

def edges (e : Entry) := e.row.edges
theorem ok : entries.all valid = true := by decide +kernel
theorem verified : entries.length = 51 ∧ (entries.map edges).Nodup ∧
    ∀ e ∈ entries, ∀ H : BaseCut.Matrix 13, RangeTree.Band H 8 36 54 →
      e.row.edges ⊆ PrefixTree.slice H 13 → BaseCut.Weights H 8 :=
  ⟨by decide +kernel, List.Nodup.of_map SweepTransfer.key (by decide +kernel),
   fun e he => solve e (List.all_eq_true.mp ok e he)⟩
end Tilt

namespace TiltSkip
def small := SweepSkip.small ++ Tilt.entries.map Tilt.edges
theorem left : ∀ P ∈ small, ∀ H : BaseCut.Matrix 13,
    RangeTree.Peak H 8 36 54 → PrefixTree.slice H 11 = P →
    TwoTrees.Row13 H ∨ BaseCut.Weights H 8 := by
  intro P hp H h eq
  rcases List.mem_append.mp hp with prev|fresh
  · exact SweepSkip.left P prev H h eq
  obtain ⟨e,he,em⟩ := List.mem_map.mp fresh
  apply Or.inr
  apply Tilt.verified.2.2 e he H h.1
  unfold Tilt.edges at em
  rw [em,← eq]
  exact SweepSkip.sub H
end TiltSkip
namespace TiltCut22
open Relay13Coverage
open BranchCut TwoBooleans
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut ProofLeaves TwoTrees
open scoped Classical
set_option maxHeartbeats 6000000
theorem eight (leftPick : DuoWalk.Selector 13) (s : Adaptive.Hints 13)
    (small : DuoWalk.Ready leftPick TiltSkip.small 0 8 36 54 11 s Finish64.hit) : Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := DuoWalk.cover leftPick 0 rfl 11 (by decide) s _ (fun g hg => Or.inl (Finish64.sound g hg)) TiltSkip.small TiltSkip.left small _ (band c top e)
  let f := p.trans e
  rcases hp with (⟨r,ok,eq⟩ | cert) | cert
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  all_goals exact BaseCut.transfer G T f I A arr (by decide) cert

theorem seven (rightPick : DuoWalk.Selector 14) (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (large : DuoWalk.Ready rightPick SweepSkip.large 0 7 36 56 11 t (packed14 right)) : Band28.Outside 7 Core14.Listed := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 14 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 14 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := DuoWalk.cover rightPick 0 rfl 11 (by decide) t _ (fun g hg => Or.inl (sound14 right g hg)) SweepSkip.large (fun P m H h e => Or.inr (SweepSkip.right P m H h e)) large _ (band c top e)
  let f := p.trans e
  rcases hp with (⟨r,ok,eq⟩ | cert) | cert
  · refine Core14.fromRow G T I A arr.1 ?_ r (Quick14.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  all_goals exact BaseCut.transfer G T f I A arr (by decide) cert

theorem remaining (s : Adaptive.Hints 13)
    (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (small : PoolWalk.Ready TiltSkip.small 0 8 36 54 11 s Finish64.hit) (large : PoolWalk.Ready SweepSkip.large 0 7 36 56 11 t (packed14 right)) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  obtain ⟨leftPick,ls⟩ := (PoolWalk.equivalent _ _ _ _ _ _ _ _).mp small
  obtain ⟨rightPick,rs⟩ := (PoolWalk.equivalent _ _ _ _ _ _ _ _).mp large
  apply Peak.remaining FinalSix30.six (Band28.seven (seven rightPick t right rs))
  apply Advance28.eight Advance28.exactTwo
  intro G T c bound out _ I A arr screen
  by_cases exactSize : vol G T = 56
  · refine Down28.exactEight G T c exactSize I A arr.1 ?_
    intro i hi
    have p := (arr.2.1 i hi).1
    exact ⟨p.1,p.2.1⟩
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  exact eight leftPick s ls G T c (by omega) out I A arr screen


end TiltCut22
namespace TiltCutRows
open PrefixTree PoolLeaves PoolTable
theorem remaining (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (left : Finset (Edges 13)) (right : Finset (Edges 14))
    (cover13 : Represents (frontier TiltSkip.small 0 8 36 54 11 s) left)
    (cover14 : Represents (frontier SweepSkip.large 0 7 36 56 11 t) right)
    (small : Solved 8 Finish64.hit left) (large : Local14 right) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  obtain ⟨rows,ok⟩ := (PoolTable.lookup right).mp large
  exact TiltCut22.remaining s t rows
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover13 small)
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover14 ok)
end TiltCutRows

namespace TiltReduction
open PrefixTree PoolLeaves PoolLinks SafePool ProofLeaves WalkLeaves TwoBooleans
set_option maxRecDepth 120000
set_option maxHeartbeats 50000000
theorem checked (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (l : Edges 13 → Option (Link 13)) (r : Edges 14 → Option (Link 14))
    (u : Edges 13 → Proposal 13) (v : Edges 14 → Proposal 14)
    (row : Edges 14 → Option Core14.Row)
    (small : every (pool (frontier TiltSkip.small 0 8 36 54 11 s) l)
      (fun F => accept Finish64.hit 8 F (u F)) = true)
    (large : every (pool (frontier SweepSkip.large 0 7 36 56 11 t) r)
      (fun F => accept (packed14 (fun _ => row F)) 7 F (v F)) = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  exact TiltCutRows.remaining s t _ _ (covers (frontier TiltSkip.small 0 8 36 54 11 s) l) (covers (frontier SweepSkip.large 0 7 36 56 11 t) r)
    (fun F h => ⟨u F,(every_iff _ _).mp small F h⟩)
    (fun F h => ⟨v F,row F,(every_iff _ _).mp large F h⟩)
end TiltReduction
