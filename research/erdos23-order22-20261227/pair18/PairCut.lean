import Tilt
/-! Separate crossing budgets and monotone price bounds on the whole vertex set. -/
namespace Pair13
open Finset PrefixSweep PrefixCutBudget
open scoped Classical
set_option maxHeartbeats 60000000
set_option maxRecDepth 120000
structure Entry where
  row : Row 13
  p : ℕ
  q : ℕ

def fee (e : Entry) (U : Part 13) :=
  e.p * price U e.row.left + e.q * price U e.row.right

theorem mono (U K : Part 13) (sub : K ⊆ U) (S : Part 13) : price K S ≤ price U S :=
  min_le_min (card_le_card (inter_subset_inter sub (Subset.refl S)))
    (Nat.add_le_add_left (card_le_card (sdiff_subset_sdiff sub (Subset.refl S))) 1)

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
    rw [search] at h
    have hu : fee e U ≤ e.row.v := of_decide_eq_true h
    exact le_trans (Nat.add_le_add (Nat.mul_le_mul_left e.p (mono U K sub e.row.left))
      (Nat.mul_le_mul_left e.q (mono U K sub e.row.right))) hu
  | node x l r il ir =>
    rw [search,Bool.and_eq_true] at h
    by_cases hx : x ∈ K
    · apply ir _ h.2
      intro y hy
      exact mem_filter.mpr ⟨sub hy,fun i => free (x,y) i hx hy,fun i => free (y,x) i hy hx⟩
    · apply il _ h.1
      intro y hy
      exact mem_erase.mpr ⟨fun eq => hx (eq ▸ hy),sub hy⟩

def across (e : Entry) (S : Part 13) :=
  e.row.edges.filter fun z => ¬ (z.1 ∈ S ↔ z.2 ∈ S)

def valid (e : Entry) : Bool :=
  decide (e.row.left ≠ e.row.right ∧
    e.p*(27-(across e e.row.left).card) + e.q*(27-(across e e.row.right).card) +
      8*e.row.v < 18*(e.p+e.q)) && search e e.row.tree univ

theorem solve (e : Entry) (ok : valid e = true)
    (H : BaseCut.Matrix 13) (h : RangeTree.Band H 8 36 54)
    (old : e.row.edges ⊆ PrefixTree.slice H 13) : BaseCut.Weights H 8 := by
  unfold valid at ok
  obtain ⟨d,tree⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨neq,margin⟩ := of_decide_eq_true d
  refine ⟨{e.row.left,e.row.right},fun S => if S = e.row.left then e.p else e.q,?_⟩
  intro J free
  have f : independent J e.row.edges := by
    intro z hz hi hj
    exact free _ hi _ hj (mem_filter.mp (old hz)).2.2.2
  have prices := sound e _ _ tree J (subset_univ J) f
  unfold fee at prices
  have sub (S : Part 13) : across e S ⊆ PrefixTree.slice H 13 := Subset.trans (filter_subset _ _) old
  have limit := SweepTransfer.cap H 8 27 h
  have a := Nat.mul_le_mul_left e.p (capCost (S:=e.row.left) (sub e.row.left) limit (fun _ he => (mem_filter.mp he).2))
  have b := Nat.mul_le_mul_left e.q (capCost (S:=e.row.right) (sub e.row.right) limit (fun _ he => (mem_filter.mp he).2))
  rw [sum_pair neq,sum_pair neq,SweepTransfer.cost_eq H 8 27 h,SweepTransfer.cost_eq H 8 27 h]
  simp only [if_neg (Ne.symm neq)]
  change e.p * (2 * _ + 8 * (2 * PrefixCutBudget.price J e.row.left)) +
    e.q * (2 * _ + 8 * (2 * PrefixCutBudget.price J e.row.right)) < e.p * 36 + e.q * 36
  linarith only [a,b,prices,margin]

def entries : List Entry := [
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 1),(10, 2)}, {0,7,8,9,10}, {1,2,3,4,5}, 9, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 3, 2⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 3)}, {0,7,8,9,10}, {1,2,3,4,5}, 12, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 4, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 3)}, {0,7,8}, {1,2,3,4,5,6}, 3, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 1, 1⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 1),(10, 2),(10, 3)}, {0,7,8,9}, {1,2,3,4,5,6}, 12, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 3, 4⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 1),(10, 2),(10, 3)}, {0,7,8,9,10}, {1,2,3,4,5}, 12, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) (.node 6 .tip .tip)) .tip)⟩, 4, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 3),(10, 4)}, {0,7,8,9}, {1,2,3,4,5,6}, 12, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 3, 4⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 5)}, {0,7,8,9,10}, {1,2,3,4,5}, 12, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 4, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 1),(10, 2),(10, 5)}, {0,7,8,9,10}, {1,2,3,4,5}, 12, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) (.node 6 .tip .tip)) .tip)⟩, 4, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(9, 1),(9, 2),(9, 3),(9, 4),(10, 1),(10, 2),(10, 3),(10, 5)}, {0,7,8,9,10}, {1,2,3,4,5}, 12, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) (.node 5 .tip .tip)) .tip) .tip)⟩, 4, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 6),(9, 1),(9, 2),(9, 3),(9, 5),(10, 1),(10, 2),(10, 3),(10, 5)}, {0,7,8,9,10}, {1,2,3,4,5}, 12, (.node 0 (.node 8 (.node 7 (.node 9 (.node 10 .tip .tip) .tip) .tip) (.node 5 .tip .tip)) .tip)⟩, 4, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 0),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(8, 7),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 1),(10, 2),(10, 3),(10, 4),(10, 5)}, {0,8,9}, {1,2,3,4,5,6,7}, 3, (.node 0 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip)⟩, 1, 1⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 6),(10, 1),(10, 2),(10, 3),(10, 6)}, {0,7,8,9}, {1,2,3,4,5,6}, 12, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 3, 4⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(10, 6),(10, 8)}, {0,7,8,9}, {1,2,3,4,5,6}, 12, (.node 0 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) .tip) (.node 8 .tip .tip))⟩, 4, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(10, 5),(10, 9)}, {0,7,8,9}, {1,2,3,4,5,6}, 12, (.node 0 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) .tip) (.node 9 .tip .tip))⟩, 4, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(9, 6),(10, 5),(10, 9)}, {0,7,8,9}, {1,2,3,4,5,6}, 12, (.node 0 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) .tip) (.node 9 .tip .tip))⟩, 4, 3⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(10, 5),(10, 6),(10, 9)}, {0,7,8,9}, {1,2,3,4,5,6}, 12, (.node 0 (.node 7 (.node 8 (.node 9 .tip .tip) .tip) .tip) (.node 9 .tip .tip))⟩, 4, 3⟩]

def edges (e : Entry) := e.row.edges
theorem ok : entries.all valid = true := by decide +kernel
theorem verified : entries.length = 16 ∧ (entries.map edges).Nodup ∧
    ∀ e ∈ entries, ∀ H : BaseCut.Matrix 13, RangeTree.Band H 8 36 54 →
      e.row.edges ⊆ PrefixTree.slice H 13 → BaseCut.Weights H 8 :=
  ⟨by decide +kernel, List.Nodup.of_map SweepTransfer.key (by decide +kernel),
   fun e he => solve e (List.all_eq_true.mp ok e he)⟩
end Pair13
namespace Pair14
open Finset PrefixSweep PrefixCutBudget
open scoped Classical
set_option maxHeartbeats 60000000
set_option maxRecDepth 120000
structure Entry where
  row : Row 14
  p : ℕ
  q : ℕ

def fee (e : Entry) (U : Part 14) :=
  e.p * price U e.row.left + e.q * price U e.row.right

theorem mono (U K : Part 14) (sub : K ⊆ U) (S : Part 14) : price K S ≤ price U S :=
  min_le_min (card_le_card (inter_subset_inter sub (Subset.refl S)))
    (Nat.add_le_add_left (card_le_card (sdiff_subset_sdiff sub (Subset.refl S))) 1)

def search (e : Entry) : Tree 14 → Part 14 → Bool
  | .tip, U => decide (fee e U ≤ e.row.v)
  | .node x l r, U =>
    search e l (U.erase x) &&
    search e r (U.filter fun y => (x,y) ∉ e.row.edges ∧ (y,x) ∉ e.row.edges)

theorem sound (e : Entry) (t : Tree 14) (U : Part 14)
    (h : search e t U = true) (K : Part 14) (sub : K ⊆ U)
    (free : independent K e.row.edges) : fee e K ≤ e.row.v := by
  induction t generalizing U with
  | tip =>
    rw [search] at h
    have hu : fee e U ≤ e.row.v := of_decide_eq_true h
    exact le_trans (Nat.add_le_add (Nat.mul_le_mul_left e.p (mono U K sub e.row.left))
      (Nat.mul_le_mul_left e.q (mono U K sub e.row.right))) hu
  | node x l r il ir =>
    rw [search,Bool.and_eq_true] at h
    by_cases hx : x ∈ K
    · apply ir _ h.2
      intro y hy
      exact mem_filter.mpr ⟨sub hy,fun i => free (x,y) i hx hy,fun i => free (y,x) i hy hx⟩
    · apply il _ h.1
      intro y hy
      exact mem_erase.mpr ⟨fun eq => hx (eq ▸ hy),sub hy⟩

def across (e : Entry) (S : Part 14) :=
  e.row.edges.filter fun z => ¬ (z.1 ∈ S ↔ z.2 ∈ S)

def valid (e : Entry) : Bool :=
  decide (e.row.left ≠ e.row.right ∧
    e.p*(28-(across e e.row.left).card) + e.q*(28-(across e e.row.right).card) +
      7*e.row.v < 18*(e.p+e.q)) && search e e.row.tree univ

theorem solve (e : Entry) (ok : valid e = true)
    (H : BaseCut.Matrix 14) (h : RangeTree.Band H 7 36 56)
    (old : e.row.edges ⊆ PrefixTree.slice H 14) : BaseCut.Weights H 7 := by
  unfold valid at ok
  obtain ⟨d,tree⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨neq,margin⟩ := of_decide_eq_true d
  refine ⟨{e.row.left,e.row.right},fun S => if S = e.row.left then e.p else e.q,?_⟩
  intro J free
  have f : independent J e.row.edges := by
    intro z hz hi hj
    exact free _ hi _ hj (mem_filter.mp (old hz)).2.2.2
  have prices := sound e _ _ tree J (subset_univ J) f
  unfold fee at prices
  have sub (S : Part 14) : across e S ⊆ PrefixTree.slice H 14 := Subset.trans (filter_subset _ _) old
  have limit := SweepTransfer.cap H 7 28 h
  have a := Nat.mul_le_mul_left e.p (capCost (S:=e.row.left) (sub e.row.left) limit (fun _ he => (mem_filter.mp he).2))
  have b := Nat.mul_le_mul_left e.q (capCost (S:=e.row.right) (sub e.row.right) limit (fun _ he => (mem_filter.mp he).2))
  rw [sum_pair neq,sum_pair neq,SweepTransfer.cost_eq H 7 28 h,SweepTransfer.cost_eq H 7 28 h]
  simp only [if_neg (Ne.symm neq)]
  change e.p * (2 * _ + 7 * (2 * PrefixCutBudget.price J e.row.left)) +
    e.q * (2 * _ + 7 * (2 * PrefixCutBudget.price J e.row.right)) < e.p * 36 + e.q * 36
  linarith only [a,b,prices,margin]

def entries : List Entry := [
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 0),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(7, 6),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(8, 6),(9, 1),(9, 2),(9, 3),(9, 4),(9, 5),(9, 6),(10, 1),(10, 2)}, {0,7,8,9}, {1,2,3,4,5,6}, 4, (.node 0 (.node 7 (.node 8 (.node 9 (.node 10 .tip .tip) .tip) .tip) .tip) .tip)⟩, 1, 1⟩,
⟨⟨{(1, 0),(2, 0),(3, 0),(4, 0),(5, 0),(6, 1),(6, 2),(6, 3),(6, 4),(6, 5),(7, 1),(7, 2),(7, 3),(7, 4),(7, 5),(8, 1),(8, 2),(8, 3),(8, 4),(8, 5),(9, 1),(9, 2),(9, 3),(9, 4),(10, 5),(10, 9)}, {0,6,7,8,9}, {1,2,3,4,5}, 4, (.node 0 (.node 6 (.node 7 (.node 8 (.node 9 (.node 5 .tip .tip) .tip) .tip) .tip) .tip) (.node 9 .tip .tip))⟩, 1, 1⟩]

def edges (e : Entry) := e.row.edges
theorem ok : entries.all valid = true := by decide +kernel
theorem verified : entries.length = 2 ∧ (entries.map edges).Nodup ∧
    ∀ e ∈ entries, ∀ H : BaseCut.Matrix 14, RangeTree.Band H 7 36 56 →
      e.row.edges ⊆ PrefixTree.slice H 14 → BaseCut.Weights H 7 :=
  ⟨by decide +kernel, List.Nodup.of_map SweepTransfer.key (by decide +kernel),
   fun e he => solve e (List.all_eq_true.mp ok e he)⟩
end Pair14
namespace PairSkip
def small := TiltSkip.small ++ Pair13.entries.map Pair13.edges
theorem left : ∀ P ∈ small, ∀ H : BaseCut.Matrix 13,
    RangeTree.Peak H 8 36 54 → PrefixTree.slice H 11 = P →
    TwoTrees.Row13 H ∨ BaseCut.Weights H 8 := by
  intro P hp H h eq
  rcases List.mem_append.mp hp with prev|fresh
  · exact TiltSkip.left P prev H h eq
  obtain ⟨e,he,em⟩ := List.mem_map.mp fresh
  apply Or.inr
  apply Pair13.verified.2.2 e he H h.1
  unfold Pair13.edges at em
  rw [em,← eq]
  exact SweepSkip.sub H
def large := SweepSkip.large ++ Pair14.entries.map Pair14.edges
theorem right : ∀ P ∈ large, ∀ H : BaseCut.Matrix 14,
    RangeTree.Peak H 7 36 56 → PrefixTree.slice H 11 = P →
    BaseCut.Weights H 7 := by
  intro P hp H h eq
  rcases List.mem_append.mp hp with prev|fresh
  · exact SweepSkip.right P prev H h eq
  obtain ⟨e,he,em⟩ := List.mem_map.mp fresh
  apply Pair14.verified.2.2 e he H h.1
  unfold Pair14.edges at em
  rw [em,← eq]
  exact SweepSkip.sub H
end PairSkip
namespace PairCut22
open Relay13Coverage
open BranchCut TwoBooleans
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut ProofLeaves TwoTrees
open scoped Classical
set_option maxHeartbeats 6000000
theorem eight (leftPick : DuoWalk.Selector 13) (s : Adaptive.Hints 13)
    (small : DuoWalk.Ready leftPick PairSkip.small 0 8 36 54 11 s Finish64.hit) : Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := DuoWalk.cover leftPick 0 rfl 11 (by decide) s _ (fun g hg => Or.inl (Finish64.sound g hg)) PairSkip.small PairSkip.left small _ (band c top e)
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
    (small : PoolWalk.Ready PairSkip.small 0 8 36 54 11 s Finish64.hit) (large : PoolWalk.Ready PairSkip.large 0 7 36 56 11 t (packed14 right)) :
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


end PairCut22
namespace PairCutRows
open PrefixTree PoolLeaves PoolTable
theorem remaining (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (left : Finset (Edges 13)) (right : Finset (Edges 14))
    (cover13 : Represents (frontier PairSkip.small 0 8 36 54 11 s) left)
    (cover14 : Represents (frontier PairSkip.large 0 7 36 56 11 t) right)
    (small : Solved 8 Finish64.hit left) (large : Local14 right) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  obtain ⟨rows,ok⟩ := (PoolTable.lookup right).mp large
  exact PairCut22.remaining s t rows
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover13 small)
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover14 ok)
end PairCutRows

namespace PairReduction
open PrefixTree PoolLeaves PoolLinks SafePool ProofLeaves WalkLeaves TwoBooleans
set_option maxRecDepth 120000
set_option maxHeartbeats 50000000
theorem checked (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (l : Edges 13 → Option (Link 13)) (r : Edges 14 → Option (Link 14))
    (u : Edges 13 → Proposal 13) (v : Edges 14 → Proposal 14)
    (row : Edges 14 → Option Core14.Row)
    (small : every (pool (frontier PairSkip.small 0 8 36 54 11 s) l)
      (fun F => accept Finish64.hit 8 F (u F)) = true)
    (large : every (pool (frontier PairSkip.large 0 7 36 56 11 t) r)
      (fun F => accept (packed14 (fun _ => row F)) 7 F (v F)) = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  exact PairCutRows.remaining s t _ _ (covers (frontier PairSkip.small 0 8 36 54 11 s) l) (covers (frontier PairSkip.large 0 7 36 56 11 t) r)
    (fun F h => ⟨u F,(every_iff _ _).mp small F h⟩)
    (fun F h => ⟨v F,row F,(every_iff _ _).mp large F h⟩)
end PairReduction
