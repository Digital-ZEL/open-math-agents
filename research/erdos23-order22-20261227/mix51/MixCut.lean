import PairCut
/-! Finite weighted families of prefix cuts. The price bound uses every vertex. -/
namespace Mix
open Finset PrefixSweep PrefixCutBudget
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
variable {n : ℕ}
structure Entry (n : ℕ) where
  edges : Pairs n
  sides : Finset (Part n)
  w : Part n → ℕ
  v : ℕ
  tree : Tree n

def fee (e : Entry n) (U : Part n) := ∑ S ∈ e.sides, e.w S * price U S
def search (e : Entry n) : Tree n → Part n → Bool
  | .tip, U => decide (fee e U ≤ e.v)
  | .node x l r, U =>
    search e l (U.erase x) &&
    search e r (U.filter fun y => (x,y) ∉ e.edges ∧ (y,x) ∉ e.edges)

theorem sound (e : Entry n) (t : Tree n) (U : Part n)
    (h : search e t U = true) (K : Part n) (sub : K ⊆ U)
    (free : independent K e.edges) : fee e K ≤ e.v := by
  induction t generalizing U with
  | tip =>
    rw [search] at h
    have hu : fee e U ≤ e.v := of_decide_eq_true h
    apply le_trans _ hu
    apply sum_le_sum
    intro S _
    exact Nat.mul_le_mul_left _ (min_le_min (card_le_card (inter_subset_inter sub (Subset.refl S)))
      (Nat.add_le_add_left (card_le_card (sdiff_subset_sdiff sub (Subset.refl S))) 1))
  | node x l r il ir =>
    rw [search,Bool.and_eq_true] at h
    by_cases hx : x ∈ K
    · apply ir _ h.2
      intro y hy
      exact mem_filter.mpr ⟨sub hy,fun i => free (x,y) i hx hy,fun i => free (y,x) i hy hx⟩
    · apply il _ h.1
      intro y hy
      exact mem_erase.mpr ⟨fun eq => hx (eq ▸ hy),sub hy⟩

def across (e : Entry n) (S : Part n) :=
  e.edges.filter fun z => ¬ (z.1 ∈ S ↔ z.2 ∈ S)

def valid (a b : ℕ) (e : Entry n) : Bool :=
  decide ((∑ S ∈ e.sides, e.w S * (b-(across e S).card)) + a*e.v <
    ∑ S ∈ e.sides, e.w S * 18) && search e e.tree univ

theorem solve (a b : ℕ) (e : Entry n) (ok : valid a b e = true)
    (H : BaseCut.Matrix n) (h : RangeTree.Band H a 36 (2*b))
    (old : e.edges ⊆ PrefixTree.slice H n) : BaseCut.Weights H a := by
  classical
  unfold valid at ok
  obtain ⟨d,tree⟩ := Bool.and_eq_true_iff.mp ok
  have margin := of_decide_eq_true d
  refine ⟨e.sides,e.w,?_⟩
  intro J free
  have f : independent J e.edges := by
    intro z hz hi hj
    exact free _ hi _ hj (mem_filter.mp (old hz)).2.2.2
  have prices := sound e _ _ tree J (subset_univ J) f
  have sub (S : Part n) : across e S ⊆ PrefixTree.slice H n := Subset.trans (filter_subset _ _) old
  have limit := SweepTransfer.cap H a b h
  have bound := lt_of_le_of_lt (Nat.add_le_add_left (Nat.mul_le_mul_left a prices)
    (∑ S ∈ e.sides, e.w S * (b-(across e S).card))) margin
  unfold fee at bound
  rw [mul_sum, ← sum_add_distrib] at bound
  have twice := Nat.mul_lt_mul_of_pos_left bound (by decide : 0 < 2)
  rw [mul_sum,mul_sum] at twice
  apply lt_of_le_of_lt _ (lt_of_lt_of_le twice _)
  · apply sum_le_sum
    intro S _
    rw [SweepTransfer.cost_eq H a b h]
    have c := capCost (S:=S) (sub S) limit (fun _ he => (mem_filter.mp he).2)
    change e.w S * (2 * _ + a * (2 * PrefixCutBudget.price J S)) ≤ _
    nlinarith only [Nat.mul_le_mul_left (e.w S) c]
  · apply sum_le_sum
    intro S _
    exact le_of_eq (by ring)

def entries : List (Entry 13) := [
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 2),(10, 3)}, {{0,7,8,9,10},{1,2,3,6},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,6} then 1 else if S = {1,2,3,4,5,6} then 2 else 0), 10, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(10, 1),(10, 2),(10, 4)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,2,3,4}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {1,2,3,4} then 1 else 0), 10, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) .tip) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(7, 1),(7, 2),(7, 3),(7, 5),(8, 1),(8, 2),(8, 4),(8, 5),(9, 1),(9, 3),(9, 4),(10, 2),(10, 3),(10, 4)}, {{0,6,7,8,9,10},{1,2,3,4,5},{0,7,8}}, (fun S => if S = {0,6,7,8,9,10} then 2 else if S = {1,2,3,4,5} then 3 else if S = {0,7,8} then 1 else 0), 9, (.node 1 (.node 2 (.node 3 (.node 4 (.node 5 .tip .tip) .tip) (.node 4 .tip .tip)) (.node 9 .tip .tip)) (.node 10 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 3),(10, 4)}, {{0,7,8,9,10},{1,2,3,4,5,6},{0,7,8}}, (fun S => if S = {0,7,8,9,10} then 1 else if S = {1,2,3,4,5,6} then 2 else if S = {0,7,8} then 1 else 0), 6, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(8, 7),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 1),(10, 2),(10, 3),(10, 4)}, {{0,8,9,10},{1,2,3,4,5},{1,2,3,4,5,6,7},{0,8}}, (fun S => if S = {0,8,9,10} then 4 else if S = {1,2,3,4,5} then 1 else if S = {1,2,3,4,5,6,7} then 3 else if S = {0,8} then 1 else 0), 14, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 7),(10, 1),(10, 2),(10, 3),(10, 4)}, {{0,8,9,10},{1,2,3,4,5,6,7},{1,2,3,4}}, (fun S => if S = {0,8,9,10} then 4 else if S = {1,2,3,4,5,6,7} then 3 else if S = {1,2,3,4} then 1 else 0), 13, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 7 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 5),(9, 6),(10, 1),(10, 2),(10, 5)}, {{0,7,8,9,10},{1,2,5,6},{1,2,3,4,5,6},{0,7,8}}, (fun S => if S = {0,7,8,9,10} then 9 else if S = {1,2,5,6} then 3 else if S = {1,2,3,4,5,6} then 6 else if S = {0,7,8} then 1 else 0), 30, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 5),(9, 6),(10, 1),(10, 3),(10, 5)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,3,5}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {1,3,5} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 3 .tip .tip)) (.node 5 (.node 6 .tip .tip) .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 5),(9, 6),(10, 1),(10, 3),(10, 5)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,3,5}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {1,3,5} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 3 .tip .tip)) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(8, 1),(8, 2),(8, 5),(9, 1),(9, 3),(9, 5),(10, 2),(10, 3),(10, 5)}, {{0,6,7,8,9,10},{1,2,3,4,5},{0,6,7}}, (fun S => if S = {0,6,7,8,9,10} then 2 else if S = {1,2,3,4,5} then 3 else if S = {0,6,7} then 1 else 0), 9, (.node 1 (.node 2 (.node 3 (.node 5 (.node 4 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 9 .tip .tip)) (.node 10 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 5),(9, 6),(10, 3),(10, 4),(10, 5)}, {{0,7,8,9,10},{1,2,3,4,5,6},{3,4,5}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {3,4,5} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 3 .tip .tip)) (.node 5 (.node 6 .tip .tip) .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 5),(9, 6),(10, 3),(10, 4),(10, 5)}, {{0,7,8,9,10},{1,2,3,4,5,6},{3,4,5}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {3,4,5} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 3 .tip .tip)) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(10, 1),(10, 2),(10, 6)}, {{0,7,8,9,10},{0,7,8},{1,2,3,4,5,6},{1,2,3,6}}, (fun S => if S = {0,7,8,9,10} then 9 else if S = {0,7,8} then 1 else if S = {1,2,3,4,5,6} then 6 else if S = {1,2,3,6} then 3 else 0), 30, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 6 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(9, 5),(10, 1),(10, 2),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,2,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {1,2,6} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 6 .tip .tip)) (.node 5 (.node 6 .tip .tip) (.node 6 .tip .tip))) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 5),(10, 1),(10, 2),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,2,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {1,2,6} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 6 .tip .tip)) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 2),(10, 6)}, {{0,7,8,9,10},{1,2,3,6},{1,2,3,4,5,6},{0,7,8}}, (fun S => if S = {0,7,8,9,10} then 9 else if S = {1,2,3,6} then 3 else if S = {1,2,3,4,5,6} then 6 else if S = {0,7,8} then 1 else 0), 30, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 2),(10, 6)}, {{0,7,8,9,10},{1,2,3,6},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,6} then 1 else if S = {1,2,3,4,5,6} then 2 else 0), 10, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 6),(10, 1),(10, 3),(10, 6)}, {{0,7,8,9,10},{0,7,8},{1,2,3,4,5,6},{1,2,3,6}}, (fun S => if S = {0,7,8,9,10} then 9 else if S = {0,7,8} then 1 else if S = {1,2,3,4,5,6} then 6 else if S = {1,2,3,6} then 3 else 0), 30, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 3 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(8, 7),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 1),(10, 2),(10, 3),(10, 6)}, {{0,8,9,10},{1,2,3,4,5,6,7},{1,2,3,6}}, (fun S => if S = {0,8,9,10} then 6 else if S = {1,2,3,4,5,6,7} then 4 else if S = {1,2,3,6} then 1 else 0), 18, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 6 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 2),(10, 3),(10, 6)}, {{0,7,8,9,10},{1,2,3,6},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,6} then 1 else if S = {1,2,3,4,5,6} then 2 else 0), 10, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 6 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 7),(10, 1),(10, 2),(10, 3),(10, 6)}, {{0,8,9,10},{1,2,3,4,5,6,7},{1,2,3,6}}, (fun S => if S = {0,8,9,10} then 6 else if S = {1,2,3,4,5,6,7} then 4 else if S = {1,2,3,6} then 1 else 0), 18, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 7 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(10, 1),(10, 4),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,6},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 6 else if S = {1,2,3,4,6} then 3 else if S = {1,2,3,4,5,6} then 2 else 0), 18, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 10 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(9, 5),(10, 1),(10, 4),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,4,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {1,4,6} then 1 else 0), 9, (.node 0 (.node 7 (.node 9 (.node 8 (.node 10 .tip .tip) (.node 6 .tip .tip)) (.node 4 (.node 6 .tip .tip) .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 5),(10, 1),(10, 4),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,4,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {1,4,6} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 4),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,4,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {1,4,6} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) (.node 6 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 2),(10, 4),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{0,7}}, (fun S => if S = {0,7,8,9,10} then 4 else if S = {1,2,3,4,5,6} then 6 else if S = {0,7} then 3 else 0), 18, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 4 .tip .tip)) (.node 6 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 6),(10, 3),(10, 4),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,2,3,4,6}}, (fun S => if S = {0,7,8,9,10} then 6 else if S = {1,2,3,4,5,6} then 2 else if S = {1,2,3,4,6} then 3 else 0), 18, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 10 .tip .tip)) (.node 6 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 6),(9, 1),(9, 2),(9, 4),(9, 6),(10, 1),(10, 3),(10, 4),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{0,7}}, (fun S => if S = {0,7,8,9,10} then 4 else if S = {1,2,3,4,5,6} then 6 else if S = {0,7} then 3 else 0), 18, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 3 .tip .tip)) (.node 4 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 5),(10, 1),(10, 5),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{1,5,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {1,5,6} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 6 .tip .tip)) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 5),(9, 6),(10, 1),(10, 5),(10, 6)}, {{0,7,8,9,10},{1,2,5,6},{1,2,3,4,5,6},{0,7,8}}, (fun S => if S = {0,7,8,9,10} then 9 else if S = {1,2,5,6} then 3 else if S = {1,2,3,4,5,6} then 6 else if S = {0,7,8} then 1 else 0), 30, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(10, 1),(10, 2),(10, 5),(10, 6)}, {{0,7,8,9,10},{1,2,3,4},{0,7,10},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 9 else if S = {1,2,3,4} then 3 else if S = {0,7,10} then 1 else if S = {1,2,3,4,5,6} then 6 else 0), 30, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 10 .tip .tip)) (.node 10 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(10, 1),(10, 2),(10, 5),(10, 6)}, {{0,7,8,9,10},{1,2,3},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3} then 1 else if S = {1,2,3,4,5,6} then 2 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 10 .tip .tip)) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 5),(10, 6)}, {{0,7,8,9,10},{1,2,3,4},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4} then 1 else if S = {1,2,3,4,5,6} then 2 else 0), 10, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 10 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 5),(9, 6),(10, 1),(10, 2),(10, 5),(10, 6)}, {{0,7,8,9,10},{1,2,5,6},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,5,6} then 1 else if S = {1,2,3,4,5,6} then 2 else 0), 10, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 5),(9, 6),(10, 3),(10, 5),(10, 6)}, {{0,7,8,9,10},{1,2,3,4,5,6},{3,5,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3,4,5,6} then 2 else if S = {3,5,6} then 1 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 3 .tip .tip)) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(10, 1),(10, 4),(10, 5),(10, 6)}, {{0,7,8,9,10},{1,2,3,4},{0,7,10},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 9 else if S = {1,2,3,4} then 3 else if S = {0,7,10} then 1 else if S = {1,2,3,4,5,6} then 6 else 0), 30, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 10 .tip .tip)) (.node 10 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(10, 1),(10, 4),(10, 5),(10, 6)}, {{0,7,8,9,10},{1,2,3},{1,2,3,4,5,6}}, (fun S => if S = {0,7,8,9,10} then 3 else if S = {1,2,3} then 1 else if S = {1,2,3,4,5,6} then 2 else 0), 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 10 .tip .tip)) (.node 5 .tip .tip)) (.node 6 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 6),(10, 1),(10, 2),(10, 3),(10, 7)}, {{0,8,9,10},{1,2,3,4,5,6,7},{1,2,3,7}}, (fun S => if S = {0,8,9,10} then 6 else if S = {1,2,3,4,5,6,7} then 4 else if S = {1,2,3,7} then 1 else 0), 18, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 7 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(8, 7),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 1),(10, 2),(10, 6),(10, 7)}, {{0,8,9,10},{1,2,3,4,5,6,7},{1,2,6,7}}, (fun S => if S = {0,8,9,10} then 6 else if S = {1,2,3,4,5,6,7} then 4 else if S = {1,2,6,7} then 1 else 0), 18, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) (.node 6 .tip .tip)) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 7),(10, 1),(10, 2),(10, 6),(10, 7)}, {{0,8,9,10},{1,2,3,4,5,6,7},{1,2,6,7}}, (fun S => if S = {0,8,9,10} then 6 else if S = {1,2,3,4,5,6,7} then 4 else if S = {1,2,6,7} then 1 else 0), 18, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 7 .tip .tip)) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(7, 1),(7, 2),(7, 3),(7, 5),(8, 1),(8, 2),(8, 4),(8, 5),(9, 3),(9, 4),(9, 5),(10, 6),(10, 7),(10, 8)}, {{0,6,7,8,9},{3,4,5},{1,2,3,4,5,10}}, (fun S => if S = {0,6,7,8,9} then 3 else if S = {3,4,5} then 1 else if S = {1,2,3,4,5,10} then 2 else 0), 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) (.node 4 .tip .tip)) (.node 5 .tip .tip)) (.node 10 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(10, 3),(10, 4),(10, 9)}, {{0,6,7,8,9,10},{1,2,3,4,5},{1,2,3,4}}, (fun S => if S = {0,6,7,8,9,10} then 6 else if S = {1,2,3,4,5} then 2 else if S = {1,2,3,4} then 3 else 0), 18, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 9 .tip .tip)) .tip) .tip) .tip)⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 5),(10, 3),(10, 4),(10, 9)}, {{0,6,7,8,9,10},{1,2,3,4,5},{1,2,3,4},{0,6,7,8,9},{3,4,9}}, (fun S => if S = {0,6,7,8,9,10} then 4 else if S = {1,2,3,4,5} then 6 else if S = {1,2,3,4} then 1 else if S = {0,6,7,8,9} then 3 else if S = {3,4,9} then 1 else 0), 24, (.node 3 (.node 4 (.node 1 (.node 2 (.node 5 (.node 9 .tip .tip) .tip) .tip) .tip) (.node 9 .tip .tip)) (.node 9 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 5),(10, 9)}, {{0,6,7,8,9},{1,2,3,4,5},{5,9}}, (fun S => if S = {0,6,7,8,9} then 1 else if S = {1,2,3,4,5} then 1 else if S = {5,9} then 1 else 0), 4, (.node 5 (.node 1 (.node 2 (.node 3 (.node 4 (.node 9 .tip .tip) .tip) .tip) .tip) .tip) (.node 9 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(9, 1),(9, 2),(9, 4),(10, 3),(10, 5),(10, 9)}, {{0,6,7,8,9,10},{1,2,3,4,5},{3,5,9},{0,6,7,8,9}}, (fun S => if S = {0,6,7,8,9,10} then 4 else if S = {1,2,3,4,5} then 4 else if S = {3,5,9} then 1 else if S = {0,6,7,8,9} then 1 else 0), 16, (.node 3 (.node 5 (.node 1 (.node 2 (.node 4 (.node 9 .tip .tip) .tip) .tip) .tip) (.node 9 (.node 8 .tip .tip) .tip)) (.node 9 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(8, 1),(8, 2),(8, 3),(8, 5),(9, 1),(9, 2),(9, 4),(10, 3),(10, 5),(10, 9)}, {{0,6,7,8,9,10},{1,2,3,4,5},{3,5,9},{0,6,7,8,9}}, (fun S => if S = {0,6,7,8,9,10} then 4 else if S = {1,2,3,4,5} then 4 else if S = {3,5,9} then 1 else if S = {0,6,7,8,9} then 1 else 0), 16, (.node 3 (.node 5 (.node 1 (.node 2 (.node 4 (.node 9 .tip .tip) .tip) .tip) .tip) (.node 7 (.node 9 .tip .tip) .tip)) (.node 9 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(9, 1),(9, 2),(10, 3),(10, 4),(10, 5),(10, 9)}, {{0,6,7,8,9,10},{0,6,7,10},{1,2,3,4,5},{1,2,10},{0,6,7,8,10}}, (fun S => if S = {0,6,7,8,9,10} then 5 else if S = {0,6,7,10} then 1 else if S = {1,2,3,4,5} then 7 else if S = {1,2,10} then 1 else if S = {0,6,7,8,10} then 2 else 0), 26, (.node 1 (.node 2 (.node 3 (.node 4 (.node 5 (.node 9 .tip .tip) .tip) .tip) .tip) (.node 10 .tip .tip)) (.node 10 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(8, 1),(8, 2),(8, 3),(8, 5),(9, 1),(9, 2),(10, 3),(10, 4),(10, 5),(10, 9)}, {{0,6,7,8,9,10},{1,2,3,4,5},{1,2,10},{0,6,7,8,10}}, (fun S => if S = {0,6,7,8,9,10} then 4 else if S = {1,2,3,4,5} then 4 else if S = {1,2,10} then 1 else if S = {0,6,7,8,10} then 1 else 0), 16, (.node 1 (.node 2 (.node 3 (.node 4 (.node 5 (.node 9 .tip .tip) .tip) (.node 5 .tip .tip)) .tip) (.node 10 .tip .tip)) (.node 10 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(9, 1),(9, 2),(9, 3),(10, 4),(10, 5),(10, 8),(10, 9)}, {{0,6,7,8,9},{1,2,3,10},{1,2,3,4,5}}, (fun S => if S = {0,6,7,8,9} then 5 else if S = {1,2,3,10} then 2 else if S = {1,2,3,4,5} then 4 else 0), 18, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) (.node 8 .tip .tip)) (.node 10 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(8, 1),(8, 2),(8, 3),(8, 5),(9, 1),(9, 2),(10, 7),(10, 8),(10, 9)}, {{1,2,3,4,5,10},{1,2,10},{0,6,7,8,9}}, (fun S => if S = {1,2,3,4,5,10} then 2 else if S = {1,2,10} then 1 else if S = {0,6,7,8,9} then 3 else 0), 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 10 .tip .tip)) (.node 10 .tip .tip))⟩,
⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(8, 1),(8, 2),(8, 3),(8, 5),(9, 1),(9, 4),(10, 7),(10, 8),(10, 9)}, {{0,6,7,8,9},{1,2,3,4,5,10},{1,4,10}}, (fun S => if S = {0,6,7,8,9} then 3 else if S = {1,2,3,4,5,10} then 2 else if S = {1,4,10} then 1 else 0), 9, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) (.node 5 .tip .tip)) (.node 10 .tip .tip)) (.node 10 .tip .tip))⟩]

theorem ok : entries.all (valid 8 27) = true := by decide +kernel
theorem verified : entries.length = 51 ∧ (entries.map Entry.edges).Nodup ∧
    ∀ e ∈ entries, ∀ H : BaseCut.Matrix 13, RangeTree.Band H 8 36 54 →
      e.edges ⊆ PrefixTree.slice H 13 → BaseCut.Weights H 8 :=
  ⟨by decide +kernel, List.Nodup.of_map SweepTransfer.key (by decide +kernel),
   fun e he => solve 8 27 e (List.all_eq_true.mp ok e he)⟩
end Mix
namespace MixSkip
def small := PairSkip.small ++ Mix.entries.map Mix.Entry.edges
theorem left : ∀ P ∈ small, ∀ H : BaseCut.Matrix 13,
    RangeTree.Peak H 8 36 54 → PrefixTree.slice H 11 = P →
    TwoTrees.Row13 H ∨ BaseCut.Weights H 8 := by
  intro P hp H h eq
  rcases List.mem_append.mp hp with prev|fresh
  · exact PairSkip.left P prev H h eq
  obtain ⟨e,he,em⟩ := List.mem_map.mp fresh
  apply Or.inr
  apply Mix.verified.2.2 e he H h.1
  rw [em,← eq]
  exact SweepSkip.sub H
end MixSkip
namespace MixCut22
open Relay13Coverage
open BranchCut TwoBooleans
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut ProofLeaves TwoTrees
open scoped Classical
set_option maxHeartbeats 6000000
theorem eight (leftPick : DuoWalk.Selector 13) (s : Adaptive.Hints 13)
    (small : DuoWalk.Ready leftPick MixSkip.small 0 8 36 54 11 s Finish64.hit) : Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := DuoWalk.cover leftPick 0 rfl 11 (by decide) s _ (fun g hg => Or.inl (Finish64.sound g hg)) MixSkip.small MixSkip.left small _ (band c top e)
  let f := p.trans e
  rcases hp with (⟨r,ok,eq⟩ | cert) | cert
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  all_goals exact BaseCut.transfer G T f I A arr (by decide) cert

theorem seven (rightPick : DuoWalk.Selector 14) (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (large : DuoWalk.Ready rightPick PairSkip.large 0 7 36 56 11 t (packed14 right)) : Band28.Outside 7 Core14.Listed := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 14 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 14 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := DuoWalk.cover rightPick 0 rfl 11 (by decide) t _ (fun g hg => Or.inl (sound14 right g hg)) PairSkip.large (fun P m H h e => Or.inr (PairSkip.right P m H h e)) large _ (band c top e)
  let f := p.trans e
  rcases hp with (⟨r,ok,eq⟩ | cert) | cert
  · refine Core14.fromRow G T I A arr.1 ?_ r (Quick14.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  all_goals exact BaseCut.transfer G T f I A arr (by decide) cert

theorem remaining (s : Adaptive.Hints 13)
    (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (small : PoolWalk.Ready MixSkip.small 0 8 36 54 11 s Finish64.hit) (large : PoolWalk.Ready PairSkip.large 0 7 36 56 11 t (packed14 right)) :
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


end MixCut22
namespace MixCutRows
open PrefixTree PoolLeaves PoolTable
theorem remaining (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (left : Finset (Edges 13)) (right : Finset (Edges 14))
    (cover13 : Represents (frontier MixSkip.small 0 8 36 54 11 s) left)
    (cover14 : Represents (frontier PairSkip.large 0 7 36 56 11 t) right)
    (small : Solved 8 Finish64.hit left) (large : Local14 right) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  obtain ⟨rows,ok⟩ := (PoolTable.lookup right).mp large
  exact MixCut22.remaining s t rows
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover13 small)
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover14 ok)
end MixCutRows

namespace MixReduction
open PrefixTree PoolLeaves PoolLinks SafePool ProofLeaves WalkLeaves TwoBooleans
set_option maxRecDepth 120000
set_option maxHeartbeats 50000000
theorem checked (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (l : Edges 13 → Option (Link 13)) (r : Edges 14 → Option (Link 14))
    (u : Edges 13 → Proposal 13) (v : Edges 14 → Proposal 14)
    (row : Edges 14 → Option Core14.Row)
    (small : every (pool (frontier MixSkip.small 0 8 36 54 11 s) l)
      (fun F => accept Finish64.hit 8 F (u F)) = true)
    (large : every (pool (frontier PairSkip.large 0 7 36 56 11 t) r)
      (fun F => accept (packed14 (fun _ => row F)) 7 F (v F)) = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  exact MixCutRows.remaining s t _ _ (covers (frontier MixSkip.small 0 8 36 54 11 s) l) (covers (frontier PairSkip.large 0 7 36 56 11 t) r)
    (fun F h => ⟨u F,(every_iff _ _).mp small F h⟩)
    (fun F h => ⟨v F,row F,(every_iff _ _).mp large F h⟩)
end MixReduction
