import OpenSetBound
/-! Apply the independent-neighborhood cap at depth eleven and beyond. -/
namespace OpenSetBound
open Orderly BaseCut PrefixTree Finset
variable {n a lo hi : ℕ} {H : Matrix n}

def check (z : Fin n) (lo a k : ℕ) (E : Edges n) :=
  if k < 11 then true else
    let d := Strong.bound z a k E
    let t := (late n k).card
    let v := volume E
    let u := t * alpha E k d
    decide (lo ≤ v + u + t*d ∧ 2*lo ≤ 2*v + 4*u + t^2)

def screen (z : Fin n) (lo hi a : ℕ) (pick : Adaptive.Hints n) (k : ℕ) (E : Edges n) :=
  Fork.screen z lo hi a pick k E && check z lo a k E
theorem safe (peak : RangeTree.Peak H a lo hi) (z : Fin n) (hz : z.val = 0)
    (k : ℕ) : check z lo a k (PrefixTree.slice H k) = true := by
  unfold check
  split
  · rfl
  exact decide_eq_true (capacity peak k _ (Strong.le_bound peak z hz k))

theorem complete (h : RangeTree.Band H a lo hi) (z : Fin n) (hz : z.val = 0)
    (pick : Adaptive.Hints n) :
    ∃ p, ∃ E ∈ enumerate a (screen z lo hi a pick) n,
      adj E = act H p ∧ RangeTree.Peak (adj E) a lo hi := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  refine ⟨p,_,RangeTree.path hp.1 _ (fun k _ =>
    Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Star.safe hp z hz pick k,Trim.safe hp k⟩,TailBound.safe hp k⟩,Strong.safe hp z hz k⟩,Fork.safe hp z hz k⟩,safe hp z hz k⟩) n le_rfl,
    RangeTree.full hp.1,?_⟩
  rw [RangeTree.full hp.1]
  exact hp
end OpenSetBound
