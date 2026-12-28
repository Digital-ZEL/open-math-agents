import WalkLeaves
/-! End-to-end branch tests. Each proposed cut is selected by an edge key.
The false control replaces exactly one of the twelve proposals. -/
open PrefixTree ProofLeaves WalkLeaves
def swaps (n k : ℕ) : List (Equiv.Perm (Fin n)) :=
  (List.finRange n).flatMap fun x => (List.finRange n).filterMap fun y =>
    if x < y ∧ y.val < k then some (Equiv.swap x y) else none
def code (E : Edges 9) : ℕ := ∑ x ∈ E, 2^(9*x.1.val+x.2.val)
def proposed : List (ℕ × ℕ) :=
  [(28611441545878815638016, 481), (66242510663813548999168, 497), (66242799456246300934656, 30), (66390373408835977347584, 481), (66686096754420843020800, 449), (104021731319203462644224, 481), (141948237134750300766720, 481), (141948812575155813614080, 62), (142243960480335166439936, 449), (217506676301070137033216, 449), (293359687932163813278208, 449), (596180339767870734205440, 385)]
def sampleProposal (bad : Bool) (E : Edges 9) : Proposal 9 :=
  let k := code E
  let s := if bad && k == 28611441545878815638016 then 0 else (proposed.lookup k).getD 0
  let S := Finset.univ.filter fun i : Fin 9 => s.testBit i.val = true
  ⟨Equiv.refl _,{S},fun _ => 1⟩
def ok (bad : Bool) (E : Edges 9) := accept (fun _ => false) 7 E (sampleProposal bad E)
def treeScreen := RangeTree.screen 36 54 7 (swaps 9)
def decodeBase (k : ℕ) : Edges 9 :=
  Finset.univ.filter fun p => k.testBit (9 * p.1.val + p.2.val) = true
def levelEight (E : Edges 9) : Edges 9 :=
  E.filter fun p => p.1.val < 8
def lastRow (bad : Bool) :=
  let all := (proposed.map fun t => decodeBase t.1).toFinset
  let nodes := all.image levelEight
  let leaves := nodes.biUnion fun E =>
    (grow E 8 7).filter fun G => treeScreen 9 G
  let missed := nodes.filter fun E => walk 7 treeScreen (ok bad) 1 8 E = false
  (nodes.card, leaves.card,leaves == all, missed.card, (leaves.filter fun E => ok bad E = false).card)
#eval lastRow false
#eval lastRow true
