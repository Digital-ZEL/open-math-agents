import Depth

namespace NumberCube.FlatCovers

private theorem onlyOne {S : ℕ → ℤ → Prop} {q : ℕ} {t : ℤ}
    (h : Depth S 1 q t) : Piece S q t := by
  cases h with
  | one p => exact p
  | more h _ => cases h

private theorem splitTwo {S : ℕ → ℤ → Prop} {q : ℕ} {t : ℤ}
    (h : Depth S 2 q t) :
    ∃ u v, q = u+v ∧ Piece S u t ∧ Piece S v (t+12*(u:ℤ)) := by
  cases h with
  | more a b => exact ⟨_,_,rfl,onlyOne a,b⟩

theorem duet {S : ℕ → ℤ → Prop} (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (q : ℕ) (t : ℤ) (high : 3*(q:ℤ) < 31*t) :
    Tree S q t ↔ Piece S q t ∨
      ∃ u v, q = u+v ∧ Piece S u t ∧ Piece S v (t+12*(u:ℤ)) := by
  rw [counts]
  constructor
  · rintro ⟨d,h⟩
    obtain ⟨pos,b⟩ := depthBound cap h
    have two : d ≤ 2 := by
      by_contra bad
      have p : (5:ℤ)^3 ≤ 5^d := pow_le_pow_right₀ (by decide) (by omega)
      have := mul_le_mul_of_nonneg_right p (show 0 ≤ t by omega)
      linarith
    rcases (show d=1 ∨ d=2 by omega) with rfl|rfl
    · exact Or.inl (onlyOne h)
    exact Or.inr (splitTwo h)
  · rintro (p|⟨u,v,rfl,p,r⟩)
    · exact ⟨1,.one p⟩
    exact ⟨2,.more (.one p) r⟩

end NumberCube.FlatCovers
