import Descent
import Base9
/-! Test rejection with no successful leaf allowed. -/
open PrefixTree
def decodeMask (n m : Nat) : Edges n :=
  Finset.univ.filter fun e => e.2 < e.1 ∧ m.testBit (e.1.val*(e.1.val-1)/2+e.2.val) = true
def siblingCache (rawStops : String) : Std.HashMap Nat Hint :=
  (rawStops.splitOn " ").foldl (fun m s =>
    match s.splitOn "|" with
    | [x,y] => m.insert x.toNat! (pairs y.toList)
    | _ => m) {}
def picks {n : ℕ} (cache : Std.HashMap Nat Hint) (k : ℕ) (E : Edges n) : List (Equiv.Perm (Fin n)) :=
  if k != 12 then [] else
  match cache[mask E]? with
  | none => []
  | some L => [L.foldl (fun p xy =>
      if h : xy.1 < n ∧ xy.2 < n then
        (Equiv.swap (⟨xy.1,h.1⟩ : Fin n) ⟨xy.2,h.2⟩).trans p
      else p) (Equiv.refl _)]
def scan (n a hi : Nat) (z : Fin n) (i w : Nat) : IO Unit := do
 let xs := (← IO.FS.readFile s!"hints{n}.txt").trimAscii.toString.splitOn "\n"
 for line in xs, j in [:xs.length] do
  if j % w != i then continue
  let fields := line.splitOn " "
  let m := fields.head!.toNat!
  let P := decodeMask n m
  let h := siblingCache (String.intercalate " " (fields.drop 2))
  let screen := OpenSetBound.screen z 36 hi a (picks h)
  unless mask P == m && screen 11 P do throw (IO.userError "bad root")
  let rows := Eligible.nextRows z a 11 P
  unless rows.card == fields[1]!.toNat! do throw (IO.userError s!"row mismatch {m}")
  unless Descent.run z a screen (fun _ => false) (n-11) 11 P do
    throw (IO.userError s!"live {m}")
  IO.println s!"{n} {m} {rows.card} {h.size}"
def main (args : List String) : IO Unit := do
 scan 14 7 56 0 args.head!.toNat! args[1]!.toNat!
 scan 13 8 54 0 args.head!.toNat! args[1]!.toNat!
