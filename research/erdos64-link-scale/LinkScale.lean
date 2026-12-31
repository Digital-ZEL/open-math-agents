namespace LinkScale

-- w is half the gain; one link pair contributes 2*v.
theorem cancellation (w m v c : Nat) :
    (w*m*(2*v)+c)%(2*w)=c%(2*w) := by
  have h : w*m*(2*v) = 2*w*(m*v) := by
    ac_rfl
  rw [h, Nat.add_mod, Nat.mul_mod_right, Nat.zero_add, Nat.mod_mod]

-- q encodes the target divided by 2w rounded down.
theorem scale (p q w : Nat) (wpos : w>0) (h : q=p/(2*w)) :
    2*w*q ≤ p ∧ p < 2*w*q+2*w := by
  subst q
  constructor
  · exact Nat.mul_div_le p (2*w)
  · have a := Nat.mod_add_div p (2*w)
    have b := Nat.mod_lt p (show 0 < 2*w by omega)
    omega

theorem certificate :
    (∀ w m v c : Nat, (w*m*(2*v)+c)%(2*w)=c%(2*w)) ∧
    (∀ p q w : Nat, w>0 → q=p/(2*w) → 2*w*q ≤ p ∧ p < 2*w*q+2*w) ∧
    (∀ b u f s : Nat, 100*f ≤ b → 2*u ≤ 22*(s+2*f) →
      3*(b-u-f) ≤ s → u+f ≤ b → 100*(s+2*u+2*f) ≥ 202*b) ∧
    (∀ x z n : Nat, x ≤ z+180*n → z ≤ 45*n → x ≤ 225*n) :=
  ⟨cancellation,scale,by intros; omega,by intros; omega⟩
end LinkScale
#print axioms LinkScale.certificate
