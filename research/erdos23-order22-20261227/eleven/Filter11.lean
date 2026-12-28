import OpenScreen
import Base9
open PrefixTree
def decode11 {n : ℕ} (m : ℕ) : Edges n :=
  Finset.univ.filter fun t =>
    t.1.val < 11 ∧ t.2 < t.1 ∧ m.testBit (t.1.val * (t.1.val - 1) / 2 + t.2.val) = true
def score {n : ℕ} (z : Fin n) (a m : ℕ) :=
  let E : Edges n := decode11 m
  (mask E,OpenSetBound.check z 36 a 11 E)
def main (args : List String) : IO Unit := do
  let s := args.head!
  let inputs := (← IO.FS.readFile (args[1]!)).trimAscii.toString.splitOn "\n"
  for v in inputs do
    let m := v.toNat!
    let (p,ok) := if s == "13" then score (0 : Fin 13) 8 m else score (0 : Fin 14) 7 m
    if m != p then throw (IO.userError "mask round trip failed")
    IO.println s!"{m} {ok}"
