import Spare
/-! The additional test is enabled from depth ten so earlier saved inputs
can be reused unchanged. -/
namespace Strong
open Orderly BaseCut PrefixTree Finset Spare
variable {n a lo hi : ℕ} {H : Matrix n}

def bound (z : Fin n) (a k : ℕ) (E : Edges n) :=
  let d := seen E z
  if h : d+1 < n then
    if d+1 < k ∧ ((⟨d+1,h⟩ : Fin n),z) ∉ E then d else a-1
  else a-1

open scoped Classical in
lemma le_bound (peak : RangeTree.Peak H a lo hi) (z : Fin n) (hz : z.val = 0)
    (k : ℕ) (x : Fin n) : deg H x ≤ bound z a k (PrefixTree.slice H k) := by
  have cap := Nat.le_sub_one_of_lt (peak.1.cap x)
  unfold bound
  dsimp only
  split
  · rename_i h
    split
    · rename_i cond
      by_contra! big
      let i : Fin n := ⟨_,h⟩
      have pos : 0 < i.val := Nat.succ_pos _
      have edge := Star.forced peak z x hz i pos big
      exact cond.2 (mem_filter.mpr ⟨mem_univ _,cond.1,show z < i by omega,edge⟩)
    exact cap
  exact cap

def check (z : Fin n) (lo a k : ℕ) (E : Edges n) :=
  if k < 10 then true else
    let d := bound z a k E
    let u := slack E k d
    let t := (late n k).card
    let v := volume E
    decide (lo ≤ v + u + t*d ∧ 2*lo ≤ 2*v + 4*u + t^2)

def screen (z : Fin n) (lo hi a : ℕ) (pick : Adaptive.Hints n) (k : ℕ) (E : Edges n) :=
  TailBound.screen z lo hi a pick k E && check z lo a k E

theorem safe (peak : RangeTree.Peak H a lo hi) (z : Fin n) (hz : z.val = 0)
    (k : ℕ) : check z lo a k (PrefixTree.slice H k) = true := by
  unfold check
  split
  · rfl
  exact decide_eq_true (Spare.capacity peak k _ (le_bound peak z hz k))

theorem complete (h : RangeTree.Band H a lo hi) (z : Fin n) (hz : z.val = 0)
    (pick : Adaptive.Hints n) :
    ∃ p, ∃ E ∈ enumerate a (screen z lo hi a pick) n,
      adj E = act H p ∧ RangeTree.Peak (adj E) a lo hi := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  refine ⟨p,_,RangeTree.path hp.1 _ (fun k _ =>
    Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Star.safe hp z hz pick k,Trim.safe hp k⟩,TailBound.safe hp k⟩,safe hp z hz k⟩) n le_rfl,
    RangeTree.full hp.1,?_⟩
  rw [RangeTree.full hp.1]
  exact hp
end Strong
