import Ratios

namespace NumberCube.FlatCovers

private theorem positive {S : ℕ → ℤ → Prop} {L : List (ℤ × ℤ)}
    (letters : ∀ x ∈ L, letter S x) : 0 < (L.map Prod.snd).prod := by
  induction L with
  | nil => simp
  | cons x L ih =>
    obtain ⟨r,a,_,ha,e⟩ := letters x (by simp)
    have pos : 0 < x.2 := by rw [e]; dsimp; omega
    simp only [List.map_cons,List.prod_cons]
    exact mul_pos pos (ih (fun y hy => letters y (List.mem_cons_of_mem _ hy)))

/-- The one- and two-letter comparison suffices at all depths. -/
theorem productGap {S : ℕ → ℤ → Prop}
    (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (short : ∀ L : List (ℤ × ℤ), 1 ≤ L.length → L.length ≤ 2 →
      (∀ x ∈ L, letter S x) →
      14236417313*(L.map Prod.fst).prod ≤ 444888041*(L.map Prod.snd).prod ∨
      14236612831*(L.map Prod.fst).prod ≥ 444894151*(L.map Prod.snd).prod)
    (q : ℕ) (t : ℤ) (ht : 0 < t)
    (lo : 444888041*(24*(q:ℤ)+2*t-1) < 14236417313*(2*t-1))
    (hi : 14236612831*(2*t-1) < 444894151*(24*(q:ℤ)+2*t-1)) :
    ¬ Tree S q t := by
  intro tree
  obtain ⟨d,h⟩ := counts.mp tree
  obtain ⟨hd,b⟩ := depthBound cap h
  have two : d ≤ 2 := by
    by_contra bad
    have p : (5:ℤ)^3 ≤ 5^d := pow_le_pow_right₀ (by decide) (by omega)
    have := mul_le_mul_of_nonneg_right p ht.le
    linarith
  obtain ⟨L,n,letters,e⟩ := ratios h ht
  have pos := positive letters
  have z : 0 < 2*t-1+24*(q:ℤ) := by omega
  rcases short L (by omega) (by omega) letters with below|above
  · have u := mul_lt_mul_of_pos_right lo pos
    have v := mul_le_mul_of_nonneg_left below z.le
    linarith only [u,v,e]
  · have u := mul_lt_mul_of_pos_right hi pos
    have v := mul_le_mul_of_nonneg_left above z.le
    linarith only [u,v,e]

end NumberCube.FlatCovers
