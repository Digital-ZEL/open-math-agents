import Std

namespace Regular

/- Numeric consequences of the counting identities in the text. -/
theorem maximumCycles (largest total squares : Nat)
    (bound : total ≤ 9 * largest) (count : total = 216 + squares) :
    24 ≤ largest := by omega

theorem outside (cross hits e : Nat) (residual : hits + e = 45)
    (side : 8 + cross + hits = 72) :
    cross = 19 + e ∧ (24 ≤ cross → 5 ≤ e) := by omega

theorem column (support missing cross : Nat) (side : missing + cross = 8)
    (regular : 1 + support + cross = 9) : support = missing := by omega

theorem cheapest (k target tail other : Nat)
    (positive : 0 < k) (cost : target ≤ k * tail)
    (bound : other ≥ (8-k) * tail) :
    target + (8-k) * ((target + k - 1) / k) ≤ target + other := by
  have small : (target + k - 1) / k ≤ tail := by
    apply Nat.le_of_lt_succ
    apply (Nat.div_lt_iff_lt_mul positive).mpr
    rw [Nat.succ_mul, Nat.mul_comm tail]
    omega
  exact Nat.add_le_add_left (Nat.le_trans (Nat.mul_le_mul_left _ small) bound) _

theorem residualTriples (cross inner : Nat) (edges : cross + inner = 45)
    (triples : 56 * 16 ≤ 21 * cross + 6 * inner) : inner ≤ 3 := by omega

theorem fewLight (fees rest inner : Nat) (edges : fees + rest + inner = 45)
    (heavy : 5 * 6 ≤ rest) : fees + inner < 16 := by omega

theorem fourLight (fees rest inner : Nat) (edges : fees + rest + inner = 45)
    (heavy : 4 * 6 ≤ rest) : 3 * fees + 2 * inner < 4 * 16 := by omega

theorem manyLight (edges missing : Nat) (pairs : edges + missing = 10)
    (sparse : edges ≤ 3) (mantel : missing ≤ 6) : False := by omega

/- For i < j, bit 28*i+j of g is the edge indicator. -/
def edge (g i j : Nat) : Bool :=
  if i < j then g.testBit (28*i+j) else decide (j < i) && g.testBit (28*j+i)

def induced (g : Nat) (vs : List Nat) : Nat :=
  (vs.map fun i => (vs.filter fun j => decide (i < j) && g.testBit (28*i+j)).length).sum

def outsideCount (g x y : Nat) : Nat :=
  induced g ((List.range 28).filter fun v => !(edge g x v || edge g y v))

def chosen (h : Nat) : List Nat := (List.range 28).filter fun i => h.testBit i

def valid (g x y h : Nat) : Bool :=
  x < y && y < 28 && edge g 26 27 && edge g x y &&
  outsideCount g 26 27 < outsideCount g x y &&
  h < 2^28 && (chosen h).length == 14 && induced g (chosen h) ≤ 14

def Conclusion (g : Nat) : Prop :=
  (∃ x y, x < y ∧ y < 28 ∧ edge g 26 27 = true ∧ edge g x y = true ∧
    outsideCount g 26 27 < outsideCount g x y) ∧
  (∃ h, h < 2^28 ∧ (chosen h).length = 14 ∧ induced g (chosen h) ≤ 14)

theorem verify (L : List (Nat × Nat × Nat × Nat))
    (ok : L.all (fun p => valid p.1 p.2.1 p.2.2.1 p.2.2.2) = true) :
    ∀ p ∈ L, Conclusion p.1 := by
  intro p h
  have test := List.all_eq_true.mp ok p h
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at test
  obtain ⟨⟨⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩,f⟩,u⟩,v⟩ := test
  exact ⟨⟨_, _, a,b,c,d,e⟩, ⟨_,f,u,v⟩⟩

#print axioms maximumCycles
#print axioms outside
#print axioms column
#print axioms cheapest
#print axioms residualTriples
#print axioms fewLight
#print axioms fourLight
#print axioms manyLight
#print axioms verify
end Regular
