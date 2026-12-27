import OMAStatements.S_oeis_a327035

-- OEIS A327035, David Nacin. Proposed statement by @zhaoyuqi788, PR 331001.

/- A block characterization inspired by OEIS A327035. Positions are
   distinct even when the values tie. No positivity hypothesis is needed. -/
namespace FourTerms

def block (u : ℕ → ℕ) (n : ℕ) : ℕ :=
  if n % 3 = 2 then u (n/3) else u (n/3+1)

/-- The least sum over the six pairs of distinct positions. -/
def leastPair (a b c d : ℕ) : ℕ :=
  min (min (a+b) (c+d)) (min (min (a+c) (a+d)) (min (b+c) (b+d)))

def rule (a b c d : ℕ) : Prop :=
  max (max a b) (max c d) = leastPair a b c d

def allWindows (v : ℕ → ℕ) : Prop :=
  ∀ n, rule (v n) (v (n+1)) (v (n+2)) (v (n+3))

lemma triple (u : ℕ → ℕ) (k : ℕ) :
    block u (3*k) = u (k+1) ∧ block u (3*k+1) = u (k+1) ∧
    block u (3*k+2) = u k := by
  unfold block
  rw [show 3*k%3=0 by omega,show (3*k+1)%3=1 by omega,show (3*k+2)%3=2 by omega,
      show 3*k/3=k by omega,show (3*k+1)/3=k by omega,show (3*k+2)/3=k by omega]
  simp

lemma three_windows (x y z : ℕ) (a : x ≤ y) (b : y ≤ z) :
    (rule y y x z ↔ z = x+y) ∧
    (rule y x z z ↔ z = x+y) ∧
    (rule x z z y ↔ z = x+y) := by
  unfold rule leastPair
  have h1 : min (y+y) (x+z) ≥ x+y := by omega
  have h2 : min (x+z) (z+y) ≥ x+y := by omega
  constructor
  · rw [max_self, max_eq_right (by omega : x ≤ z), max_eq_right b,
        min_eq_left (by omega : y+x ≤ y+z), min_self,
        min_eq_right (by omega : y+x ≤ min (y+y) (x+z))]
    omega
  constructor
  · rw [max_eq_left a, max_self, max_eq_right b,
        min_eq_left (by omega : y+x ≤ z+z), min_self, min_self,
        min_eq_left (by omega : y+x ≤ min (y+z) (x+z))]
    omega
  · rw [max_eq_right (by omega : x ≤ z),max_eq_left b,max_self,
        min_eq_right (by omega : x+y ≤ x+z),
        min_eq_left (by omega : x+y ≤ min (z+z) (z+y)),min_eq_right h2]

theorem characterize (u : ℕ → ℕ) (hu : Monotone u) :
    allWindows (block u) ↔ ∀ k, u (k+2) = u k + u (k+1) := by
  have cases3 (k : ℕ) := three_windows (u k) (u (k+1)) (u (k+2))
    (hu (by omega)) (hu (by omega))
  constructor
  · intro hw k
    have t := hw (3*k)
    rw [(triple u k).1, (triple u k).2.1, (triple u k).2.2,
        show 3*k+3=3*(k+1) by omega, (triple u (k+1)).1] at t
    exact (cases3 k).1.mp t
  intro h n
  let k := n/3
  obtain ⟨t0,t1,t2⟩ := triple u k
  obtain ⟨t3,t4,t5⟩ := triple u (k+1)
  rw [show 3*(k+1)=3*k+3 by omega] at t3 t4 t5
  have hn : n=3*k ∨ n=3*k+1 ∨ n=3*k+2 := by dsimp [k]; omega
  rcases hn with e|e|e
  · rw [e,t0,t1,t2,t3]
    exact (cases3 k).1.mpr (h k)
  · rw [e,t1,t2,t3,t4]
    exact (cases3 k).2.1.mpr (h k)
  · rw [e,t2,t3,t4,t5]
    exact (cases3 k).2.2.mpr (h k)

/-- The formula in the catalog, including its separately specified prefix. -/
def a (n : ℕ) : ℕ :=
  if n < 3 then [1, 1, 0][n]!
  else if n % 3 = 0 then Nat.fib (n / 3 + 1)
  else if n % 3 = 1 then Nat.fib (n / 3 + 1)
  else Nat.fib (n / 3)

lemma agree : a = block Nat.fib := by
  funext n
  by_cases h : n < 3
  · have e : n = 0 ∨ n = 1 ∨ n = 2 := by omega
    rcases e with rfl|rfl|rfl <;> decide
  unfold a block
  rw [if_neg h]
  split_ifs <;> first | rfl | omega

theorem sequence :
    (∀ n, ∃ k, a n = Nat.fib k) ∧ (∀ B, ∃ n, B < a n) ∧ allWindows a := by
  rw [agree]
  refine ⟨?_,?_,(characterize _ Nat.fib_mono).mpr (fun _ => Nat.fib_add_two)⟩
  · intro n
    unfold block
    split <;> exact ⟨_,rfl⟩
  · intro B
    refine ⟨3*(B+5)+2,?_⟩
    rw [(triple Nat.fib (B+5)).2.2]
    exact lt_of_lt_of_le (by omega : B < B+5) (Nat.le_fib_self (by omega))
end FourTerms


/- Compatibility with the proposed A327035 formulation in PR 331001
   by @zhaoyuqi788, revision 493ddaec724f4dc3bfea9987c4388821d9ddebef.
   This is a separate target from the merged nonnegativity statement. -/
namespace FourTerms
theorem permutation :
    (∀ n : ℕ, ∃ i : ℕ, a n = Nat.fib i) ∧
    (∀ b : ℕ, ∃ n : ℕ, b < a n) ∧
    (∀ n : ℕ, ∃ p q r s : ℕ,
      [a n, a (n + 1), a (n + 2), a (n + 3)].Perm [p, q, r, s] ∧
      p ≤ q ∧ q ≤ r ∧ r ≤ s ∧ s = p + q) := by
  refine ⟨sequence.1,sequence.2.1,?_⟩
  rw [agree]
  intro n
  let k := n/3
  obtain ⟨t0,t1,t2⟩ := triple Nat.fib k
  obtain ⟨t3,t4,t5⟩ := triple Nat.fib (k+1)
  rw [show 3*(k+1)=3*k+3 by omega] at t3 t4 t5
  have hn : n=3*k ∨ n=3*k+1 ∨ n=3*k+2 := by dsimp [k]; omega
  let x := Nat.fib k
  let y := Nat.fib (k+1)
  let z := Nat.fib (k+2)
  have a1 : x ≤ y := Nat.fib_le_fib_succ
  have a2 : y ≤ z := Nat.fib_le_fib_succ
  have a3 : z = x+y := Nat.fib_add_two
  rcases hn with h|h|h
  · rw [h,t0,t1,t2,t3]
    refine ⟨x,y,y,z,?_,a1,le_rfl,a2,a3⟩
    exact (List.Perm.cons y (.swap x y [z])).trans (.swap x y [y,z])
  · rw [h,t1,t2,t3,t4]
    exact ⟨x,y,z,z,.swap x y [z,z],a1,a2,le_rfl,a3⟩
  · rw [h,t2,t3,t4,t5]
    refine ⟨x,y,z,z,?_,a1,a2,le_rfl,a3⟩
    exact .cons x ((List.Perm.cons z (.swap y z [])).trans (.swap y z [z]))
end FourTerms

theorem OMA.solution : type_of% @OMA.S_oeis_a327035.main := FourTerms.permutation
