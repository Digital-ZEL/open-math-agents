import Stops
import TailTrials
open PrefixTree WalkLeaves
def cache10 : Std.HashMap Nat Hint :=
  (rawStops.splitOn " ").foldl (fun m s =>
    match s.splitOn ":" with
    | [x,y] => m.insert x.toNat! (pairs y.toList)
    | _ => m) {}
def tenth {n : ℕ} (k : ℕ) (E : Edges n) : List (Equiv.Perm (Fin n)) :=
  if k != 10 then ninth k E else
  match cache10[mask E]? with
  | none => []
  | some L => [L.foldl (fun p xy =>
      if h : xy.1 < n ∧ xy.2 < n then
        (Equiv.swap (⟨xy.1,h.1⟩ : Fin n) ⟨xy.2,h.2⟩).trans p
      else p) (Equiv.refl _)]
def decode9 {n : ℕ} (m : ℕ) : Edges n :=
  Finset.univ.filter fun t =>
    t.1.val < 9 ∧ t.2 < t.1 ∧ m.testBit (t.1.val * (t.1.val - 1) / 2 + t.2.val) = true
def stopped (a hi : ℕ) {n : ℕ} (z : Fin n) (m : ℕ) :=
  let P : Edges n := decode9 m
  mask P == m && walk a (TailBound.screen z 36 hi a tenth) (fun _ => false) 1 9 P
#eval (parents13.length,parents13.all (stopped 8 54 (0 : Fin 13)))
#eval (parents14.length,parents14.all (stopped 7 56 (0 : Fin 14)))
#eval stopped 8 54 (0 : Fin 13) 4683851
#eval stopped 7 56 (0 : Fin 14) 4274251
