import Joining

namespace NumberCube.Joining

/-- Center pairs on the left and outer pairs on the right. -/
abbrev PairIx (r k : ℕ) := Fin k ⊕ Fin (6*r)

/-- The symbols come from different groups in the joining construction. -/
def Cross {r k : ℕ} : PairIx r k → PairIx r k → Prop
  | .inl _, .inl _ => False
  | .inr a, .inr b => a.val % r ≠ b.val % r
  | _, _ => True

end NumberCube.Joining
