import WalkLeaves

/-! A supplied frontier may contain extra nodes. Every actual path must meet it.
Each saved node is identified by both its depth and its full edge set. -/
namespace Frontier
open PrefixTree WalkLeaves
variable {n : ℕ}

def stop (saved : ℕ → Finset (Edges n)) (a : ℕ) (screen : ℕ → Edges n → Bool) :
    ℕ → ℕ → Edges n → Bool
  | 0, k, E => decide (E ∈ saved k)
  | r+1, k, E => decide (E ∈ saved k) ||
    every ((grow E k a).filter fun F => screen (k+1) F)
      (stop saved a screen r (k+1))

theorem join (saved : ℕ → Finset (Edges n)) (a : ℕ) (screen : ℕ → Edges n → Bool)
    (ok : Edges n → Bool)
    (covered : stop saved a screen n 0 ∅ = true)
    (parts : ∀ k ≤ n, ∀ E ∈ saved k, walk a screen ok (n-k) k E = true) :
    walk a screen ok n 0 ∅ = true := by
  suffices h : ∀ r k, k+r = n → ∀ E, stop saved a screen r k E = true →
      walk a screen ok r k E = true from h n 0 (by omega) ∅ covered
  intro r
  induction r with
  | zero =>
    intro k eq E cover
    have m : E ∈ saved k := by simpa [stop] using cover
    simpa only [show n-k = 0 by omega] using parts k (by omega) E m
  | succ r ih =>
    intro k eq E cover
    rw [stop,Bool.or_eq_true_iff] at cover
    rcases cover with hit | down
    · simpa only [show n-k = r+1 by omega] using parts k (by omega) E (of_decide_eq_true hit)
    rw [walk,every_iff]
    intro F hf
    exact ih (k+1) (by omega) F ((every_iff _ _).mp down F hf)
end Frontier
