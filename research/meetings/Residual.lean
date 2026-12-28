import Ancestors

namespace NextSquare
open Function

/-- A computable filter for interrupted sources. The unbounded escape condition
    on the remaining inputs is still required. -/
theorem filtered_reduction (budget : ℕ → ℕ) (pos : ∀ x, 1 ≤ budget x) :
    (∀ x : ℕ, 1 ≤ x → ∃ i : ℕ, f^[i] x = 1 ∨ f^[i] x = 11) ↔
    (∀ x : ℕ, 5 ≤ Nat.sqrt x → x%2 = 1 → Nat.sqrt x%2 = 1 →
      Nat.sqrt (f x)%2 = 1 →
      (∀ m : ℕ, 0 < m → m < x → f m ≠ x) → Interrupted x →
      hit (budget x) x = false → ∃ i : ℕ, earlier x (f^[i] x)) := by
  rw [reduced_unmerged budget pos]
  simp only [← hit_spec, Bool.not_eq_true]

theorem sample : hit 5 57 = false ∧ hit 6 57 = true ∧
    f^[6] 57 = 283 ∧ f^[6] 59 = 283 := by decide +kernel
end NextSquare
