namespace Slack

-- u,v,z represent the integer parts of sqrt a, sqrt b and sqrt (a+b).
-- Only the listed one-sided square bounds are needed.
theorem shortcut (a b r u v z d e f : Nat)
    (arc : a ≤ b) (len : 1 ≤ r)
    (ua : a < (u+1)*(u+1)) (vb : b < (v+1)*(v+1))
    (zs : z*z ≤ a+b)
    (cost : 100*d ≤ a+b+100*z)
    (first : a+r+100*u < 100*e) (second : b+r+100*v < 100*f)
    (overlap : e+f ≤ d+2*r) : a < 64*r*r := by
  have cross : a < (u+1)*(v+1) := by
    rcases Nat.le_total u v with h|h
    · exact Nat.lt_of_lt_of_le ua (Nat.mul_le_mul_left _ (by omega))
    · exact Nat.lt_of_lt_of_le (Nat.lt_of_le_of_lt arc vb) (Nat.mul_le_mul_right _ (by omega))
  have zbound : 2*z < 2*(v+1)+(u+1) := by
    apply Nat.lt_of_not_ge
    intro h
    have m := Nat.mul_le_mul h h
    rw [Nat.mul_mul_mul_comm 2 z 2 z] at m
    have dbl (x : Nat) : 2*x=x+x := by omega
    simp only [dbl, Nat.mul_add,Nat.mul_one,
      Nat.mul_comm] at ua vb cross m
    omega
  have small : u+1 ≤ 8*r := by omega
  have sq := Nat.mul_le_mul small small
  rw [Nat.mul_mul_mul_comm 8 r 8 r] at sq
  rw [Nat.mul_assoc 64 r r]
  exact Nat.lt_of_lt_of_le ua sq

theorem pruning (n removed remaining start final noise : Nat)
    (balance : removed+remaining=n)
    (budget : start+noise < n)
    (charge : final+removed ≤ start+noise) :
    0 < remaining ∧ final < remaining := by omega

theorem groups (u w l : Nat)
    (small : 10000*w ≤ u) (labels : 1000000*l ≤ u) :
    6000000*w+3000000*l+500*u ≤ 1250*u := by omega

theorem certificate :
    (∀ a b r u v z d e f : Nat, a ≤ b → 1 ≤ r →
      a < (u+1)*(u+1) → b < (v+1)*(v+1) → z*z ≤ a+b →
      100*d ≤ a+b+100*z → a+r+100*u < 100*e → b+r+100*v < 100*f →
      e+f ≤ d+2*r → a < 64*r*r) ∧
    (∀ n m y s f e : Nat, m+y=n → s+e < n → f+m ≤ s+e → 0 < y ∧ f < y) ∧
    (∀ u w l : Nat, 10000*w ≤ u → 1000000*l ≤ u →
       6000000*w+3000000*l+500*u ≤ 1250*u) :=
  ⟨shortcut, pruning, groups⟩
end Slack
#print axioms Slack.certificate
