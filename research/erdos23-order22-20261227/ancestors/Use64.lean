import Index64
import Compact64
import Aligned
import Paired64
import Base9
/-! Read the serialized records, test the lookup without fallback cuts
and compare each accepted prefix against the historical input masks. -/
open PrefixTree Paired64
def siblingCache (rawStops : String) : Std.HashMap Nat Hint :=
  (rawStops.splitOn " ").foldl (fun m s =>
    match s.splitOn "|" with
    | [x,y] => m.insert x.toNat! (pairs y.toList)
    | _ => m) {}
def picks {n : ℕ} (cache : Std.HashMap Nat Hint) (k : ℕ) (E : Edges n) : List (Equiv.Perm (Fin n)) :=
  if k != 13 && k != 12 then [] else
  match cache[mask E]? with
  | none => []
  | some L => [L.foldl (fun p xy =>
      if h : xy.1 < n ∧ xy.2 < n then
        (Equiv.swap (⟨xy.1,h.1⟩ : Fin n) ⟨xy.2,h.2⟩).trans p
      else p) (Equiv.refl _)]
def main (args : List String) : IO Unit := do
 let codes := (← IO.FS.readFile "codes.actual").trimAscii.toString.splitOn "\n"
 let rows := codes.map (fun v => Compact64.unpack v.toNat!) ++ Census79.rows
 let data := rows.toArray
 let index := Index64.positions rows
 let dummy : ProofLeaves.Proposal 13 := ⟨Equiv.refl _,∅,fun _ => 0⟩
 let ok := fun F => ProofLeaves.accept (Index64.query data index) 8 F dummy
 unless rows.length == 66072 do throw (IO.userError "wrong row count")
 for name in args do
  let c := siblingCache (← IO.FS.readFile (name ++ ".11"))
  let d := siblingCache (← IO.FS.readFile (name ++ ".12"))
  let h : Adaptive.Hints 13 := fun k E => picks (if k == 12 then c else d) k E
  let P : Edges 13 := Finset.univ.filter fun e =>
    e.2 < e.1 ∧ Aligned.graph name.toNat! e.1 e.2 = true
  unless check h ok P do throw (IO.userError s!"lookup walk failed {name}")
  IO.println name
  (← IO.getStdout).flush
