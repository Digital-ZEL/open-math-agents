import Trim
/-! A zero row separates the earlier vertices from all later vertices.
Bound the remaining volume by Mantel's inequality on the separated tail. -/
namespace TailBound
open BaseCut Orderly PrefixTree Finset
open scoped Classical
variable {n a lo hi : ℕ} {H : Matrix n}

theorem separate (top : Top H) (r : Fin n) (empty : Blank.EmptyRow H r)
    {x y : Fin n} (rx : r ≤ x) (yr : y < r) : ¬ H x y := by
  intro e
  let p := Equiv.swap r x
  have fix (j : Fin n) (hj : j < r) : p j = j :=
    Equiv.swap_apply_of_ne_of_ne hj.ne (lt_of_lt_of_le hj rx).ne
  apply Blank.move top r empty p (Blank.rows p r fix) y yr
  unfold act
  rw [fix y yr]
  simpa [p] using e

theorem mantel (h : RangeTree.Band H a lo hi) (S : Finset (Fin n))
    (closed : ∀ x ∈ S, ∀ y, H x y → y ∈ S) :
    2 * (∑ x ∈ S, deg H x) ≤ S.card ^ 2 := by
  by_cases zero : S = ∅
  · simp [zero]
  obtain ⟨v,hv,best⟩ := exists_max_image S (deg H) (nonempty_iff_ne_empty.mpr zero)
  let A := univ.filter (H v)
  have sub : A ⊆ S := fun y hy => closed v hv y (mem_filter.mp hy).2
  have left : (∑ x ∈ A, deg H x) ≤ A.card * (S \ A).card := by
    calc
      _ ≤ ∑ _x ∈ A, (S \ A).card := by
        apply sum_le_sum
        intro x hx
        apply card_le_card
        intro y hy
        have e := (mem_filter.mp hy).2
        refine mem_sdiff.mpr ⟨closed x (sub hx) y e,fun u => ?_⟩
        exact h.tri v x y (mem_filter.mp hx).2 (mem_filter.mp u).2 e
      _ = _ := by simp
  have right : (∑ x ∈ S \ A, deg H x) ≤ (S \ A).card * A.card := by
    calc
      _ ≤ ∑ _x ∈ S \ A, deg H v :=
        sum_le_sum fun x hx => best x (mem_sdiff.mp hx).1
      _ = _ := by simp [A,deg]
  have count := card_sdiff_add_card_eq_card sub
  rw [← sum_sdiff sub (f := deg H)]
  conv_rhs => rw [← count]
  nlinarith [sq_nonneg ((S \ A).card - (A.card : ℤ))]

theorem capacity (peak : RangeTree.Peak H a lo hi) (r : Fin n)
    (empty : Blank.EmptyRow H r) :
    2 * lo ≤ 2 * volume (PrefixTree.slice H r.val) + (late n r.val).card ^ 2 := by
  have closed : ∀ x ∈ late n r.val, ∀ y, H x y → y ∈ late n r.val := by
    intro x hx y e
    exact mem_filter.mpr ⟨mem_univ _,le_of_not_gt fun yr =>
      separate peak.2 r empty (mem_filter.mp hx).2 yr e⟩
  have early : (∑ x ∈ univ \ late n r.val, deg H x) ≤ volume (PrefixTree.slice H r.val) := by
    let E := PrefixTree.slice H r.val
    let D := fun x => (univ.filter fun y => (x,y) ∈ E ∨ (y,x) ∈ E).card
    calc
      _ ≤ ∑ x ∈ univ \ late n r.val, D x := by
        apply sum_le_sum
        intro x hx
        have xlt : x.val < r.val := by simpa [late] using (mem_sdiff.mp hx).2
        apply card_le_card
        intro y hy
        have e := (mem_filter.mp hy).2
        have ylt : y.val < r.val := by
          by_contra! high
          exact separate peak.2 r empty high xlt (peak.1.sym _ _ e)
        exact mem_filter.mpr ⟨mem_univ _,(RangeTree.atSlice peak.1 r.val x y).mpr ⟨xlt,ylt,e⟩⟩
      _ ≤ ∑ x, D x := sum_le_sum_of_subset (subset_univ _)
  have cap := mantel peak.1 _ closed
  have mass := peak.1.edges.1
  rw [← sum_sdiff (subset_univ (late n r.val)) (f := deg H)] at mass
  omega

def enough (lo k : ℕ) (E : Edges n) : Bool :=
  (List.finRange n).all fun r =>
    if r.val < k ∧ ¬ ∃ t ∈ E, t.1 = r then
      decide (2 * lo ≤ 2 * volume (E.filter fun t => t.1.val < r.val) + (late n r.val).card ^ 2)
    else true

def screen (z : Fin n) (lo hi a : ℕ) (pick : Adaptive.Hints n) (k : ℕ) (E : Edges n) :=
  Trim.screen z lo hi a pick k E && enough lo k E

theorem safe (peak : RangeTree.Peak H a lo hi) (k : ℕ) :
    enough lo k (PrefixTree.slice H k) = true := by
  apply List.all_eq_true.mpr
  intro r _
  split
  · rename_i cond
    have empty : Blank.EmptyRow H r := by
      intro y lt edge
      exact cond.2 ⟨(r,y),mem_filter.mpr ⟨mem_univ _,cond.1,lt,edge⟩,rfl⟩
    have eq : ((PrefixTree.slice H k).filter fun t => t.1.val < r.val) =
        PrefixTree.slice H r.val := by
      ext t
      simp only [PrefixTree.slice,mem_filter,mem_univ,true_and]
      exact ⟨fun h => ⟨h.2,h.1.2⟩,fun h => ⟨⟨lt_trans h.1 cond.1,h.2⟩,h.1⟩⟩
    rw [eq]
    exact decide_eq_true (capacity peak r empty)
  · rfl

theorem complete (h : RangeTree.Band H a lo hi) (z : Fin n) (hz : z.val = 0)
    (pick : Adaptive.Hints n) :
    ∃ p, ∃ E ∈ enumerate a (screen z lo hi a pick) n,
      adj E = act H p ∧ RangeTree.Peak (adj E) a lo hi := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  refine ⟨p,_,RangeTree.path hp.1 _ (fun k _ =>
    Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Star.safe hp z hz pick k,Trim.safe hp k⟩,safe hp k⟩) n le_rfl,
    RangeTree.full hp.1,?_⟩
  rw [RangeTree.full hp.1]
  exact hp
end TailBound
