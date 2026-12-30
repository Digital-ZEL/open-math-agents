namespace Concentration

-- Sum of external sizes minus their overlap when uncrossing two sets.
theorem cuts (i u a b : Nat) (left : 2 ≤ i) (right : 2 ≤ u)
    (small1 : a ≤ 2) (small2 : b ≤ 2) (submod : i+u ≤ a+b) :
    i=2 ∧ u=2 := by omega

-- Per-step loss relative to the original unit mass after normalizing
-- each layer by its amplification. All denominators cleared.
theorem retained (i b f loss extra : Nat)
    (old : loss ≤ i*f) (one : extra ≤ f) (budget : 2*((i+1)*f) ≤ b) :
    loss+extra ≤ (i+1)*f ∧ 2*(loss+extra) ≤ b := by
  rw [Nat.succ_mul i f] at budget ⊢
  omega

-- On a residual search before any high-index visit, at most h path
-- inputs can be present in addition to ordinary inputs and outputs.
theorem outputs (j h q : Nat) (reached : j ≤ 2*q + h + 2)
    (late : 2*h+4 ≤ j) : j ≤ 4*q := by omega

-- A chain assembled from pairs with contribution at most 2w.
theorem many (P L w m : Nat) (positive : 1 ≤ w)
    (target : 2*L+20*w=P) (large : 100*w*w ≤ P)
    (covers : L ≤ m*(2*w)) : 10*w ≤ m := by
  apply Nat.le_of_not_lt
  intro h
  have a := Nat.mul_le_mul_right (2*w) (Nat.le_of_lt h)
  have b := Nat.mul_le_mul_left w positive
  rw [Nat.mul_one] at b
  have c : 10*w*(2*w) = 20*w*w := by
    rw [← Nat.mul_assoc, Nat.mul_right_comm 10 w 2]
  rw [c] at a
  rw [Nat.mul_assoc 100] at large
  rw [Nat.mul_assoc 20] at a
  omega

theorem certificate :
    (∀ i u a b : Nat, 2 ≤ i → 2 ≤ u → a ≤ 2 → b ≤ 2 → i+u ≤ a+b → i=2 ∧ u=2) ∧
    (∀ i b f loss extra : Nat, loss ≤ i*f → extra ≤ f → 2*((i+1)*f) ≤ b →
       loss+extra ≤ (i+1)*f ∧ 2*(loss+extra) ≤ b) ∧
    (∀ j h q : Nat, j ≤ 2*q + h + 2 → 2*h+4 ≤ j → j ≤ 4*q) ∧
    (∀ P L w m : Nat, 1 ≤ w → 2*L+20*w=P → 100*w*w ≤ P → L ≤ m*(2*w) → 10*w ≤ m) :=
  ⟨cuts,retained,outputs,many⟩
end Concentration
#print axioms Concentration.certificate
