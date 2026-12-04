import Mathlib

namespace Erdos23C5Patterns

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def representatives : List (List Nat) := [
  [1, 1, 1, 2, 5],
  [1, 1, 1, 3, 4],
  [1, 1, 2, 2, 4],
  [1, 1, 2, 3, 3],
  [1, 1, 2, 4, 2],
  [1, 1, 3, 2, 3],
  [1, 2, 1, 2, 4],
  [1, 2, 1, 3, 3],
  [1, 2, 2, 2, 3],
  [1, 2, 2, 3, 2],
  [2, 2, 2, 2, 2]
]

def rotations (values : List Nat) : List (List Nat) :=
  (List.range 5).map (fun offset => values.drop offset ++ values.take offset)

def dihedralVariants (values : List Nat) : List (List Nat) :=
  rotations values ++ rotations values.reverse

def covered (a b c d e : Nat) : Bool :=
  (dihedralVariants [a, b, c, d, e]).any (fun values => values ∈ representatives)

theorem all_dense_patterns :
    ∀ a b c d e : Fin 7,
      0 < a.val → 0 < b.val → 0 < c.val → 0 < d.val → 0 < e.val →
      a.val + b.val + c.val + d.val + e.val = 10 →
      18 ≤ a.val * b.val + b.val * c.val + c.val * d.val +
        d.val * e.val + e.val * a.val →
      covered a.val b.val c.val d.val e.val = true := by
  decide

#print axioms all_dense_patterns

theorem all_dense_patterns_nat (a b c d e : Nat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (he : 0 < e)
    (hsum : a + b + c + d + e = 10)
    (hedges : 18 ≤ a * b + b * c + c * d + d * e + e * a) :
    covered a b c d e = true := by
  have haBound : a < 7 := by omega
  have hbBound : b < 7 := by omega
  have hcBound : c < 7 := by omega
  have hdBound : d < 7 := by omega
  have heBound : e < 7 := by omega
  exact all_dense_patterns
    ⟨a, haBound⟩ ⟨b, hbBound⟩ ⟨c, hcBound⟩ ⟨d, hdBound⟩ ⟨e, heBound⟩
    ha hb hc hd he hsum hedges

#print axioms all_dense_patterns_nat

end Erdos23C5Patterns
