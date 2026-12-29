import PrefixUnion
/-! The bit-width assumption matters at the first edge outside the prefix. -/
example : Joint.unpack (2^55) = Joint.unpack 0 := by decide +kernel
example : LiveBranch.unpack (2^55) ≠ Joint.unpack (2^55) := by decide +kernel
example : LiveBranch.unpack (2^54) = Joint.unpack (2^54) :=
  PrefixUnion.same _ (by decide)
