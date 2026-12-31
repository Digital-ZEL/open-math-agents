import Std

namespace Marked

theorem five (u t : Nat) (h : u ≤ 3) (count : t + 7 = 10 + u)
    (floor : 16 + u ≤ 2*t + 6) : False := by omega

theorem balanced (w : Nat) (floor : 32 ≤ 21 + 2*w) : 6 ≤ w := by omega

theorem total (s : Nat) (lo : 12*6 ≤ s) (hi : s = 10*7) : False := by omega

theorem ordered (x p q r s : Nat) (hp : p ≤ q) (hq : q ≤ r) (hr : r ≤ s)
    (count : x+p+q+r+s = 20) (allB : 16 ≤ p+q+r+s)
    (mixed : 16 ≤ x+p+q+4) :
    x = 4 ∧ p = 4 ∧ q = 4 ∧ r = 4 ∧ s = 4 := by omega

theorem adjacent (w v : Nat) (hw : 16 ≤ 10+w) (hv : 16 ≤ 11+v)
    (disjoint : w+v ≤ 10) : False := by omega

theorem remaining (f b u j a : Nat) (cap : j ≤ 9)
    (cases : (f = 5 ∧ b = 6 ∧ 2 ≤ u ∧ u ≤ 3 ∧ 23+j+u = 34+a) ∨
             (f = 6 ∧ 8 ≤ b ∧ b ≤ 9 ∧ 22+j+2*b = 48+a)) :
    (f = 5 ∧ b = 6 ∧ u = 2 ∧ j = 9 ∧ a = 0) ∨
    (((f = 5 ∧ b = 6 ∧ u = 3) ∨ (f = 6 ∧ b = 9)) ∧
     ((j = 8 ∧ a = 0) ∨ (j = 9 ∧ a = 1))) := by omega

#print axioms five
#print axioms balanced
#print axioms total
#print axioms ordered
#print axioms adjacent
#print axioms remaining
end Marked
