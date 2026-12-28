import Eligible
import OpenSplit
/-! At arbitrary depth only enumerate eligible rows. Reject a failed
screen at any level. At the last level try the witness first. -/
namespace Descent
open BaseCut PrefixTree Orderly ProofLeaves WalkLeaves BranchCut
variable {n a lo hi : ℕ} {H : Matrix n}
set_option maxHeartbeats 6000000

def run (z : Fin n) (a : ℕ) (screen : ℕ → Edges n → Bool)
    (ok : Edges n → Bool) : ℕ → ℕ → Edges n → Bool
  | 0, k, E => ok E || !(screen k E)
  | r+1, k, E => !(screen k E) ||
      every (Eligible.nextRows z a k E) (run z a screen ok r (k+1))

theorem follow (peak : RangeTree.Peak H a lo hi) (z : Fin n) (hz : z.val = 0)
    (screen : ℕ → Edges n → Bool) (ok : Edges n → Bool)
    (safe : ∀ j, screen j (PrefixTree.slice H j) = true)
    (r k : ℕ) (endAt : k+r = n)
    (pass : run z a screen ok r k (PrefixTree.slice H k) = true) :
    ok (PrefixTree.slice H n) = true := by
  induction r generalizing k with
  | zero =>
    have eq : k = n := by omega
    rw [run,safe,eq] at pass
    simpa using pass
  | succ r ih =>
    rw [run,safe] at pass
    have all : every (Eligible.nextRows z a k (PrefixTree.slice H k))
        (run z a screen ok r (k+1)) = true := by simpa using pass
    exact ih (k+1) (by omega) ((every_iff _ _).mp all _ (Eligible.extend peak z hz k (by omega)))

def Ready (z : Fin n) (a lo hi k : ℕ) (s : Adaptive.Hints n) (alt : Graph n → Bool) :=
  ∀ P ∈ enumerate a (OpenSetBound.screen z lo hi a s) k,
    ∃ u : Edges n → Proposal n, run z a (OpenSetBound.screen z lo hi a s)
      (fun E => accept alt a E (u E)) (n-k) k P = true

theorem reach {D : Matrix n → Prop} (z : Fin n) (hz : z.val = 0) (k : ℕ) (hk : k ≤ n)
    (s : Adaptive.Hints n) (alt : Graph n → Bool) (sound : ∀ g, alt g = true → D (rel g))
    (small : Ready z a lo hi k s alt) (H : Matrix n) (h : RangeTree.Band H a lo hi) :
    ∃ p, D (act H p) ∨ Weights (act H p) a := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  have valid (j : ℕ) :
      OpenSetBound.screen z lo hi a s j (PrefixTree.slice (act H p) j) = true := by
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
        ⟨Star.safe hp z hz s j,Trim.safe hp j⟩,TailBound.safe hp j⟩,
        Strong.safe hp z hz j⟩,Fork.safe hp z hz j⟩,OpenSetBound.safe hp z hz j⟩
  obtain ⟨u,pass⟩ := small _ (RangeTree.path hp.1 _ (fun j _ => valid j) k hk)
  have hit := follow hp z hz _ _ valid (n-k) k (by omega) pass
  let E := PrefixTree.slice (act H p) n
  let q := (u E).perm
  refine ⟨q.trans p,?_⟩
  change D (act (act H p) q) ∨ Weights (act (act H p) q) a
  have eq : adj E = act H p := RangeTree.full hp.1
  rw [← eq,← decode]
  rcases Bool.or_eq_true_iff.mp hit with row|cert
  · exact Or.inl (sound _ row)
  · exact Or.inr ((exactTest _ _).mp ⟨_,_,cert⟩)
end Descent
