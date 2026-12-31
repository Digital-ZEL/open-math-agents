import Std

namespace Deficit

/- Numerical consequences. The counting arguments supplying these hypotheses are external. -/
theorem fullPivot (edges t s m hits : Nat)
    (tot : edges + t = 112) (removed : m + 64 = edges + s)
    (weight : hits + s = 56) (enough : 49 ≤ hits) (minimum : 47 ≤ m) :
    m + t = 48 + s ∧ t ≤ s + 1 ∧ s ≤ 7 ∧ t ≤ 8 := by omega

theorem reduce (f t b : Nat)
    (nf : f ≤ 2*t) (cap : t ≤ 8) (pos : 1 ≤ t)
    (cut : (28-f)*(t-1) + 2*b ≤ 14*t)
    (twelve : f = 12 → 3 ≤ b)
    (thirteen : f = 13 → 8 ≤ b)
    (more : f ≥ 14 → 16 ≤ b) : t ≤ 2 := by
  have h : t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 ∨ t = 7 ∨ t = 8 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [Nat.reduceSub] at cut <;> omega

theorem firstFive (edges : Nat) (mantel : edges ≤ 6) (allFour : 5*4 ≤ 3*edges) :
    False := by omega

theorem tenFees (cross low : Nat) (four : 12 ≤ low) (rest : low + 14*4 ≤ cross) :
    68 ≤ cross := by omega

theorem reduce46 (f t b cross : Nat)
    (nf : f ≤ 2*t) (cap : t ≤ 9)
    (sum : cross + 2*b + 2*t = 8*f)
    (cut : (28-f)*(t-2) + 2*b + 2*(2*t-f) ≤ 14*t)
    (ten : f = 10 → b = 0 → 68 ≤ cross)
    (eleven : f = 11 → b ≤ 3 → 79 ≤ cross)
    (twelveFloor : f = 12 → 6 ≤ b)
    (twelve : f = 12 → b ≤ 7 → 78 ≤ cross)
    (thirteen : f = 13 → 11 ≤ b)
    (more : f ≥ 14 → 16 ≤ b)
    (fifteen : f ≥ 15 → 19 ≤ b)
    (sixteen : f ≥ 16 → 22 ≤ b)
    (seventeen : f ≥ 17 → 25 ≤ b)
    (eighteen : f ≥ 18 → 31 ≤ b) : t ≤ 6 := by
  by_cases ok : t ≤ 6
  · exact ok
  have h : t = 7 ∨ t = 8 ∨ t = 9 := by omega
  rcases h with rfl | rfl | rfl <;> simp only [Nat.reduceSub] at cut <;> omega

theorem two (f b cross : Nat) (size : f ≤ 4) (cover : 28-f ≤ cross)
    (degree : cross + 2*b + 4 = 8*f) : f = 4 ∧ b ≤ 2 := by omega

/- Singles use one incidence, pairs two, triples three.
A pair of internal edges accounts for at most one length-two path. -/
theorem overlaps (b singles pairs triples : Nat)
    (order : singles + pairs + triples = 24)
    (total : singles + 2*pairs + 3*triples + 2*b = 28)
    (internal : b ≤ 2) (noEdges : b = 0 → pairs + 3*triples ≥ 6)
    (oneEdge : b = 1 → pairs + 3*triples ≥ 5)
    (twoEdges : b = 2 → pairs + 3*triples ≥ 3) :
    b = 0 ∧ triples = 2 ∧ pairs = 0 := by omega

theorem tripleOverlap (first second : Nat) (a : first < 16) (b : second < 16)
    (p : first = 7 ∨ first = 11 ∨ first = 13 ∨ first = 14)
    (q : second = 7 ∨ second = 11 ∨ second = 13 ∨ second = 14) :
    (first &&& second) ≥ 3 ∧ (first &&& second) ≠ 4 ∧ (first &&& second) ≠ 8 := by
  rcases p with rfl | rfl | rfl | rfl <;> rcases q with rfl | rfl | rfl | rfl <;> decide

theorem adjacent (h q b : Nat) (cut : h + 2*q = 84) (outside : b = 14 + q)
    (average : 91*16 ≤ 91*q + 13*h + b) : 6 ≤ q := by omega

theorem nonadjacent (c q : Nat) (lo : 1 ≤ c) (hi : c ≤ 7)
    (avg : 16*(12+c)*(11+c) ≤ q*(12+c)*(11+c) + c*(11+c)*(98-8*c-2*q) +
        c*(c-1)*(8*c+q-1))
    (cap : 8*c+2*q ≤ 98) : 17 ≤ 6*c+q := by
  have h : c = 1 ∨ c = 2 ∨ 3 ≤ c := by omega
  rcases h with rfl | rfl | h
  · simp at avg
    omega
  · simp at avg
    omega
  · omega

theorem identity (e cross a b delta : Nat) (load : 2*e + a + b = 96)
    (left : a + cross + delta = 49)
    (right : b + cross + 2 = 49 + delta) :
    e = cross ∧ a + e + delta = 49 ∧ b + e = 47 + delta := by omega

theorem nineIdentity (e cross a b delta : Nat) (load : 2*e + a + b = 90)
    (left : a + cross + delta = 64)
    (right : b + cross + 2 = 64 + delta) :
    cross = 18 + e ∧ a + e + delta = 46 ∧ b + e = 44 + delta := by omega

theorem nineCheapest (low sixth seventh eighth cross e : Nat)
    (six : low ≥ 16) (sorted : low ≤ 6 * sixth)
    (tail : sixth ≤ seventh ∧ seventh ≤ eighth)
    (sum : low + seventh + eighth = cross) (id : cross = 18 + e) :
    4 ≤ e := by omega

theorem prefixBudget (forbidden support possible deficit : Nat)
    (regular : forbidden = support + deficit) (cap : support ≤ possible) :
    forbidden - possible ≤ deficit := by omega

#print axioms fullPivot
#print axioms reduce
#print axioms firstFive
#print axioms tenFees
#print axioms reduce46
#print axioms nineIdentity
#print axioms nineCheapest
#print axioms two
#print axioms overlaps
#print axioms tripleOverlap
#print axioms adjacent
#print axioms nonadjacent
#print axioms identity
#print axioms prefixBudget
/- For i < j, bit 28*i+j represents the edge ij. -/
def chosen (h : Nat) : List Nat := (List.range 28).filter fun i => h.testBit i

def induced (g h : Nat) : Nat :=
  ((chosen h).map fun i =>
    ((chosen h).filter fun j => decide (i < j) && g.testBit (28*i+j)).length).sum

def valid (g h : Nat) : Bool :=
  h < 2^28 && (chosen h).length == 14 && induced g h ≤ 13

def Conclusion (g : Nat) : Prop :=
  ∃ h, h < 2^28 ∧ (chosen h).length = 14 ∧ induced g h ≤ 13

theorem verify (L : List (Nat × Nat)) (ok : L.all (fun p => valid p.1 p.2) = true) :
    ∀ p ∈ L, Conclusion p.1 := by
  intro p hp
  have test := List.all_eq_true.mp ok p hp
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at test
  exact ⟨_, test.1.1, test.1.2, test.2⟩

#print axioms verify
end Deficit
