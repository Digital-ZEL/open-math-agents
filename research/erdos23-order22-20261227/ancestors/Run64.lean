import Aligned
import Paired64
import Base9
/-! Execute the two-step check against an externally supplied set of keys.
Independently record every survivor with its parent for exact comparison. -/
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
 for name in args do
  let c := siblingCache (← IO.FS.readFile (name ++ ".11"))
  let d := siblingCache (← IO.FS.readFile (name ++ ".12"))
  let h : Adaptive.Hints 13 := fun k E => picks (if k == 12 then c else d) k E
  let screen := OpenSetBound.screen (0 : Fin 13) 36 54 8 h
  let P : Edges 13 := Finset.univ.filter fun e =>
    e.2 < e.1 ∧ Aligned.graph name.toNat! e.1 e.2 = true
  let expected := ((← IO.FS.readFile (name ++ ".targets")).splitOn " ").map String.toNat!
  let table := Std.HashSet.ofList expected
  unless mask P == name.toNat! && check h (fun F => table.contains (mask F)) P do
    throw (IO.userError s!"walk failed {name}")
  let file ← IO.FS.Handle.mk (name ++ ".seen") .write
  let parents := mid h P
  let leaves : Multiset Nat := ∑ E ∈ parents,
    ((Eligible.nextRows 0 8 12 E).filter fun F => table.contains (mask F) = true).val.map mask
  let found := leaves.sort (· ≤ ·)
  unless found == expected do throw (IO.userError "different leaf list")
  let F : Edges 13 := Finset.univ.filter fun e =>
    e.2 < e.1 ∧ Aligned.graph expected.head! e.1 e.2 = true
  unless screen 13 F do throw (IO.userError "missing live control")
  for key in (parents.val.map mask).sort (· ≤ ·) do file.putStrLn s!"P {key}"
  for m in found do file.putStrLn s!"F {m}"
  file.flush
  IO.println s!"{name} {found.length}"
