import Outside87
/-! Test each aligned row and the saturated parent. -/
def decodeMask (m : Nat) : PrefixTree.Edges 13 :=
  Finset.univ.filter fun e => e.2 < e.1 ∧ Aligned.graph m e.1 e.2 = true
def main : IO Unit := do
  for t in Aligned.rows do
    unless Outside87.listed (decodeMask t.1) do
      throw (IO.userError s!"missing mask {t.1}")
    if Outside87.listed (decodeMask (t.1 ^^^ 1)) then
      throw (IO.userError s!"flipped mask accepted {t.1}")
    let bad := {t.2 with cuts := []}
    if Quick13.good bad then throw (IO.userError "empty cuts passed")
  IO.println s!"{Aligned.rows.length} rows accepted, edge flips and empty cuts rejected"
  let screen := OpenSetBound.screen (0 : Fin 13) 36 54 8 (fun _ _ => [])
  let dummy : ProofLeaves.Proposal 13 := ⟨Equiv.refl _, ∅, fun _ => 0⟩
  let audit := WalkLeaves.walk 8 screen (fun E => Outside87.terminal E dummy) 1 12
  let P := decodeMask 47853302990573353035
  let kids := (PrefixTree.grow P 12 8).filter fun E => screen 13 E
  unless kids == {P} && audit P do throw (IO.userError "singleton failed")
  if WalkLeaves.walk 8 screen (fun _ => false) 1 12 P then throw (IO.userError "vacuous walk")
  if audit (decodeMask 17880717138638341195) then throw (IO.userError "unlisted children passed")
  IO.println "Singleton walk passed, false terminal and nearby parent failed"
