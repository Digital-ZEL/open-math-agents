import ProofLeaves
/-! Inspect only generated leaves. The filter has no dependence on enumeration
of the ambient type of arbitrary sets of ordered pairs. -/
namespace ProofLeaves
open BranchCut PrefixTree Finset
variable {n : ℕ}

def misses (alternative : Graph n → Bool) (a lo hi : ℕ)
    (tests : ℕ → List (Equiv.Perm (Fin n))) (proposal : Edges n → Proposal n) : Finset (Edges n) :=
  (enumerate a (RangeTree.screen lo hi a tests) n).filter
    fun E => accept alternative a E (proposal E) = false

theorem scan (alternative : Graph n → Bool) (a lo hi : ℕ)
    (tests : ℕ → List (Equiv.Perm (Fin n))) (proposal : Edges n → Proposal n) :
    (misses alternative a lo hi tests proposal).card = 0 ↔
      run alternative a lo hi tests proposal = true := by
  rw [card_eq_zero,misses,filter_eq_empty_iff,run,decide_eq_true_eq]
  simp
end ProofLeaves
