import Star
/-! From row seven onward, try moving a new edge into the unused rows of
a three-leaf star. The supplied predicate rejects every terminal leaf. -/
open PrefixTree WalkLeaves
namespace Dead
def seed {n : ℕ} : Edges n :=
  Finset.univ.filter fun t => 0 < t.1.val ∧ t.1.val ≤ 3 ∧ t.2.val = 0
def hints {n : ℕ} (k : ℕ) (E : Edges n) : List (Equiv.Perm (Fin n)) :=
  if h : 7 < k ∧ k ≤ n then
    let x : Fin n := ⟨k-1,by omega⟩
    let u : Fin n := ⟨4,by omega⟩
    let v : Fin n := ⟨5,by omega⟩
    (List.finRange n).filterMap fun j =>
      if (x,j) ∈ E then
        if j.val < 4 then some (Equiv.swap u x)
        else some ((Equiv.swap v x).trans (Equiv.swap u j))
      else none
  else []
def audit (n a hi : ℕ) (z : Fin n) :=
  walk a (Star.screen z 36 hi a hints) (fun _ => false) (n-7) 7 seed
def trial : Edges 14 := insert (7,6) seed
#eval (Star.screen (0 : Fin 14) 36 56 7 (fun _ _ => []) 8 trial,
       Star.screen (0 : Fin 14) 36 56 7 hints 8 trial)
#eval audit 13 8 54 0
#eval audit 14 7 56 0
end Dead
