import Descent
/-! The supplied exceptions are justified separately from the walk. -/
namespace Outside
open BaseCut PrefixTree Orderly ProofLeaves WalkLeaves BranchCut
variable {n a lo hi : ℕ}
set_option maxHeartbeats 6000000
def Ready (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ) (s : Adaptive.Hints n) (alt : Graph n → Bool) :=
  ∀ P ∈ enumerate a (OpenSetBound.screen z lo hi a s) k,
    P ∉ skip → ∃ u : Edges n → Proposal n, Descent.run z a (OpenSetBound.screen z lo hi a s)
      (fun E => accept alt a E (u E)) (n-k) k P = true

theorem reach {D : Matrix n → Prop} (z : Fin n) (hz : z.val = 0) (k : ℕ) (hk : k ≤ n)
    (s : Adaptive.Hints n) (alt : Graph n → Bool) (sound : ∀ g, alt g = true → D (rel g))
    (skip : List (Edges n))
    (missing : ∀ P ∈ skip, ¬ ∃ G : Matrix n, RangeTree.Peak G a lo hi ∧ PrefixTree.slice G k = P)
    (small : Ready skip z a lo hi k s alt) (H : Matrix n) (h : RangeTree.Band H a lo hi) :
    ∃ p, D (act H p) ∨ Weights (act H p) a := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  have valid (j : ℕ) :
      OpenSetBound.screen z lo hi a s j (PrefixTree.slice (act H p) j) = true := by
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
        ⟨Star.safe hp z hz s j,Trim.safe hp j⟩,TailBound.safe hp j⟩,
        Strong.safe hp z hz j⟩,Fork.safe hp z hz j⟩,OpenSetBound.safe hp z hz j⟩
  have keep : PrefixTree.slice (act H p) k ∉ skip := fun mem => missing _ mem ⟨_,hp,rfl⟩
  obtain ⟨u,pass⟩ := small _ (RangeTree.path hp.1 _ (fun j _ => valid j) k hk) keep
  have hit := Descent.follow hp z hz _ _ valid (n-k) k (by omega) pass
  let E := PrefixTree.slice (act H p) n
  let q := (u E).perm
  refine ⟨q.trans p,?_⟩
  change D (act (act H p) q) ∨ Weights (act (act H p) q) a
  have eq : adj E = act H p := RangeTree.full hp.1
  rw [← eq,← decode]
  rcases Bool.or_eq_true_iff.mp hit with row|cert
  · exact Or.inl (sound _ row)
  · exact Or.inr ((exactTest _ _).mp ⟨_,_,cert⟩)
end Outside
