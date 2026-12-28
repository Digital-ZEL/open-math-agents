import TailTrials
open PrefixTree WalkLeaves
def cache10 (rawStops : String) : Std.HashMap Nat Hint :=
  (rawStops.splitOn " ").foldl (fun m s =>
    match s.splitOn ":" with
    | [x,y] => m.insert x.toNat! (pairs y.toList)
    | _ => m) {}
def tenth {n : ℕ} (cache : Std.HashMap Nat Hint) (k : ℕ) (E : Edges n) : List (Equiv.Perm (Fin n)) :=
  if k != 10 then ninth k E else
  match cache[mask E]? with
  | none => []
  | some L => [L.foldl (fun p xy =>
      if h : xy.1 < n ∧ xy.2 < n then
        (Equiv.swap (⟨xy.1,h.1⟩ : Fin n) ⟨xy.2,h.2⟩).trans p
      else p) (Equiv.refl _)]
def decode9 {n : ℕ} (m : ℕ) : Edges n :=
  Finset.univ.filter fun t =>
    t.1.val < 9 ∧ t.2 < t.1 ∧ m.testBit (t.1.val * (t.1.val - 1) / 2 + t.2.val) = true

def layer {n : ℕ} (a hi : ℕ) (z : Fin n) (cache : Std.HashMap Nat Hint) (m : ℕ) :=
  let P : Edges n := decode9 m
  let children := (grow P 9 a).filter fun F => TailBound.screen z 36 hi a (tenth cache) 10 F
  (mask P, (children.image mask).sort (· ≤ ·))

def main (args : List String) : IO Unit := do
  let cache := cache10 (← IO.FS.readFile (args.head! ++ ".moves"))
  let inputs := (← IO.FS.readFile (args.head! ++ ".jobs")).trimAscii.toString.splitOn "\n"
  for line in inputs do
    match line.splitOn " " with
    | [s,v] =>
      let m := v.toNat!
      let (p,children) := if s == "13" then layer 8 54 (0 : Fin 13) cache m
        else layer 7 56 (0 : Fin 14) cache m
      if m != p then throw (IO.userError "mask round trip failed")
      IO.println s!"{s} {p} {children}"
    | _ => throw (IO.userError "bad input")
