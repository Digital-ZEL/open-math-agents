import Finish64
/-! Exhaustive hits, a same-key failure for each hit, and the correspondence
between the walk's external data and the kernel table. -/
open Finish64
def main : IO Unit := do
  let codes := (← IO.FS.readFile "codes.actual").trimAscii.toString.splitOn "\n"
  let extra := codes.map (fun v => Compact64.unpack v.toNat!)
  let fromFile := extra ++ Census79.rows
  unless fromFile.length == array.size do throw (IO.userError "size mismatch")
  for t in fromFile, u in array do
    unless t.1 == u.1 && t.2.g == u.2.g && t.2.cuts == u.2.cuts && t.2.maxes == u.2.maxes do
      throw (IO.userError "different record")
    let g := Aligned.graph t.1
    unless Dispatch79.code g == t.1 && hit g do throw (IO.userError "lookup failed")
    let altered : BranchCut.Graph 13 := fun i j => if i == 0 && j == 1 then !(g i j) else g i j
    unless Dispatch79.code altered == t.1 && !(hit altered) do throw (IO.userError "collision passed")
  IO.println s!"Checked {array.size} records, hits and same-key changes"
