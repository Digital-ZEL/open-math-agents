import Std

namespace LocalHalf

theorem smallPair (w : List Nat) (length : w.length = 19) (total : w.sum = 56)
    (positive : ∀ i ∈ w, 1 ≤ i) : ∃ i ∈ w, i = 1 ∨ i = 2 := by
  apply Classical.byContradiction
  intro h
  have lower : ∀ xs : List Nat, (∀ j ∈ xs, 3 ≤ j) → 3 * xs.length ≤ xs.sum := by
    intro xs
    induction xs with
    | nil => simp
    | cons a xs ih =>
      intro hx
      have ha := hx a (by simp)
      have hr := ih (fun j hj => hx j (by simp [hj]))
      simp only [List.length_cons, List.sum_cons]
      omega
  have bound := lower w (by
    intro j hj
    have hp := positive j hj
    have hn : ¬ (j = 1 ∨ j = 2) := fun hjj => h ⟨j, hj, hjj⟩
    omega)
  omega

theorem singleton (c d q p a b : Nat)
    (sides : a + b + d = 42) (ha : 16 ≤ a ∧ a ≤ 18) (hb : 16 ≤ b ∧ b ≤ 18)
    (rows : q + c + d = 41) (cross : p + q = 49)
    (deleted : p + 7 * 16 ≤ 7 * p) (mantel : c ≤ 6) :
    6 ≤ d ∧ d ≤ 10 ∧ 1 ≤ c ∧ 11 ≤ c + d ∧ p = 8 + c + d ∧ 19 ≤ p ∧ p ≤ 24 := by
  omega

theorem spoke (rowDegree a b e cycles h support : Nat)
    (row : rowDegree + a + b = 8) (left : 2 ≤ a) (right : 2 ≤ b)
    (mark : cycles = 1 + e) (window : 16 ≤ cycles ∧ cycles ≤ 18)
    (two : h + 1 = 2) (regular : h + support = 7) :
    rowDegree ≤ 4 ∧ 15 ≤ e ∧ e ≤ 17 ∧ h = 1 ∧ support = 6 := by omega

theorem deficit (d M : Nat) (delta : d = 8) (below : M < d * (14 - d)) :
    M ≤ 47 := by subst d; omega

/- For i < j, bit 28*i+j represents the edge ij. -/
def chosen (h : Nat) : List Nat := (List.range 28).filter fun i => h.testBit i

def induced (g h : Nat) : Nat :=
  ((chosen h).map fun i =>
    ((chosen h).filter fun j => decide (i < j) && g.testBit (28*i+j)).length).sum

def valid (g h : Nat) : Bool :=
  h < 2^28 && (chosen h).length == 14 && induced g h ≤ 14

def Conclusion (g : Nat) : Prop :=
  ∃ h, h < 2^28 ∧ (chosen h).length = 14 ∧ induced g h ≤ 14

theorem verify (L : List (Nat × Nat)) (ok : L.all (fun p => valid p.1 p.2) = true) :
    ∀ p ∈ L, Conclusion p.1 := by
  intro p hp
  have test := List.all_eq_true.mp ok p hp
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at test
  exact ⟨_, test.1.1, test.1.2, test.2⟩

#print axioms smallPair
#print axioms singleton
#print axioms spoke
#print axioms deficit
#print axioms verify
end LocalHalf
