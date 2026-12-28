import Trim
import Hints8
import Star
import SevenMoves
open PrefixTree
def mask {n : ℕ} (E : Edges n) : ℕ :=
  ∑ p ∈ E, 2 ^ (p.1.val * (p.1.val - 1) / 2 + p.2.val)
def propose {n : ℕ} (k : ℕ) (E : Edges n) : List (Equiv.Perm (Fin n)) :=
  match (moves k).lookup (mask E) with
  | none => []
  | some L => [L.foldl (fun p xy =>
      if h : xy.1 < n ∧ xy.2 < n then
        (Equiv.swap (⟨xy.1,h.1⟩ : Fin n) ⟨xy.2,h.2⟩).trans p
      else p) (Equiv.refl _)]
def survivors (n a hi k : ℕ) (z : Fin n) :=
  let nodes := enumerate a (Trim.screen z 36 hi a (propose (n := n))) k
  (nodes.card,(nodes.image mask).sort (· ≤ ·))
def pairs : List Char → Hint
  | x::y::xs => (x.toNat-48,y.toNat-48)::pairs xs
  | _ => []
def cache : Std.HashMap Nat Hint :=
  (raw8.splitOn " ").foldl (fun m s =>
    match s.splitOn ":" with
    | [x,y] => m.insert x.toNat! (pairs y.toList)
    | _ => m) {}
def nextHints {n : ℕ} (k : ℕ) (E : Edges n) : List (Equiv.Perm (Fin n)) :=
  if k != 8 then propose k E else
  match cache[mask E]? with
  | none => []
  | some L => [L.foldl (fun p xy =>
      if h : xy.1 < n ∧ xy.2 < n then
        (Equiv.swap (⟨xy.1,h.1⟩ : Fin n) ⟨xy.2,h.2⟩).trans p
      else p) (Equiv.refl _)]
def run8 (n a hi : ℕ) (z : Fin n) :=
  let nodes := enumerate a (Trim.screen z 36 hi a nextHints) 8
  (nodes.card,(nodes.image mask).sort (· ≤ ·))
#eval IO.println (toString (run8 13 8 54 0))
#eval IO.println (toString (run8 14 7 56 0))
#eval IO.println (toString (survivors 13 8 54 7 0))
#eval IO.println (toString (survivors 14 7 56 7 0))
#eval IO.println (toString (survivors 13 8 54 6 0))
#eval IO.println (toString (survivors 14 7 56 6 0))
