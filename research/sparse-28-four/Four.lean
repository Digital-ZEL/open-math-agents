import Std

namespace Four

/- The surrounding graph counts, catalogue and search are external. -/
theorem placements (r k : Nat) (pos : 1 ≤ r) (ordered : k ≤ r) (disj : r + k ≤ 4)
    (cycle : r = 1 → k = 1) :
    (r = 1 ∧ k = 1) ∨ (r = 2 ∧ k = 0) ∨ (r = 2 ∧ k = 1) ∨ (r = 2 ∧ k = 2) ∨
    (r = 3 ∧ k = 0) ∨ (r = 3 ∧ k = 1) ∨ (r = 4 ∧ k = 0) := by omega

theorem cycle (b c : Nat) (degree : 2*b + c = 32)
    (one : c ≤ 24) (mantel : b ≤ 4) : b = 4 ∧ c = 24 := by omega

theorem accounting (r k z a b e cross : Nat) (deficit : r + k + z = 4)
    (outside : 2*e + a + b + z = 90) (left : a + cross + r = 64)
    (right : b + cross + k = 64) :
    cross = 17 + z + e ∧ a + e = 43 + k ∧ b + e = 43 + r := by omega

theorem sixCheapest (total sixth seventh eighth cross e z : Nat)
    (low : total ≥ 16) (sorted : total ≤ 6 * sixth)
    (tail : sixth ≤ seventh ∧ seventh ≤ eighth)
    (sum : total + seventh + eighth = cross) (id : cross = 17 + z + e) :
    22 ≤ cross ∧ 5 ≤ z + e := by omega

theorem sixPoints (f b : Nat) (size : f ≤ 6)
    (weighted : 2*(28-f) + 2*(6-f) + 2*b ≤ 48) :
    (f = 5 ∧ b = 0 ∧ 2*(28-f) + 2*(6-f) + 2*b = 48) ∨ (f = 6 ∧ b ≤ 2) := by omega

theorem excess (pairs triples quads b : Nat) (n : pairs + triples + quads = 22)
    (hits : 2*pairs + 3*triples + 4*quads + 2*b = 48) :
    triples + 2*quads + 2*b = 4 := by omega

theorem disjoint (t a b c : Nat) (large : 4 ≤ t) (x : t ≤ a + 1)
    (y : t ≤ b + 1) (w : t ≤ c + 1) (budget : a + b + c ≤ 2*t) : False := by omega

#print axioms placements
#print axioms cycle
#print axioms accounting
#print axioms sixCheapest
#print axioms sixPoints
#print axioms excess
#print axioms disjoint

/- Each entry is an adjacency mask in the original search labeling. -/
def labels := List.range 28
def weight (m : Nat) : Nat := (labels.filter fun i => m.testBit i).length

def graphOK (g : List Nat) : Bool :=
  g.length == 28 && (g.map weight).sum == 248 &&
  labels.all fun i =>
    let a := g[i]?.getD 0
    a < 2^28 && weight a ≤ 9 && !(a.testBit i) &&
    labels.all fun j =>
      let b := g[j]?.getD 0
      i == j || ((a.testBit j == b.testBit i) && (a.testBit j == ((a &&& b) == 0)))

def cost (g : List Nat) (h : Nat) : Nat :=
  ((labels.filter fun i => h.testBit i).map fun i =>
    ((labels.filter fun j => decide (i < j) && h.testBit j && (g[i]?.getD 0).testBit j).length)).sum

def halfOK (g : List Nat) (h : Nat) : Bool :=
  h < 2^28 && weight h == 14 && cost g h == 14 &&
    [26, 27].any (fun i => h.testBit i && ((g[i]?.getD 0 &&& h) == 0))

theorem certify (g : List Nat) (h : Nat) (ok : graphOK g && halfOK g h) :
    graphOK g = true ∧ ∃ s, s < 2^28 ∧ weight s = 14 ∧ cost g s ≤ 15 := by
  simp only [halfOK, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ok
  refine ⟨ok.1, h, ok.2.1.1.1, ok.2.1.1.2, ?_⟩
  have hcost := ok.2.1.2
  omega
#print axioms certify
end Four
