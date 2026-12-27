import Reduction

/- Refine the previous reduction by excluding starts with a smaller predecessor.
When the predecessor is itself a terminal, check the return separately. -/
namespace NextSquare
open Function

-- It suffices to escape below the current band, or to rise by less than two bands.
theorem finish_strong
    (step : ∀ x : ℕ, 5 ≤ Nat.sqrt x → x%2 = 1 → Nat.sqrt x%2 = 1 →
      Nat.sqrt (f x)%2 = 1 →
      (∀ m : ℕ, 0 < m → m < x → f m ≠ x) →
      ∃ i : ℕ, (0 < f^[i] x ∧ f^[i] x < (Nat.sqrt x)^2) ∨
        (x < f^[i] x ∧ f^[i] x < (Nat.sqrt x + 2)^2)) :
    ∀ x : ℕ, 1 ≤ x → Ends x := by
  suffices bands : ∀ q : ℕ, ∀ x : ℕ, 0 < x → Nat.sqrt x = q → Ends x from
    fun x hx => bands _ x hx rfl
  intro q
  induction q using Nat.strong_induction_on with
  | h q lower =>
    by_cases small : q < 5
    · intro x hx e
      exact base x hx (Nat.sqrt_lt'.mp (show Nat.sqrt x < 5 by omega))
    have hq : 5 ≤ q := by omega
    have back (w : ℕ) (hw : 0 < w) (ht : w < q^2) : Ends w :=
      lower _ (Nat.sqrt_lt'.mpr ht) w hw rfl
    have free (w : ℕ) (hw : 0 < w) (ht : w < (q+2)^2)
        (he : w%2 = 0 ∨ Nat.sqrt w%2 = 0) : Ends w := by
      obtain ⟨i,h0,hl⟩ := rescue q hq w hw ht he
      exact before i (back _ h0 hl)
    suffices rev : ∀ d : ℕ, ∀ x : ℕ, 0 < x → Nat.sqrt x = q →
        (q+1)^2 - x = d → Ends x from fun x hx e => rev _ x hx e rfl
    intro d
    induction d using Nat.strong_induction_on with
    | h d later =>
      intro x hx e ed
      have hu : x < (q+1)^2 := Nat.sqrt_lt'.mp (by omega)
      by_cases simple : x%2 = 0 ∨ Nat.sqrt x%2 = 0
      · exact free x hx (Nat.sqrt_lt'.mp (by omega)) simple
      have odd : x%2 = 1 := by omega
      have oq : q%2 = 1 := by omega
      have advance (w : ℕ) (hl : x < w) (ht : w < (q+2)^2) : Ends w := by
        have h1 := Nat.sqrt_le_sqrt hl.le
        have h2 := Nat.sqrt_lt'.mpr ht
        by_cases same : Nat.sqrt w = q
        · exact later ((q+1)^2 - w) (by omega) w (by omega) same rfl
        · exact free w (by omega) ht (Or.inr (by omega))
      by_cases hr : Nat.sqrt (f x)%2 = 0
      · obtain ⟨i,hl,ht⟩ := rebound x q e odd oq hr
        exact before i (advance _ hl ht)
      by_cases pred : ∀ m : ℕ, 0 < m → m < x → f m ≠ x
      · obtain ⟨i,hi⟩ := step x (by omega) odd (by omega) (by omega) pred
        rw [e] at hi
        apply before i
        rcases hi with ⟨h0,ht⟩|⟨hl,ht⟩
        · exact back _ h0 ht
        · exact advance _ hl ht
      push Not at pred
      obtain ⟨m,hm,hmx,hf⟩ := pred
      have h2 : 2*m < x := by
        have hu' : m < (Nat.sqrt m+1)^2 := Nat.lt_succ_sqrt' m
        rw [f] at hf
        split at hf <;> omega
      have hmax : (q+1)^2 < 2*q^2 := by nlinarith [Nat.mul_le_mul_left q hq]
      obtain ⟨i,hi⟩ := back m hm (by omega)
      cases i with
      | zero =>
        rw [iterate_zero_apply] at hi
        have h1 : f 1 = 5 := by decide +kernel
        have h11 : f 11 = 27 := by decide +kernel
        rcases hi with rfl|rfl
        · rw [h1] at hf
          have : Nat.sqrt 5 = 2 := by decide +kernel
          subst x
          omega
        · rw [h11] at hf
          subst x
          exact ⟨16, by decide +kernel⟩
      | succ i =>
        rw [iterate_succ_apply,hf] at hi
        exact ⟨i,hi⟩

theorem reduced_sources :
    (∀ x : ℕ, 1 ≤ x → ∃ i : ℕ, f^[i] x = 1 ∨ f^[i] x = 11) ↔
    (∀ x : ℕ, 5 ≤ Nat.sqrt x → x%2 = 1 → Nat.sqrt x%2 = 1 →
      Nat.sqrt (f x)%2 = 1 →
      (∀ m : ℕ, 0 < m → m < x → f m ≠ x) →
      ∃ i : ℕ, (0 < f^[i] x ∧ f^[i] x < (Nat.sqrt x)^2) ∨
        (x < f^[i] x ∧ f^[i] x < (Nat.sqrt x + 2)^2)) := by
  constructor
  · intro h x hq ho _ _ _
    have hl := Nat.pow_le_pow_left hq 2
    obtain ⟨i,hi⟩ := h x (by omega)
    exact ⟨i,Or.inl (by omega)⟩
  · exact finish_strong

end NextSquare
