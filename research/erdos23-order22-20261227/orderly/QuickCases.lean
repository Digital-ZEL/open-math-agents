import Early
open PrefixTree
def swaps (n k : ℕ) : List (Equiv.Perm (Fin n)) :=
  (List.finRange n).flatMap fun x => (List.finRange n).filterMap fun y =>
    if x < y ∧ y.val < k then some (Equiv.swap x y) else none
def trial (n : ℕ) := (early (n+1) (keep (n+1) (swaps n)) n).card
def allPerms (n : ℕ) : ℕ → List (Equiv.Perm (Fin n))
  | 0 => [Equiv.refl _]
  | k+1 => if h : k < n then
      ((List.finRange n).filter fun x => x.val ≤ k).flatMap fun x =>
        (allPerms n k).map fun p => p.trans (Equiv.swap x ⟨k,h⟩)
    else []
def allTrial (n : ℕ) :=
  (early (n+1) (keep (n+1) (fun k => swaps n k ++ allPerms n k)) n).card
def dense (n a : ℕ) :=
  (early a (screen a (swaps n)) n).filter fun E => 18 ≤ E.card ∧ E.card ≤ 27
#eval (trial 4, trial 5, trial 6)
#eval (allTrial 4, allTrial 5, allTrial 6)
#eval (early 6 (keep 6 (fun _ => ([] : List (Equiv.Perm (Fin 5))))) 5).card
def encode {n : ℕ} (E : Edges n) : ℕ := ∑ x ∈ E, 2^(n*x.1.val+x.2.val)
#eval ((dense 9 7).image encode).sort (· ≤ ·)
