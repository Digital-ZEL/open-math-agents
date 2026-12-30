import Std

/- Graph reductions and enumerations are external. All parameters count
   vertices, degree deficits, incidences or edges in the marked-edge proof. -/
namespace Ten

theorem sideFloor (f : Nat) (h : 15*16 + 2*f ≤ 130 + 15*f) : 9 ≤ f := by omega

theorem adjacent (x y : Nat) (h : x ≤ y) (cap : x+y ≤ 80) : x ≤ 40 := by omega

theorem neighbor (w : Nat) (need : 72 ≤ w) (small : w ≤ 10*7) : False := by omega

theorem mixed (p m w E : Nat) (positive : 1 ≤ p) (size : p ≤ 10)
    (low : 72 ≤ w) (cap : 2*m+w+1 ≤ 9*17+p) (count : E = m+10+w)
    (endpoint : p = 10 → 130 ≤ E) : m ≤ 44 := by omega

theorem mixedDeficit (p m w E z : Nat) (size : p ≤ 10) (low : 72 ≤ w)
    (count : E = m+10+w) (cap : 2*E+z ≤ 28*9+p) : z+2*m ≤ 98 := by omega

theorem cross (c w q f : Nat) (lower : 28 ≤ c) (cap : c+w ≤ 72)
    (weight : 72 ≤ 8+c+w) (owners : c+q ≤ 64+min 8 (9-f)) :
    w ≤ 44 ∧ 72 ≤ c+w+8 ∧ q ≤ w+min 8 (9-f) := by omega

theorem forbidden (c q F : Nat) (w : 71 ≤ 9+c+q) (pairs : c+F = 81) :
    F ≤ 19+q := by omega

#print axioms sideFloor
#print axioms adjacent
#print axioms neighbor
#print axioms mixed
#print axioms mixedDeficit
#print axioms cross
#print axioms forbidden
end Ten
