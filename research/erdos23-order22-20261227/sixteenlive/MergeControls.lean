import MergeKeys
/-! Parents can differ while their root is the same. -/
open MergeKeys
example : projects [5,5+2^55] [5] = true := by decide +kernel
example : projects [5+2^55] [6] = false := by decide +kernel
example : ¬ ([5] : List Nat).Disjoint [5,6] := by
  intro h
  exact h (by simp : 5 ∈ [5]) (by simp)
example : ([5,5+2^55] : List Nat).Disjoint [6] :=
  separate (ra := [5]) (rb := [6]) (by decide +kernel) (by decide +kernel)
    (List.disjoint_iff_ne.mpr (by simp))
