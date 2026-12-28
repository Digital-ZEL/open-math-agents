import OpenScreen
namespace OpenSetBound
open PrefixTree ProofLeaves WalkLeaves BaseCut BranchCut
variable {n : ℕ}

/-- Each prefix can use its own witness supplier. -/
theorem split {D : Matrix n → Prop} (z : Fin n) (k : ℕ) (hn : k ≤ n) (a hi : ℕ) (pick : Adaptive.Hints n)
    (alt : Graph n → Bool) (valid : ∀ g, alt g = true → D (rel g))
    (parts : ∀ P ∈ enumerate a (screen z 36 hi a pick) k,
      ∃ supply : Edges n → Proposal n,
        walk a (screen z 36 hi a pick) (fun E => accept alt a E (supply E)) (n-k) k P = true) :
    ∀ E ∈ enumerate a (screen z 36 hi a pick) n,
      ∃ p, D (Orderly.act (adj E) p) ∨ ∃ C w, test (permGraph E p) a C w = true := by
  classical
  let good (E : Edges n) : Bool := decide (∃ u, accept alt a E u = true)
  have lift (r k : ℕ) (P : Edges n) (s : Edges n → Proposal n)
      (h : walk a (screen z 36 hi a pick) (fun E => accept alt a E (s E)) r k P = true) :
      walk a (screen z 36 hi a pick) good r k P = true := by
    induction r generalizing k P with
    | zero => exact decide_eq_true ⟨s P,by simpa [walk] using h⟩
    | succ r ih =>
      rw [walk,every_iff] at h ⊢
      exact fun E he => ih _ _ (h E he)
  have cover : every (enumerate a (screen z 36 hi a pick) k)
      (walk a (screen z 36 hi a pick) good (n-k) k) = true := by
    rw [every_iff]
    intro P hp
    obtain ⟨s,h⟩ := parts P hp
    exact lift _ _ P s h
  have all := (split_at _ _ _ _ _).mp cover
  rw [show k+(n-k) = n by omega] at all
  intro E he
  obtain ⟨u,hu⟩ := of_decide_eq_true (all E he)
  refine ⟨u.perm,?_⟩
  rcases Bool.or_eq_true_iff.mp hu with pass|pass
  · left
    rw [← decode]
    exact valid _ pass
  exact Or.inr ⟨_,_,pass⟩
open Orderly
variable {a lo hi : ℕ}
def Prepared (D : Matrix n → Prop) (a lo hi : ℕ) (z : Fin n) (pick : Adaptive.Hints n) :=
  ∀ E ∈ enumerate a (screen z lo hi a pick) n,
    ∃ p, D (act (adj E) p) ∨ ∃ C w, test (permGraph E p) a C w = true

theorem reach {D : Matrix n → Prop} {z : Fin n} {pick : Adaptive.Hints n} (hz : z.val = 0)
    (checked : Prepared D a lo hi z pick) (H : Matrix n) (h : RangeTree.Band H a lo hi) :
    ∃ p, D (act H p) ∨ Weights (act H p) a := by
  obtain ⟨p,E,mem,eq,_⟩ := OpenSetBound.complete h z hz pick
  obtain ⟨q,hq⟩ := checked E mem
  refine ⟨q.trans p,?_⟩
  change D (act (act H p) q) ∨ Weights (act (act H p) q) a
  rw [← eq]
  exact hq.imp_right fun t => by
    rw [← decode]
    exact (exactTest _ _).mp t

end OpenSetBound
