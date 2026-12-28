import Dispatch79
import Base9
/-! Execute all 79 walks using the checked index and no fallback cuts. -/
open PrefixTree
def siblingCache (rawStops : String) : Std.HashMap Nat Hint :=
  (rawStops.splitOn " ").foldl (fun m s =>
    match s.splitOn "|" with
    | [x,y] => m.insert x.toNat! (pairs y.toList)
    | _ => m) {}
def picks {n : ℕ} (cache : Std.HashMap Nat Hint) (k : ℕ) (E : Edges n) : List (Equiv.Perm (Fin n)) :=
  if k != 13 then [] else
  match cache[mask E]? with
  | none => []
  | some L => [L.foldl (fun p xy =>
      if h : xy.1 < n ∧ xy.2 < n then
        (Equiv.swap (⟨xy.1,h.1⟩ : Fin n) ⟨xy.2,h.2⟩).trans p
      else p) (Equiv.refl _)]
def main (args : List String) : IO Unit := do
 let dummy : ProofLeaves.Proposal 13 := ⟨Equiv.refl _,∅,fun _ => 0⟩
 for name in args do
  let hints := siblingCache (← IO.FS.readFile (name ++ ".moves"))
  let screen := OpenSetBound.screen (0 : Fin 13) 36 54 8 (picks hints)
  let P : Edges 13 := Finset.univ.filter fun e =>
    e.2 < e.1 ∧ Aligned.graph name.toNat! e.1 e.2 = true
  let kids := (grow P 12 8).filter fun E => screen 13 E
  let lines := (← IO.FS.readFile (name ++ ".cuts")).trimAscii.toString.splitOn "\n"
  let expected := (lines.map fun l => (l.splitOn " ").head!.toNat!).toFinset
  unless mask P == name.toNat! && kids.card == lines.length && kids.image mask == expected do
    throw (IO.userError s!"children differ {name}")
  unless WalkLeaves.walk 8 screen (fun E => ProofLeaves.accept Dispatch79.hit 8 E dummy) 1 12 P do
    throw (IO.userError s!"missing lookup {name}")
  let known := (lines.filter fun l => (l.splitOn " ")[1]! == "2").length
  IO.println s!"{name} {kids.card} {known} {kids.card-known}"
