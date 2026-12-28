import Outside87
import Base9
/-! Run the final extension and test all surviving children of selected prefixes. -/
open PrefixTree
def asPairs : List Nat → List (Nat × Nat)
  | a::b::xs => (a,b)::asPairs xs
  | _ => []
def offer (proposals : List (Nat × List (Nat × Nat))) (E : Edges 13) : ProofLeaves.Proposal 13 :=
  let L := (proposals.lookup (mask E)).getD []
  let f := fun m : Nat => Finset.univ.filter fun i : Fin 13 => m.testBit i.val = true
  let data := L.map fun t => (f t.1,t.2)
  ⟨Equiv.refl _,(data.map Prod.fst).toFinset,fun S => (data.lookup S).getD 0⟩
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
 for name in args do
  let hints := siblingCache (← IO.FS.readFile (name ++ ".moves"))
  let screen := OpenSetBound.screen (0 : Fin 13) 36 54 8 (picks hints)
  let P : Edges 13 := Finset.univ.filter fun e =>
    e.2 < e.1 ∧ Aligned.graph name.toNat! e.1 e.2 = true
  let kids := (grow P 12 8).filter fun E => screen 13 E
  let lines := (← IO.FS.readFile (name ++ ".cuts")).trimAscii.toString.splitOn "\n"
  let mut proposals := []
  let mut known := []
  for l in lines do
    match (l.splitOn " ").map String.toNat! with
    | m::stage::xs =>
      if stage == 2 then known := m::known
      else proposals := (m,asPairs xs)::proposals
    | _ => throw (IO.userError "invalid input")
  let expected := (known ++ proposals.map Prod.fst).toFinset
  unless mask P == name.toNat! && kids.card == lines.length && kids.image mask == expected do
    throw (IO.userError s!"children differ {name}")
  unless ((kids.filter fun E => Outside87.listed E = true).image mask) == known.toFinset do
    throw (IO.userError s!"listed set differs {name}")
  unless WalkLeaves.walk 8 screen (fun E => Outside87.terminal E (offer proposals E)) 1 12 P do
    throw (IO.userError s!"walk failed {name}")
  unless (kids.filter fun E => Outside87.terminal E (offer [] E) = true).card == known.length do
    throw (IO.userError "empty cut list accepted")
  IO.println s!"{name} {kids.card} {known.length} {proposals.length}"
