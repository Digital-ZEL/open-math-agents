import Std

namespace Eight

theorem outside (cross hits e : Nat) (residual : hits + e = 48)
    (side : 7 + cross + hits = 56) :
    cross = 1 + e ∧ (19 ≤ cross → 18 ≤ e) := by omega

theorem column (support missing cross : Nat) (side : missing + cross = 7)
    (regular : 1 + support + cross = 8) : support = missing := by omega

theorem fees (k target tail other : Nat)
    (positive : 0 < k) (cost : target ≤ k * tail)
    (bound : other ≥ (7-k) * tail) :
    target + (7-k) * ((target + k - 1) / k) ≤ target + other := by
  have small : (target + k - 1) / k ≤ tail := by
    apply Nat.le_of_lt_succ
    apply (Nat.div_lt_iff_lt_mul positive).mpr
    rw [Nat.succ_mul, Nat.mul_comm tail]
    omega
  exact Nat.add_le_add_left (Nat.le_trans (Nat.mul_le_mul_left _ small) bound) _

/- Remove a specified column and apply the cheapest-fee argument to six. -/
theorem projection (k target tail total selected other : Nat)
    (positive : 0 < k) (cost : target ≤ k * tail)
    (bound : other ≥ (6-k) * tail)
    (accounted : selected + target + other ≤ total) :
    selected + target + (6-k) * ((target + k - 1) / k) ≤ total := by
  have small : (target + k - 1) / k ≤ tail := by
    apply Nat.le_of_lt_succ
    apply (Nat.div_lt_iff_lt_mul positive).mpr
    rw [Nat.succ_mul, Nat.mul_comm tail]
    omega
  exact Nat.le_trans (Nat.add_le_add_left
    (Nat.le_trans (Nat.mul_le_mul_left _ small) bound) _) accounted

theorem variance (total squares : Nat) (counter : 8 * 16 ≤ total)
    (upper : total ≤ 8 * 18) (identity : total = 109 + squares) :
    19 ≤ squares ∧ squares ≤ 35 := by omega

theorem shortfall (hits : Nat) (required : hits = 29)
    (forced : hits ≤ 7 * 4) : False := by omega

/- For i < j, bit 28*i+j of g is the edge indicator. -/
def edge (g i j : Nat) : Bool :=
  if i < j then g.testBit (28*i+j) else decide (j < i) && g.testBit (28*j+i)

def induced (g : Nat) (vs : List Nat) : Nat :=
  (vs.map fun i => (vs.filter fun j => decide (i < j) && g.testBit (28*i+j)).length).sum

def outsideCount (g x y : Nat) : Nat :=
  induced g ((List.range 28).filter fun v => !(edge g x v || edge g y v))

def chosen (h : Nat) : List Nat := (List.range 28).filter fun i => h.testBit i

def uniqueRow (g i : Nat) : Bool :=
  (List.range 28).all fun j =>
    i == j || (List.range 28).any fun k => edge g i k != edge g j k

def preferred (g x y : Nat) : Bool := uniqueRow g x && uniqueRow g y

def isolated (g h i : Nat) : Bool :=
  h.testBit i && (chosen h).all fun v => !(edge g i v)

/- Either the marked edge loses the comparison or h isolates one endpoint. -/
def alternative (g x y h : Nat) : Bool :=
  let a := outsideCount g 26 27
  let b := outsideCount g x y
  decide (a < b) || (a == b && !(preferred g 26 27) && preferred g x y) ||
    isolated g h 26 || isolated g h 27

def valid (g x y h : Nat) : Bool :=
  x < y && y < 28 && edge g 26 27 && edge g x y &&
  alternative g x y h &&
  h < 2^28 && (chosen h).length == 14 && induced g (chosen h) ≤ 15

def Conclusion (g : Nat) : Prop :=
  ∃ x y h, x < y ∧ y < 28 ∧ edge g 26 27 = true ∧ edge g x y = true ∧
    alternative g x y h = true ∧ h < 2^28 ∧ (chosen h).length = 14 ∧
    induced g (chosen h) ≤ 15

theorem verify (L : List (Nat × Nat × Nat × Nat))
    (ok : L.all (fun p => valid p.1 p.2.1 p.2.2.1 p.2.2.2) = true) :
    ∀ p ∈ L, Conclusion p.1 := by
  intro p h
  have test := List.all_eq_true.mp ok p h
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at test
  obtain ⟨⟨⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩,f⟩,u⟩,v⟩ := test
  exact ⟨_, _, _, a,b,c,d,e,f,u,v⟩

#print axioms outside
#print axioms column
#print axioms fees
#print axioms projection
#print axioms variance
#print axioms shortfall
#print axioms verify
end Eight
