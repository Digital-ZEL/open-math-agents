import Std

namespace Six

theorem maximum (r k : Nat) (previous : r+k ≤ 7)
    (mark : r+k=7 → r=4 ∧ k=3) (excluded : ¬(r=4 ∧ k=3)) :
    r+k ≤ 6 ∧ 2 ≤ 8-(r+k) ∧ 41+r+(41+k) ≤ 88 := by omega

theorem quartet (u j total : Nat) (inside : u ≤ 6)
    (count : total+2*u=91) (minimum : 15*j ≤ total)
    (extension : 14*16+j ≤ 14*(u+j)+total-j+9)
    : u=6 ∧ 5 ≤ j := by omega

theorem quintet (b t total : Nat) (small : b ≤ 2)
    (count : total+2*(b+t)=109) (extend : 15*16 ≤ 15*(b+t)+total)
    : 11 ≤ b+t ∧ 9 ≤ t := by omega

theorem fiveCount (k h m l u : Nat) (count : k+h+m+l+u=20)
    (weight : 5*k+4*h+3*m+2*l+u=60) (ones : 4 ≤ u)
    (room : 4*k+h+2*m+3*l+4*u ≤ 48) (twos : 4*h ≤ 4*l) :
    False := by omega

theorem demand (b h m l u v : Nat) (count : h+m+l+u+v=20)
    (weight : 4*h+3*m+2*l+u+2*b=64) (small : b ≤ 2) (cap : h ≤ 10) :
    h+2*b=l+2*u+3*v+4 ∧
    10+10 ≤ 2*l+m+3*u+4*v+5*(2-b) ∧
    (b=2 → 14+16 ≤ 3*l+2*m+4*u+5*v) := by omega

theorem tangentTwo (k : Nat) (cap : k ≤ 7) :
    k*(7-k)+3*k ≤ 25 ∧ (k*(7-k)+3*k=25 → k=5) := by
  have : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 ∨ k=6 ∨ k=7 := by omega
  rcases this with h|h|h|h|h|h|h|h <;> subst k <;> decide

theorem tangentOne (k : Nat) (cap : k ≤ 8) : k*(8-k) ≤ 16 := by
  have : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 ∨ k=6 ∨ k=7 ∨ k=8 := by omega
  rcases this with h|h|h|h|h|h|h|h|h <;> subst k <;> decide

theorem equality (b h l u v a hits total : Nat)
    (weight : h+2*b=l+2*u+3*v+4) (small : b ≤ 2)
    (lower : 10*h+4*a ≤ total) (upper : total+3*hits ≤ 25*l+16*u)
    (contacts : hits+a=5*h) :
    b=2 ∧ u=0 ∧ v=0 ∧ a=0 ∧ h=l ∧ total=10*h := by omega

theorem oddSide (pairs : Nat) (cover : 2*pairs=5) : False := by omega

theorem isolated (x y : Nat) (degree : x+y=8) (atMostHalf : y ≤ 5)
    (atMostTwo : x ≤ 2) : False := by omega

theorem duplicate (x : Nat) (disjoint : x ≤ 5)
    (halfSet : 19 ≤ 15 + (x-2)) : False := by omega

theorem complement (inside other : Nat)
    (balance : inside + 122 = 13*9+8+other)
    (halfSet : 16 ≤ other) : 19 ≤ inside := by omega

end Six

#print axioms Six.maximum
#print axioms Six.quartet
#print axioms Six.quintet
#print axioms Six.fiveCount
#print axioms Six.demand
#print axioms Six.tangentTwo
#print axioms Six.tangentOne
#print axioms Six.equality
#print axioms Six.oddSide
#print axioms Six.isolated
#print axioms Six.duplicate
#print axioms Six.complement
