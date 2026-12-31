namespace EdgeCount

-- Equal consecutive values must occur in a long enough divisibility chain.
def Step : Nat → List Nat → Prop
  | _, [] => True
  | x, y::ys => x < y ∧ x ∣ y ∧ Step y ys

theorem growth (x : Nat) (ys : List Nat) (h : Step x ys) :
    x * 2^ys.length ≤ ys.getLastD x := by
  induction ys generalizing x with
  | nil => simp
  | cons y ys ih =>
    simp only [Step] at h
    obtain ⟨lt, ⟨c,hc⟩, rest⟩ := h
    have two : 2 ≤ c := by
      by_cases hz : c = 0
      · simp [hz] at hc
        omega
      by_cases ho : c = 1
      · simp [ho] at hc
        omega
      omega
    have dbl : x*2 ≤ y := by
      rw [hc]
      exact Nat.mul_le_mul_left x two
    have bound := Nat.le_trans (Nat.mul_le_mul_right (2^ys.length) dbl) (ih y rest)
    rw [List.length_cons, Nat.pow_succ, Nat.mul_comm (2^ys.length), ← Nat.mul_assoc]
    cases ys <;> exact bound

-- Removing f edges before pruning. The second implication treats
-- the first step that might take the discarded union past half.
theorem certificate :
    (∀ x ys, Step x ys → x * 2^ys.length ≤ ys.getLastD x) ∧
    (∀ u f h b : Nat, u ≤ h*b → 4*(h*b) ≤ 4*(h*f)+u → u ≤ 2*(h*f)) ∧
    (∀ n u b z : Nat, 100*u ≤ 52*n → 100*b ≤ 14*n →
      u+b+z=n → 34*n ≤ 100*z) := by
  exact ⟨growth, by intros; omega, by intros; omega⟩
end EdgeCount
#print axioms EdgeCount.certificate
