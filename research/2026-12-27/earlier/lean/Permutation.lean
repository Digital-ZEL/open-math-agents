import FourTerms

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
