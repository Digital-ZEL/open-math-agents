import Std

namespace Marked

/- The counting list may use any order. The hypothesis on the center z
   is maximum degree. Vertices adjacent to z have no common neighbor with z. -/
variable {V : Type} (adj : V → V → Bool)

def degree (vertices : List V) (v : V) : Nat :=
  vertices.countP (adj v)

theorem disjointDegrees (xs : List V) (u v : V)
    (disjoint : ∀ x, adj u x = true → adj v x = false) :
    degree adj xs u + degree adj xs v ≤ xs.length := by
  unfold degree
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := disjoint x
    cases hu : adj u x <;> cases hv : adj v x <;>
      simp_all <;> omega

def bipartiteDegree (xs : List V) (z u : V) : Nat :=
  if adj z u then xs.length - degree adj xs z else degree adj xs z

theorem domination (xs : List V) (z u : V)
    (triangleFree : ∀ a b c, adj a b = true → adj a c = true → adj b c = false)
    (maximum : ∀ v, degree adj xs v ≤ degree adj xs z) :
    degree adj xs u ≤ bipartiteDegree adj xs z u := by
  unfold bipartiteDegree
  split
  · rename_i edge
    have h := disjointDegrees adj xs z u (fun c => triangleFree z u c edge)
    omega
  · exact maximum u

def score (w d : V → Nat) (vs : List V) : Nat :=
  (vs.map fun v => w v * d v).sum

theorem weightedMantel (xs : List V) (z : V) (w : V → Nat)
    (triangleFree : ∀ a b c, adj a b = true → adj a c = true → adj b c = false)
    (maximum : ∀ v, degree adj xs v ≤ degree adj xs z) :
    score w (degree adj xs) xs ≤ score w (bipartiteDegree adj xs z) xs := by
  suffices ∀ ys : List V, score w (degree adj xs) ys ≤ score w (bipartiteDegree adj xs z) ys from this xs
  intro ys
  induction ys with
  | nil => simp [score]
  | cons u ys ih =>
    simp only [score, List.map_cons, List.sum_cons] at *
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (domination adj xs z u triangleFree maximum)) ih

/- Among f deficient vertices, b lose two and c lose three.
   The smaller part has size s and weight t. The larger has size s + gap. -/
theorem excess (f b c s t gap W p : Nat)
    (mass : f+b+2*c=8) (counts : b+c ≤ f)
    (parts : f=2*s+gap)
    (first : t ≤ 3*s) (second : t ≤ 2*s+c) (third : t ≤ s+b+2*c)
    (bound : 64 ≤ W+2*b+6*c+8*s+gap*t) (order : p+f=28) :
    p+12 ≤ W := by
  have cases : gap=0 ∨ gap=1 ∨ gap=2 ∨ gap=3 ∨ gap=4 ∨ gap=5 ∨ gap=6 ∨ gap=7 ∨ gap=8 := by omega
  rcases cases with h|h|h|h|h|h|h|h|h <;> subst gap <;> omega

theorem smallFloors (a b c : Nat) (last : 300 ≤ 13*a+125)
    (middle : 16*14 ≤ 14*b+116) (first : 17*8 ≤ 15*c+107) :
    14 ≤ a ∧ 8 ≤ b ∧ 2 ≤ c := by omega

theorem heavyRows (p W j h a : Nat)
    (excess : p+12 ≤ W) (eqn : W+a=p+j+h)
    (indep : j ≤ 10) (part : h ≤ j)
    (neighbors : 0<h → 6 ≤ a) (order : 20 ≤ p) :
    8 ≤ h ∧ h ≤ 10 ∧ 12+a ≤ p := by omega

theorem fourOthers (h l e : Nat)
    (count : h+l=12) (heavy : 8 ≤ h)
    (simple : 2*e + l ≤ l*l) (floor : 8 ≤ e) : False := by
  have hl : l ≤ 4 := by omega
  have mul := Nat.mul_le_mul_right l hl
  omega

theorem markedTotals (r k e a b c : Nat)
    (mark : (r=3 ∧ k=1) ∨ (r=2 ∧ k=2))
    (rows : 2*e+a+b+2=90) (left : a+c+r=64) (right : b+c+k=64) :
    c=18+e ∧ a+e=42+k ∧ b+e=42+r ∧ r+k=4 := by omega

theorem forcedColumn (k row load : Nat)
    (touch : row ≤ load) (larger : k < row) : ¬load ≤ k := by omega

theorem pairedCount (oriented fixed pairs : Nat)
    (total : oriented=2*pairs+fixed) :
    (oriented+fixed)/2 = pairs+fixed := by omega

theorem target122 (u v z : Nat)
    (lower : 4 ≤ u+v) (outside : u+v+z=8) :
    86 ≤ 41+u+(41+v) ∧ z ≤ 4 := by omega

theorem highCases (r k z : Nat) (high : 6 ≤ r) (mass : r+k+z=8) :
    z ≤ 2 ∧ (10*r+k=80 ∨ 10*r+k=71 ∨ 10*r+k=70 ∨
             10*r+k=62 ∨ 10*r+k=61 ∨ 10*r+k=60) := by
  have hr : r=6 ∨ r=7 ∨ r=8 := by omega
  have hk : k=0 ∨ k=1 ∨ k=2 := by omega
  rcases hr with hr|hr|hr <;> rcases hk with hk|hk|hk <;> omega

theorem highTotals (r k z e a b c : Nat)
    (mass : r+k+z=8) (rows : 2*e+a+b+z=90)
    (left : a+c+r=64) (right : b+c+k=64) (cross : 22 ≤ c) :
    c=15+z+e ∧ 7 ≤ e+z ∧ a+e=41+k ∧ b+e=41+r := by omega

theorem supportCost (s j : Nat) (positive : 1 ≤ s) (part : j ≤ s)
    (weight : s=1 → j=0) : j ≤ 2*(s-1) := by omega

theorem largeCuts (f j b h : Nat) (rows : 6 ≤ f ∧ f ≤ 8)
    (singles : 2*f ≤ j+8 ∧ j ≤ f)
    (incidences : 8*j+72+4*b ≤ 20*f+h)
    (twice : h ≤ 2*b) (inside : 4*h ≤ 4*b+j*j) :
    b+12 ≤ 3*f := by
  have cases : j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 := by omega
  rcases cases with hj|hj|hj|hj|hj <;> subst j <;> omega

#print axioms highCases
#print axioms highTotals
#print axioms supportCost
#print axioms largeCuts
#print axioms disjointDegrees
#print axioms domination
#print axioms weightedMantel
#print axioms excess
#print axioms smallFloors
#print axioms heavyRows
#print axioms fourOthers
#print axioms markedTotals
#print axioms forcedColumn
#print axioms pairedCount
#print axioms target122
end Marked
