import Std

/- For i < j, bit n*i+j of g records the edge {i,j}. The subset h uses
   bit i for vertex i. Count each selected pair directly by testing its bit. -/
namespace HalfCertificate

def vertices (n h : Nat) : List Nat :=
  (List.range n).filter (fun i => h.testBit i)

def induced (n g h : Nat) : Nat :=
  let vs := vertices n h
  (vs.map fun i => (vs.filter fun j => decide (i < j) && g.testBit (n*i+j)).length).sum

def sparse (n g h : Nat) : Bool :=
  h < 2^n && (vertices n h).length == n/2 && 50 * induced n g h ≤ n*n

def HasHalf (n g : Nat) : Prop :=
  ∃ h : Nat, h < 2^n ∧ (vertices n h).length = n/2 ∧ 50 * induced n g h ≤ n*n

theorem certify (n : Nat) (xs : List (Nat × Nat))
    (checked : xs.all (fun p => sparse n p.1 p.2) = true) :
    ∀ p ∈ xs, HasHalf n p.1 := by
  intro p hp
  have this := List.all_eq_true.mp checked p hp
  simp [sparse] at this
  exact ⟨p.2, this.1.1, this.1.2, this.2⟩

#print axioms certify
end HalfCertificate
