namespace Expand
-- Combine two copies of one path replacement rule.
theorem cross (p q r s : Nat) :
    (p+1+s)+(q+1+r) = (p+r)+(q+s)+2 := by omega

theorem arcs (d m : Nat) (one : 1 < d) (two : d < m) :
    d+(m-(d-1))=(d-1)+(m-d)+2 := by omega

theorem parity (a b c : Nat) (s : (a+b+c)%2=0) :
    a%2=0 ∨ b%2=0 ∨ c%2=0 := by omega

theorem fit (L w P a b j m : Nat) (target : 2*L+20*w=P)
    (aa : L ≤ a) (ab : a < L+2*w) (ba : L ≤ b) (bb : b < L+2*w)
    (joins : j ≤ 4*w) (even : (a+b+j)%2=0) (copies : 10*w ≤ m) :
    ∃ r, r ≤ m ∧ a+b+j+2*r=P := by
  exact ⟨(P-(a+b+j))/2, by omega, by omega⟩

theorem certificate :
    (∀ p q r s : Nat, (p+1+s)+(q+1+r) = (p+r)+(q+s)+2) ∧
    (∀ d m : Nat, 1 < d → d < m → d+(m-(d-1))=(d-1)+(m-d)+2) ∧
    (∀ a b c : Nat, (a+b+c)%2=0 → a%2=0 ∨ b%2=0 ∨ c%2=0) ∧
    (∀ L w P a b j m : Nat, 2*L+20*w=P → L ≤ a → a < L+2*w → L ≤ b →
      b < L+2*w → j ≤ 4*w → (a+b+j)%2=0 → 10*w ≤ m →
      ∃ r, r ≤ m ∧ a+b+j+2*r=P) :=
  ⟨cross,arcs,parity,fit⟩
end Expand
#print axioms Expand.certificate
