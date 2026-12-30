import Std

/- Arithmetic lemmas for choosing the pivot. The graph decompositions and
   computer searches supplying the hypotheses are separate. -/
namespace PivotChoice

/-- The two residuals count edges inside Z twice and edges leaving Z once.
    The list contains the ambient degrees of vertices in Z. -/
theorem pair (d m n internal left right : Nat) (degrees : List Nat)
    (size : degrees.length + 2*d = 26)
    (cap : ∀ x ∈ degrees, x ≤ d)
    (first : m = internal + left)
    (second : n = internal + right)
    (incidences : degrees.sum = 2*internal + left + right) :
    m+n ≤ (26-2*d)*d ∧
    (m+n = (26-2*d)*d → ∀ x ∈ degrees, x = d) := by
  have bound (xs : List Nat) (h : ∀ x ∈ xs, x ≤ d) :
      xs.sum ≤ xs.length*d ∧ (xs.sum = xs.length*d → ∀ x ∈ xs, x = d) := by
    induction xs with
    | nil => simp
    | cons x xs ih =>
      simp only [List.forall_mem_cons] at h
      have step := ih h.2
      simp only [List.length_cons, List.sum_cons, Nat.add_mul, Nat.one_mul,
        List.forall_mem_cons]
      constructor
      · omega
      · intro eq
        exact ⟨by omega, step.2 (by omega)⟩
  have h := bound degrees cap
  rw [show 26-2*d = degrees.length by omega]
  constructor
  · omega
  · intro eq
    exact h.2 (by omega)

/-- If every pivot in the independent case left at least 37 edges, the
    weight and deficit constraints force all nine nonfull rows to have degree 8. -/
theorem independent (p m w deficit below : Nat)
    (few : p ≤ 8) (large : 37 ≤ m) (weight : 61 ≤ w)
    (sum : 2*m + w + deficit = 144)
    (nonfull : 17-p + below ≤ deficit) :
    p = 8 ∧ m = 37 ∧ w = 61 ∧ deficit = 9 ∧ below = 0 := by
  omega

/-- Nonregular degree eight at the upper endpoint would require equal-sized
    components of order s in the graph of full vertices, with r others. -/
theorem components (s r a b c e : Nat)
    (size : 6 ≤ s) (partition : r*s = 10)
    (one : a+b = s) (two : c+e = s)
    (capacity : 8*(s+10) ≤ 2*(a*b+c*e) + 7*(16-s)) : False := by
  have r1 : r = 1 := by
    have h := Nat.mul_le_mul_left r size
    cases r with
    | zero => simp at partition
    | succ k => omega
  rw [r1, Nat.one_mul] at partition
  have upper (x y : Nat) (h : x+y = 10) : x*y ≤ 25 := by
    have hx : x ≤ 10 := by omega
    have casesX : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨
        x=6 ∨ x=7 ∨ x=8 ∨ x=9 ∨ x=10 := by omega
    rcases casesX with h|h|h|h|h|h|h|h|h|h|h <;> subst x <;> omega
  have := upper a b (by omega)
  have := upper c e (by omega)
  omega

#print axioms pair
#print axioms independent
#print axioms components
end PivotChoice
