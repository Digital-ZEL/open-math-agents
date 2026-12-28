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
  let nodes := enumerate a (Star.screen z 36 hi a (propose (n := n))) k
  (nodes.card,(nodes.image mask).sort (· ≤ ·))
#eval IO.println (toString (survivors 13 8 54 6 0))
#eval IO.println (toString (survivors 14 7 56 6 0))
#eval IO.println (toString (survivors 13 8 54 7 0))
#eval IO.println (toString (survivors 14 7 56 7 0))
