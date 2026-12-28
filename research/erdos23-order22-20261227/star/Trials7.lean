import Adaptive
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
def trial (n a hi : ℕ) :=
  let nodes := enumerate a (Adaptive.screen 36 hi a (propose (n := n))) 7
  (nodes.card,nodes.image mask == expected.toFinset)
#eval trial 13 8 54
#eval trial 14 7 56
def omitted (k : ℕ) (E : Edges 14) :=
  if k = 7 && mask E == (moves 7).head!.1 then [] else propose k E
#eval (enumerate 7 (Adaptive.screen 36 56 7 omitted) 7).card
