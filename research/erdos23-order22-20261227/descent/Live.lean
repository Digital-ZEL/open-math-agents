import Descent
import Base9
/-! Test rejection with no successful leaf allowed. -/
open PrefixTree
def decodeMask (n m : Nat) : Edges n :=
  Finset.univ.filter fun e => e.2 < e.1 ∧ m.testBit (e.1.val*(e.1.val-1)/2+e.2.val) = true
def live (n a hi : Nat) (z : Fin n) : IO Unit := do
 let screen := OpenSetBound.screen z 36 hi a (fun _ _ => [])
 for m in [3890152523,8118010955,8185119819,12412978251] do
  let P := decodeMask n m
  let test := fun ok => Descent.run z a screen ok (n-11) 11 P
  unless test (fun _ => true) do throw (IO.userError "positive")
  if test (fun E => mask E != m) then throw (IO.userError "missing terminal")
  IO.println s!"{n} {m} accepted all and detected omission"
def main : IO Unit := do
 live 13 8 54 0
 live 14 7 56 0
