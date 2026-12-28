import Frontier
open PrefixTree WalkLeaves Frontier ProofLeaves
def tinyScreen : ℕ → Edges 5 → Bool := RangeTree.screen 0 20 5 (fun _ => [])
def stored (gap : Bool) (k : ℕ) : Finset (Edges 5) :=
  if k = 3 then (enumerate 5 tinyScreen 3).erase ∅
  else if k = 4 then
    let children := (grow (∅ : Edges 5) 3 5).filter (fun F => tinyScreen 4 F)
    if gap then children.erase ∅ else children
  else ∅
def judge (bad : Bool) (E : Edges 5) : Bool :=
  accept (fun _ => false) 5 E
    ⟨Equiv.refl _, {∅}, fun _ => if bad && E == ∅ then 0 else 1⟩
def trial (gap bad : Bool) :=
  let saved := stored gap
  let failed := (List.range 6).map fun k =>
    ((saved k).filter fun E => walk 5 tinyScreen (judge bad) (5-k) k E = false).card
  ((saved 3).card,(saved 4).card,stop saved 5 tinyScreen 5 0 ∅,failed.sum,
    walk 5 tinyScreen (judge bad) 5 0 ∅)
#eval trial false false
#eval trial true false
#eval trial false true
#eval trial true true
