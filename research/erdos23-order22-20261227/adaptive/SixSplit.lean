import Adaptive
namespace Adaptive
open PrefixTree ProofLeaves WalkLeaves BaseCut BranchCut
variable {n : ℕ}

/-- Each prefix can use its own witness supplier. -/
theorem six {D : Matrix n → Prop} (hn : 6 ≤ n) (a hi : ℕ) (pick : Hints n)
    (alt : Graph n → Bool) (valid : ∀ g, alt g = true → D (rel g))
    (parts : ∀ P ∈ enumerate a (screen 36 hi a pick) 6,
      ∃ supply : Edges n → Proposal n,
        walk a (screen 36 hi a pick) (fun E => accept alt a E (supply E)) (n-6) 6 P = true) :
    Ready D a 36 hi (allTests n) := by
  classical
  let good (E : Edges n) : Bool := decide (∃ u, accept alt a E u = true)
  have lift (r k : ℕ) (P : Edges n) (s : Edges n → Proposal n)
      (h : walk a (screen 36 hi a pick) (fun E => accept alt a E (s E)) r k P = true) :
      walk a (screen 36 hi a pick) good r k P = true := by
    induction r generalizing k P with
    | zero => exact decide_eq_true ⟨s P,by simpa [walk] using h⟩
    | succ r ih =>
      rw [walk,every_iff] at h ⊢
      exact fun E he => ih _ _ (h E he)
  have cover : every (enumerate a (screen 36 hi a pick) 6)
      (walk a (screen 36 hi a pick) good (n-6) 6) = true := by
    rw [every_iff]
    intro P hp
    obtain ⟨s,h⟩ := parts P hp
    exact lift _ _ P s h
  have all := (split_at _ _ _ _ _).mp cover
  rw [show 6+(n-6) = n by omega] at all
  intro E he
  obtain ⟨u,hu⟩ := of_decide_eq_true (all E (subset 36 hi a pick n he))
  refine ⟨u.perm,?_⟩
  rcases Bool.or_eq_true_iff.mp hu with pass|pass
  · left
    rw [← decode]
    exact valid _ pass
  exact Or.inr ⟨_,_,pass⟩
end Adaptive
