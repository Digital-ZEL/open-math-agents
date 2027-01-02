import Stored64
open Stored64

def test (ns : List Nat) : Option Bool := do
  let l :: rest := ns | none
  let key ← (rest.take l).mapM fun v => if h : v < 256 then some (⟨v,h⟩ : Codec64.Byte) else none
  let r := (Codec64.parse key).rows
  let off :: path := rest.drop l | none
  let nodes ← path.mapM fun i => if h : i < r.length then some (⟨i,h⟩ : Idx r) else none
  let a :: xs := nodes | none
  let b ← xs.getLast?
  return (off == 1 || off == 2) && flagTest r a b && check r a b xs off
where
  flagTest (r : Read64.Rows) (a b : Idx r) := Read64.flag r a && Read64.flag r b

def main : IO Unit := do
  let stdin ← IO.getStdin
  let mut count := 0
  repeat
    let l ← stdin.getLine
    if l.isEmpty then break
    let data := (l.trimAscii.toString.splitOn " ").map (fun x => x.toNat!)
    unless test data == some true do throw (IO.userError s!"invalid path {count}")
    count := count + 1
  IO.println s!"checked {count}"
