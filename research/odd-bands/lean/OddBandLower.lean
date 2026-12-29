import UniformStarts

namespace NumberCube

/-- The lower edge of a fourteen-start band forces its stated size.
    Once the upper edge is passed, at least one further cell is needed.
    This theorem does not assume nonnegative entries or a particular layout. -/
theorem oddBandLower {n s j : ℕ} {a : ℤ}
    (space : 47 + 36*j ≤ 3*n^2)
    (lo : 3*(n:ℤ)^2 + 85 + 108*j ≤ 4*endStart n a)
    (hs : s ∈ fixedSupport n a) :
    (3*n^2+5)/2 + 2*j ≤ s ∧
    (3*(n:ℤ)^2 + 137 + 108*j < 4*endStart n a →
      (3*n^2+5)/2 + 2*j < s) := by
  let k : ℕ := (3*n^2+5)/2 + 2*j
  let c : ℤ := 15*(n:ℤ)^2 - 9*k
  rw [← Nat.cast_pow] at lo ⊢
  have eq : c = 15*((n^2:ℕ):ℤ) - 9*k := by unfold c; rw [Nat.cast_pow]
  have sz : 1 ≤ c ∧ c + 9 ≤ 3*(n:ℤ)^2 := by
    rw [← Nat.cast_pow]
    unfold k at eq
    omega
  have pos : 0 < endStart n a := by omega
  constructor
  · have h : 6*(n:ℤ)^2 + 1 < 2*endStart n a + 3*(c+9) := by
      rw [← Nat.cast_pow]
      unfold k at eq
      omega
    have bound := deficit_lower hs pos (by omega : 1 ≤ c + 9) sz.2 h
    rw [← Nat.cast_pow] at bound
    unfold k at eq
    omega
  · intro past
    have h : 6*(n:ℤ)^2 + 1 < 2*endStart n a + 3*c := by
      rw [← Nat.cast_pow]
      unfold k at eq
      omega
    have bound := deficit_lower hs pos sz.1 (by omega) h
    rw [← Nat.cast_pow] at bound
    unfold k at eq
    omega

end NumberCube
