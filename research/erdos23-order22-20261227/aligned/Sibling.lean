import Outside87
import Base9
/-! One listed child and three weighted proposals with explicit symmetry hints. -/
open PrefixTree
def proposals : List (Nat × List (Nat × Nat)) := [(17880717138638341195,[(2062, 22), (449, 17), (1729, 14), (62, 11), (3590, 11), (496, 14), (257, 11)]),(1198472337856049644619,[(2062, 14925), (62, 37629), (4545, 5918), (1729, 26566), (280, 41344), (4801, 9543), (3073, 28379), (496, 28412), (7686, 22758), (3590, 4376), (2056, 836), (1046, 90)]),(3559655579290872251467,[(6158, 6), (4545, 3), (1729, 6), (496, 22), (6657, 4), (312, 1), (7169, 3), (7686, 4), (62, 27)])]
def offer (skip : Nat) (E : Edges 13) : ProofLeaves.Proposal 13 :=
  let L := if mask E == skip then [] else (proposals.lookup (mask E)).getD []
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
def main : IO Unit := do
  let hints := siblingCache (← IO.FS.readFile "sibling.moves")
  let screen := OpenSetBound.screen (0 : Fin 13) 36 54 8 (picks hints)
  let P : Edges 13 := Finset.univ.filter fun e =>
    e.2 < e.1 ∧ Aligned.graph 17880717138638341195 e.1 e.2 = true
  let kids := (grow P 12 8).filter fun E => screen 13 E
  let expected := insert 76756336063770373063755 (proposals.map Prod.fst).toFinset
  unless kids.card == 4 && kids.image mask == expected do throw (IO.userError "children differ")
  let audit := fun skip => WalkLeaves.walk 8 screen
    (fun E => Outside87.terminal E (offer skip E)) 1 12 P
  unless audit 0 do throw (IO.userError "missing certificate")
  for t in proposals do
    if audit t.1 then throw (IO.userError "removed certificate passed")
  IO.println "Four children accepted, each omitted proposal failed"
