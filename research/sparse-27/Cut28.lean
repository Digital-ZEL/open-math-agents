import Std

/- Arithmetic part of the order-28 cut argument. Each counting inequality
   is a hypothesis. The graph deductions and the catalogue are external. -/
namespace Cut28

theorem restore (loss first second boundary : Nat)
    (old : loss ≤ 19) (cap : boundary ≤ 23)
    (orient : first + second = 2*loss + boundary) :
    first ≤ 30 ∨ second ≤ 30 := by
  omega

theorem doubleHit (defect singles doubles : Nat)
    (small : defect ≤ 3) (paths : singles + 2*doubles + defect = 42)
    (outside : singles + doubles ≤ 20) :
    2 ≤ defect ∧ singles ≤ 1 := by
  omega

theorem lowerFloors (a b c : Nat)
    (thirteen : 15*16 + 2*a ≤ 13*7 + 15*a)
    (twelve : 16*a + 2*b ≤ 12*7 + 16*b)
    (eleven : 17*b + 2*c ≤ 11*7 + 17*c) :
    12 ≤ a ∧ 8 ≤ b ∧ 4 ≤ c := by
  omega

theorem upperFloors (a b c d : Nat)
    (fifteen : 15*16 ≤ 13*a) (sixteen : 16*a ≤ 14*b)
    (seventeen : 17*b ≤ 15*c) (eighteen : 18*c ≤ 16*d) :
    19 ≤ a ∧ 22 ≤ b ∧ 25 ≤ c ∧ 29 ≤ d := by
  omega

theorem noncubic (vertices edges count : Nat)
    (degree : 2*edges + count ≤ 3*vertices) :
    (vertices = 17 → 25 ≤ edges → count ≤ 1) ∧
    (vertices = 16 → 22 ≤ edges → count ≤ 4) := by
  omega

theorem neighbors (r c hits other : Nat)
    (positive : 1 ≤ r) (degree : c + r ≤ 7) (split : c = hits + other)
    (half : 16 + min hits 3 ≤ 13 + c) (flip : r ≤ other) :
    (2 ≤ r → 3 ≤ other) ∧ (other ≤ 1 → r = 1 ∧ c = 6 ∧ hits = 5) := by
  omega

theorem rotation (degree : Nat) (bound : degree ≤ 3)
    (newDegree : 2 + 1 ≤ degree) : degree = 3 := by
  omega

theorem components (stars pairs isolated : Nat)
    (edges : 3*stars + pairs = 8)
    (vertices : 4*stars + 2*pairs + isolated = 12) :
    stars = 2 ∧ pairs = 2 ∧ isolated = 0 := by
  omega

theorem last (cross : Nat) (hits : 3 + 1 + 2 ≤ cross)
    (cap : cross + 2 ≤ 7) : False := by
  omega

#print axioms restore
#print axioms doubleHit
#print axioms lowerFloors
#print axioms upperFloors
#print axioms noncubic
#print axioms neighbors
#print axioms rotation
#print axioms components
#print axioms last
end Cut28
