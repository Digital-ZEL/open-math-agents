import Std
namespace StarCut

-- A scaled geometric sum and its next term.
def mass : Nat → Nat
| 0 => 0
| n+1 => 7 * mass n + 2 * 5^n

theorem step (n : Nat) :
    mass (n+3) + 5^(n+3) = 7^(n+3) ∧
    343 * 5^(n+3) ≤ 125 * 7^(n+3) ∧
    1029 * mass (n+3) ≤ 218 * ((n+3)*7^(n+3)) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n.succ + 3 = (n+3)+1 by omega, mass, Nat.pow_succ 5 (n+3), Nat.pow_succ 7 (n+3),
        Nat.add_mul (n+3) 1, Nat.one_mul, ← Nat.mul_assoc (n+3)]
    omega

theorem certificate :
    (∀ d : Nat, 3 ≤ d → 1029 * (7^d - 5^d) ≤ 218 * (d*7^d)) ∧
    (∀ k m g : Nat, 1 ≤ m → 3*m ≤ g →
      3528 * (g-1) ≤ 2180*k + 1 →
      4*m ≤ k ∧ (k ≤ 17 → m < 4) ∧ 97*(m-3) ≤ 20*k) := by
  constructor
  · intro d hd
    obtain ⟨n, rfl⟩ : ∃ n, d = n+3 := ⟨d-3,by omega⟩
    have := step n
    omega
  · intro k m g hm hg h
    omega
end StarCut
