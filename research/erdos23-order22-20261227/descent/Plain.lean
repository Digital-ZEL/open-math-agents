import Descent
/-! Count survivors without permutation hints. -/
open PrefixTree
def decodeMask (n m : Nat) : Edges n :=
  Finset.univ.filter fun e => e.2 < e.1 ∧ m.testBit (e.1.val*(e.1.val-1)/2+e.2.val) = true
def scan (n a hi : Nat) (z : Fin n) (i w : Nat) : IO Unit := do
 let screen := OpenSetBound.screen z 36 hi a (fun _ _ => [])
 let xs := (← IO.FS.readFile s!"sample{n}.txt").trimAscii.toString.splitOn "\n"
 for x in xs, j in [:xs.length] do
  if j % w != i then continue
  let P := decodeMask n x.toNat!
  unless screen 11 P do throw (IO.userError "root")
  let rows := Eligible.nextRows z a 11 P
  let live := rows.filter fun Q => screen 12 Q
  if live.card == 0 then
   unless Descent.run z a screen (fun _ => false) (n-11) 11 P do throw (IO.userError "dead")
  IO.println s!"{n} {x} {rows.card} {live.card}"
def main (args : List String) : IO Unit := do
 scan 13 8 54 0 args.head!.toNat! args[1]!.toNat!
 scan 14 7 56 0 args.head!.toNat! args[1]!.toNat!
