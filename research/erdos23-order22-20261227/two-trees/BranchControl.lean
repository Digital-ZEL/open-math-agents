import WalkLeaves
/-! Isolate a missing proposal in the subtree with an empty initial segment. -/
open PrefixTree WalkLeaves ProofLeaves
def plain (_ : ℕ) : List (Equiv.Perm (Fin 5)) := []
def checkSingle (bad : Bool) (E : Edges 5) :=
  let weight := if bad && E.card == 0 then 0 else 1
  let p : Proposal 5 := ⟨Equiv.refl _, {∅},fun _ => weight⟩
  accept (fun _ => false) 5 E p
def checkSplit (bad : Bool) :=
  let keep5 := RangeTree.screen 0 20 5 plain
  let nodes := enumerate 5 keep5 3
  let missed := nodes.filter fun E => walk 5 keep5 (checkSingle bad) 2 3 E = false
  let leaves := enumerate 5 keep5 5
  (nodes.card,missed.card,leaves.card,(leaves.filter fun E => checkSingle bad E = false).card,
    walk 5 keep5 (checkSingle bad) 5 0 ∅)
#eval checkSplit false
#eval checkSplit true
