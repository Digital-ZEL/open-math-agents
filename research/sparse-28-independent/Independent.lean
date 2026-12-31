import Std

namespace Independent

/- x is the seed edge count. a,b (or a,b,c) and p,q,r are the
   contacts of individual vertices in the two independent parts. -/

theorem fiveTwo (x a b p q r : Nat)
    (avg : 5*x + 2*(a+b+p+q+r) < 80) :
    x+a+b ≤ 15 ∨ x+p+q ≤ 15 ∨ x+p+r ≤ 15 ∨ x+q+r ≤ 15 := by omega

theorem fiveThree (x a b p q r : Nat)
    (avg : 5*x + 3*(a+b+p+q+r) + 6 < 80) :
    x+p+q+r ≤ 15 ∨ x+a+b+p+2 ≤ 15 ∨ x+a+b+q+2 ≤ 15 ∨ x+a+b+r+2 ≤ 15 := by omega

theorem sixTwo (x a b c p q r : Nat)
    (avg : 6*x + 2*(a+b+c+p+q+r) < 96) :
    x+a+b ≤ 15 ∨ x+a+c ≤ 15 ∨ x+b+c ≤ 15 ∨
    x+p+q ≤ 15 ∨ x+p+r ≤ 15 ∨ x+q+r ≤ 15 := by omega

theorem sixThree (x a b c p q r : Nat)
    (avg : 6*x + 3*(a+b+c+p+q+r) < 96) :
    x+a+b+c ≤ 15 ∨ x+p+q+r ≤ 15 := by omega

theorem boundary (x a b p q r : Nat)
    (eq : x = 6 ∧ a = 3 ∧ b = 3 ∧ p = 3 ∧ q = 3 ∧ r = 4) :
    5*x + 3*(a+b+p+q+r) + 6 = 84 ∧
    16 ≤ x+p+q+r ∧ 16 ≤ x+a+b+p+2 ∧ 16 ≤ x+a+b+q+2 ∧ 16 ≤ x+a+b+r+2 := by omega

theorem demand (u v wu wv j : Nat)
    (left : 8 ≤ u+wu) (right : 8 ≤ v+wv) (independent : wu+wv ≤ j) :
    16 ≤ u+v+j := by omega

set_option maxHeartbeats 3000000 in
theorem caseTable (f u j a t n e : Nat)
    (row : (f=5 ∧ u=2 ∧ j=9 ∧ a=0) ∨
           (((f=5 ∧ u=3) ∨ f=6) ∧ ((j=8 ∧ a=0) ∨ (j=9 ∧ a=1))))
    (special : (f=5 ∧ t+u=7) ∨ (f=6 ∧ t=0))
    (order : f+j+n=28) (degree : 2*e+7*j+t=8*n+a) :
    (n=13 ∧ e=21 ∧ t=0 ∧ a=1 ∧ j=9) ∨
    (n=14 ∧ e=22 ∧ t=5 ∧ a=0 ∧ j=9) ∨
    (n=14 ∧ e=23 ∧ t=4 ∧ a=1 ∧ j=9) ∨
    (n=14 ∧ e=28 ∧ t=0 ∧ a=0 ∧ j=8) ∨
    (n=15 ∧ e=30 ∧ t=4 ∧ a=0 ∧ j=8) := by
  rcases row with h | ⟨h | h, k | k⟩
  · exact Or.inr (Or.inl (by omega))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (by omega))))
  · exact Or.inr (Or.inr (Or.inl (by omega)))
  · exact Or.inr (Or.inr (Or.inr (Or.inl (by omega))))
  · exact Or.inl (by omega)

theorem remaining (r k : Nat)
    (prior : (r=2 ∧ k=1) ∨ (r=2 ∧ k=2) ∨ (r=3 ∧ k=1))
    (excluded : ¬(r=2 ∧ k=1)) :
    r+k=4 ∧ (r=2 ∨ r=3) ∧ 42+r+(42+k)=88 := by omega

#print axioms fiveTwo
#print axioms fiveThree
#print axioms sixTwo
#print axioms sixThree
#print axioms boundary
#print axioms demand
#print axioms caseTable
#print axioms remaining
end Independent
