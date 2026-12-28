import ScanLeaves
/-! Executable controls separate from the logical theorems. -/
open PrefixTree ProofLeaves
def unmarked (n : ℕ) (_ : ℕ) : List (Equiv.Perm (Fin n)) := []
def sample28 : Edges 14 :=
  Finset.univ.filter fun z => (5 ≤ z.1.val ∧ z.1.val < 10 ∧ z.2.val < 5) ∨
    (10 ≤ z.2.val ∧ z.1.val = z.2.val + 1)
def candidate {n : ℕ} (weight : ℕ) (_ : Edges n) : Proposal n :=
  ⟨Equiv.refl _, {∅},fun _ => weight⟩
def smallCheck (weight : ℕ) :=
  (misses (fun _ => false) 5 0 20 (unmarked 5) (candidate weight)).card
#eval (volume sample28, RangeTree.screen 36 54 7 (unmarked 14) 14 sample28,
       RangeTree.screen 36 56 7 (unmarked 14) 14 sample28)
#eval (enumerate 5 (RangeTree.screen 0 20 5 (unmarked 5)) 5).card
#eval (smallCheck 1,smallCheck 0)
