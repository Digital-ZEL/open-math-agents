import Dispatch79
/-! A changed upper entry keeps the lower-triangle key but must fail verification. -/
open Dispatch79
def main : IO Unit := do
  for t in Census79.rows do
    let g := Aligned.graph t.1
    unless code g == t.1 && hit g do throw (IO.userError s!"miss {t.1}")
    let altered : BranchCut.Graph 13 := fun i j => if i == 0 && j == 1 then !(g i j) else g i j
    unless code altered == t.1 && !(hit altered) do throw (IO.userError "collision passed")
  if verify Census79.rows (Aligned.graph 0) (some 3045) then throw (IO.userError "out of range")
  IO.println s!"{Census79.rows.length} lookups passed and same-key changes rejected"
