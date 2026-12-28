import Blank
/-! Remove prefixes that have already stopped below the lower edge threshold. -/
namespace Trim
open BaseCut Orderly PrefixTree Finset
open scoped Classical
variable {n a lo hi : ℕ} {H : Matrix n}

def live (lo k : ℕ) (E : Edges n) : Bool :=
  decide (lo ≤ volume E) || (List.finRange n).all fun s =>
    if 0 < s.val ∧ s.val < k then
      decide (∃ t ∈ E, t.1.val + 1 = s.val ∨ t.1 = s)
    else true

def screen (z : Fin n) (lo hi a : ℕ) (pick : Adaptive.Hints n) (k : ℕ) (E : Edges n) :=
  Star.screen z lo hi a pick k E && live lo k E

theorem safe (peak : RangeTree.Peak H a lo hi) (k : ℕ) :
    live lo k (PrefixTree.slice H k) = true := by
  by_cases enough : lo ≤ volume (PrefixTree.slice H k)
  · simp [live,enough]
  apply Bool.or_eq_true_iff.mpr
  right
  apply List.all_eq_true.mpr
  intro s _
  split
  · rename_i cond
    apply decide_eq_true
    by_contra! none
    let r : Fin n := ⟨s.val-1,by omega⟩
    have next : s.val = r.val+1 := by simp [r]; omega
    have er : Blank.EmptyRow H r := by
      intro j lt edge
      have mem : (r,j) ∈ PrefixTree.slice H k :=
        mem_filter.mpr ⟨mem_univ _,show r.val < k by omega,lt,edge⟩
      exact (none _ mem).1 next.symm
    have es : Blank.EmptyRow H s := by
      intro j lt edge
      have mem : (s,j) ∈ PrefixTree.slice H k :=
        mem_filter.mpr ⟨mem_univ _,cond.2,lt,edge⟩
      exact (none _ mem).2 rfl
    have eq : PrefixTree.slice H k = PrefixTree.slice H n := by
      ext t
      simp only [PrefixTree.slice,mem_filter,mem_univ,true_and]
      exact ⟨fun q => ⟨t.1.isLt,q.2⟩,fun q =>
        ⟨lt_trans (Blank.terminate peak.2 r s next er es _ _ q.2.1 q.2.2)
          (show r.val < k by omega),q.2⟩⟩
    apply enough
    rw [eq]
    have total : volume (PrefixTree.slice H n) = ∑ x, deg H x := by
      apply sum_congr rfl
      intro x _
      apply congrArg Finset.card
      ext y
      simp only [mem_filter,mem_univ,true_and]
      change adj (PrefixTree.slice H n) x y ↔ H x y
      rw [RangeTree.full peak.1]
    rw [total]
    exact peak.1.edges.1
  · rfl

theorem complete (h : RangeTree.Band H a lo hi) (z : Fin n) (hz : z.val = 0)
    (pick : Adaptive.Hints n) :
    ∃ p, ∃ E ∈ enumerate a (screen z lo hi a pick) n,
      adj E = act H p ∧ RangeTree.Peak (adj E) a lo hi := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  refine ⟨p,_,RangeTree.path hp.1 _ (fun k _ =>
    Bool.and_eq_true_iff.mpr ⟨Star.safe hp z hz pick k,safe hp k⟩) n le_rfl,
    RangeTree.full hp.1,?_⟩
  rw [RangeTree.full hp.1]
  exact hp
end Trim
