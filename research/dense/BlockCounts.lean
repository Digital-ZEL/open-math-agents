import CubeIntervals

namespace NumberCube.BlockCounts

/-- A choice of one admissible count per block, including empty blocks. -/
def distributed (L k : ℕ) : Prop :=
  ∃ xs : List ℕ, xs.length = L ∧ xs.sum = k ∧ ∀ x ∈ xs, x ≤ 6 ∨ x = 9

theorem totals (L k : ℕ) :
    distributed L k ↔ k + 3 ≤ 9*L ∨ k = 9*L := by
  induction L generalizing k with
  | zero =>
    constructor
    · rintro ⟨xs,h,hs,-⟩
      simp at h
      simp [h] at hs
      omega
    · intro h
      exact ⟨[],rfl,by simp; omega,by simp⟩
  | succ L ih =>
    constructor
    · rintro ⟨xs,h,hs,hx⟩
      cases xs with
      | nil => simp at h
      | cons x xs =>
        simp only [List.length_cons,Nat.succ.injEq] at h
        rw [List.sum_cons] at hs
        have h1 := (ih xs.sum).mp ⟨xs,h,rfl,fun y hy => hx y (List.mem_cons_of_mem _ hy)⟩
        have h2 := hx x (by simp)
        omega
    · intro hk
      obtain ⟨x,q,hx,hkq,hq⟩ : ∃ x q : ℕ, (x ≤ 6 ∨ x = 9) ∧
          k = x + q ∧ (q + 3 ≤ 9*L ∨ q = 9*L) := by
        by_cases a : 9 ≤ k
        · exact ⟨9,k-9,by omega⟩
        by_cases b : 6 < k
        · exact ⟨6,k-6,by omega⟩
        exact ⟨k,0,by omega⟩
      obtain ⟨xs,h,hs,hall⟩ := (ih q).mpr hq
      refine ⟨x::xs,by simp [h],by simp [hs,hkq],?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with he|ht
      · exact he.symm ▸ hx
      · exact hall y ht

/-- First full diagonal, any number of active holed diagonals, and L ordinary blocks. -/
theorem mixed (L F D u k : ℕ) (hL : 2 ≤ L) (hF : 3 ≤ F) (hD : D ≤ 12)
    (hp : 1 ≤ k) (hk : k ≤ 9*L + F + u*D) :
    ∃ a j q : ℕ, 1 ≤ a ∧ a ≤ F ∧ j ≤ u ∧ distributed L q ∧ k = a + j*D + q := by
  induction u generalizing k with
  | zero =>
    simp only [Nat.zero_mul, Nat.add_zero] at hk
    by_cases top : 9*L < k
    · exact ⟨k-9*L,0,9*L,by omega,by omega,le_rfl,(totals _ _).mpr (Or.inr rfl),by simp; omega⟩
    by_cases small : k ≤ 3
    · exact ⟨k,0,0,hp,by omega,le_rfl,(totals _ _).mpr (by omega),by simp⟩
    exact ⟨3,0,k-3,by decide,hF,le_rfl,(totals _ _).mpr (by omega),by simp; omega⟩
  | succ u ih =>
    rw [Nat.succ_mul u D] at hk
    by_cases enough : k ≤ 9*L + F + u*D
    · obtain ⟨a,j,q,h1,h2,h3,h4,h5⟩ := ih k hp enough
      exact ⟨a,j,q,h1,h2,by omega,h4,h5⟩
    obtain ⟨a,j,q,h1,h2,h3,h4,h5⟩ := ih (k-D) (by omega) (by omega)
    exact ⟨a,j+1,q,h1,h2,by omega,h4,by rw [Nat.succ_mul j D]; omega⟩

theorem coverage :
    (∀ L k, distributed L k ↔ k + 3 ≤ 9*L ∨ k = 9*L) ∧
    (∀ L F D u k : ℕ, 2 ≤ L → 3 ≤ F → D ≤ 12 → 1 ≤ k → k ≤ 9*L + F + u*D →
      ∃ a j q : ℕ, 1 ≤ a ∧ a ≤ F ∧ j ≤ u ∧ distributed L q ∧ k = a + j*D + q) ∧
    (∀ (m : ℕ) (a : ℤ), 1 ≤ m →
      (allowance (9*m) a + 3 ≤ 9*m^2 ↔ (243*(m:ℤ)^2+1)/2 + 28 ≤ endStart (9*m) a)) ∧
    (∀ (m : ℕ) (a j : ℤ), 0 ≤ j → j ≤ 4 →
      endStart (9*m) a = (243*(m:ℤ)^2+1)/2 - 3*j → allowance (9*m) a = 9*m^2) := by
  refine ⟨totals,mixed,?_,?_⟩
  · intro m a hm
    have h1 : 1 ≤ m^2 := by simpa [pow_two] using Nat.mul_le_mul hm hm
    have h2 : ((↑(9*m : ℕ)) : ℤ)^2 = 81*(m^2:ℕ) := by push_cast; ring
    unfold allowance
    rw [if_pos (by omega : 9*m%3 = 0),h2,← Nat.cast_pow]
    omega
  · intro m a j hlo hhi he
    have h2 : ((↑(9*m : ℕ)) : ℤ)^2 = 81*(m^2:ℕ) := by push_cast; ring
    unfold allowance
    rw [if_pos (by omega : 9*m%3 = 0),h2,he,← Nat.cast_pow]
    omega

end NumberCube.BlockCounts
