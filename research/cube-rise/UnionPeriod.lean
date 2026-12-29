import NearTop

namespace NumberCube.FlatCovers

def MultipleSet (A : ℕ → Prop) (x : ℤ) : Prop :=
  ∃ a : ℕ, A a ∧ (a : ℤ) ∣ x

/-- Periods of an irredundant union of divisibility classes. -/
theorem unionPeriod (A : ℕ → Prop)
    (minimal : ∀ a b : ℕ, A a → A b → b ∣ a → a = b) (p : ℕ) :
    (∀ x y : ℤ, MultipleSet A x ↔ MultipleSet A (x + p*y)) ↔
    ∀ a : ℕ, A a → a ∣ p := by
  constructor
  · intro shift a ha
    have good : MultipleSet A (Nat.gcd a p) := by
      rw [Nat.gcd_eq_gcd_ab]
      exact (shift _ _).mp ⟨a,ha,dvd_mul_right _ _⟩
    obtain ⟨b,hb,h⟩ := good
    have bd : b ∣ Nat.gcd a p := by exact_mod_cast h
    have eq := minimal a b ha hb (bd.trans (Nat.gcd_dvd_left a p))
    rw [eq]
    exact bd.trans (Nat.gcd_dvd_right a p)
  · intro common x y
    have div (a : ℕ) (ha : A a) : (a : ℤ) ∣ (p : ℤ)*y :=
      dvd_mul_of_dvd_left (by exact_mod_cast common a ha) _
    constructor
    · rintro ⟨a,ha,h⟩
      exact ⟨a,ha,dvd_add h (div a ha)⟩
    · rintro ⟨a,ha,h⟩
      exact ⟨a,ha,by simpa using dvd_sub h (div a ha)⟩

end NumberCube.FlatCovers
