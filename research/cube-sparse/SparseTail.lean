import Growth65

namespace NumberCube.Half.Growth

/-- A final piece that follows a shorter, unflagged prefix or stands alone. -/
def rescue (bad : ℕ → Prop) (q : ℕ) (t : ℤ) : Prop :=
  ∃ u v : ℕ, q = u+v ∧ 0 < v ∧ (u = 0 ∨ ¬ bad u) ∧ Covers v (t+12*(u:ℤ))

/-- Only children of flagged lengths (or lengths smaller than four) require
    a separate construction. All other children use the five rule. -/
theorem sparseCovers (bad : ℕ → Prop) (m : ℕ) (t : ℤ) (hm : 3 ≤ m)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m)
    (small : ∀ q, q < m → bad q)
    (step : ∀ p, p < 4 ∨ bad p → ∀ i : ℕ, i < 5 →
      bad (5*p+m+i) ∨ rescue bad (5*p+m+i) t) :
    ∀ q, ¬ bad q → Covers q t := by
  intro q
  induction q using Nat.strong_induction_on with
  | h q ih =>
    intro clearQ
    have lower : m ≤ q := by
      by_contra! h
      exact clearQ (small q h)
    let p := (q-m)/5
    let i := (q-m)%5
    have less : p < q := by unfold p; omega
    have digit : i < 5 := Nat.mod_lt _ (by decide)
    have split : 5*p+m+i = q := by unfold p i; omega
    by_cases needs : p < 4 ∨ bad p
    · have r := step p needs i digit
      rw [split] at r
      obtain ⟨x,y,e,hy,prior,right⟩ := r.resolve_left clearQ
      rcases prior with rfl | good
      · simpa [e] using right
      · have left := ih x (by omega) good
        rw [e]
        exact Chains.joinCovers x y t left right
    · have left := ih p less (fun h => needs (.inr h))
      have hp : 4 ≤ p := Nat.le_of_not_gt (fun h => needs (.inl h))
      rw [← split]
      exact five left hp l u i (by omega)

/-- A finite set of flags bounded by A gives both an infinite tail and
    any earlier squares omitted from that set. -/
theorem sparseSquare (bad : ℕ → Prop) (A K m : ℕ) (t : ℤ) (hm : 3 ≤ m)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m)
    (small : ∀ q, q < m → bad q)
    (step : ∀ p, p < 4 ∨ bad p → ∀ i : ℕ, i < 5 →
      bad (5*p+m+i) ∨ rescue bad (5*p+m+i) t)
    (cap : ∀ q, bad q → q < A)
    (square : ∀ k : ℕ, bad (k*k) → k < K) (k : ℕ) (a : ℤ)
    (large : A ≤ k*k ∨ K ≤ k) (start : endStart (k*2) a = t) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded,start]
  apply assemble
  apply sparseCovers bad m t hm l u small step
  intro h
  have x := cap _ h
  have y := square _ h
  omega

end NumberCube.Half.Growth
