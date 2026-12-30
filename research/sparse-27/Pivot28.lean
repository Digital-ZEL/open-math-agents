import Std

/- The graph inequalities are inputs. In particular, whole p is the
   external deletion floor on the 28-p vertices left by p full vertices. -/
namespace Pivot28

def whole : Nat → Nat
  | 1 => 80 | 2 => 74 | 3 => 67 | 4 => 60 | 5 => 55 | 6 => 50 | 7 => 45
  | 8 => 39 | 9 => 35 | 10 => 30 | 11 => 25 | 12 => 22 | 13 => 19 | _ => 0

theorem lightEight (l t w : Nat) (checked : l+t ≤ 12)
    (weight : 3*19 ≤ w+l+t) : 45 ≤ w := by
  omega

theorem lightNine (l delta w : Nat) (checked : l+delta ≤ 12)
    (weight : 4*18 ≤ w+l+delta) : 60 ≤ w := by
  omega

theorem lightTen (l delta w : Nat) (small : delta ≤ 3*l)
    (large : 4 ≤ l → delta ≤ 4)
    (capacity : 4*l ≤ 40+delta) (tight : 4*l = 40+delta → delta = 0)
    (weight : 5*17 ≤ w+l+delta) : 71 ≤ w := by
  omega

theorem independentCounts (p : Nat) (range : 1 ≤ p ∧ p ≤ 13) :
    (2*(whole p + 8*p) ≤ 28*7+p → p ≤ 7) ∧
    (2*(whole p + 9*p) ≤ 28*8+p → p ≤ 9) ∧
    (2*(whole p + 10*p) ≤ 28*9+p → p ≤ 10) := by
  have all : ∀ i : Fin 14,
      (2*(whole i.val + 8*i.val) ≤ 28*7+i.val → i.val ≤ 7) ∧
      (2*(whole i.val + 9*i.val) ≤ 28*8+i.val → i.val ≤ 9) ∧
      (2*(whole i.val + 10*i.val) ≤ 28*9+i.val → i.val ≤ 10) := by
    decide +kernel
  exact all ⟨p, by omega⟩

theorem anyPivot (m w : Nat) :
    (45 ≤ w → 2*m+w ≤ 8*19 → m ≤ 53) ∧
    (60 ≤ w → 2*m+w ≤ 9*18 → m ≤ 51) ∧
    (71 ≤ w → 2*m+w ≤ 10*17 → m ≤ 49) := by
  omega

theorem independentPivot (p m w : Nat) :
    (45 ≤ w → p ≤ 7 → 2*m+w+1 ≤ 7*19+p →
      (p = 7 → 8*7+45 ≤ m+8+w) → m ≤ 46) ∧
    (60 ≤ w → p ≤ 9 → 2*m+w+1 ≤ 8*18+p →
      (p = 9 → 9*9+35 ≤ m+9+w) → m ≤ 45) ∧
    (72 ≤ w → p ≤ 10 → 2*m+w+1 ≤ 9*17+p →
      (p = 10 → 10*10+30 ≤ m+10+w) → m ≤ 44) := by
  omega

theorem pairPivot (m x y : Nat) (left : m ≤ x) (right : m ≤ y) :
    (x+y ≤ 8*12 → m ≤ 48) ∧ (x+y ≤ 9*10 → m ≤ 45) ∧
    (x+y ≤ 10*8 → m ≤ 40) := by
  omega

#print axioms lightEight
#print axioms lightNine
#print axioms lightTen
#print axioms independentCounts
#print axioms anyPivot
#print axioms independentPivot
#print axioms pairPivot
end Pivot28
