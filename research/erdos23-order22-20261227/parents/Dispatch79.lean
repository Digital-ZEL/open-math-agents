import Census79
import OpenEnd
/-! A search index only suggests a position. The verifier checks the entire matrix. -/
namespace Dispatch79
open PrefixTree ProofLeaves BranchCut WalkLeaves TwoBooleans TwoTrees
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

def code (g : Graph 13) : Nat := Id.run do
  let mut m := 0
  for i in List.finRange 13 do
    for j in List.finRange 13 do
      if j < i && g i j then m := m ||| (1 <<< (i.val*(i.val-1)/2+j.val))
  return m

def index := (Census79.rows.map Prod.fst).zipIdx.toArray
def guess (g : Graph 13) : Option Nat :=
  (index.binSearch (code g,0) (fun a b => decide (a.1 < b.1))).map Prod.snd

def verify (rows : List (Nat × Core13.Row)) (g : Graph 13) (p : Option Nat) : Bool :=
  match p with
  | none => false
  | some i =>
    match rows.toArray[i]? with
    | none => false
    | some t => decide (∀ x y, g x y = Aligned.graph t.1 x y)

theorem safe {rows : List (Nat × Core13.Row)} (valid : rows.all Aligned.valid = true)
    (g : Graph 13) (p : Option Nat) (ok : verify rows g p = true) : Row13 (rel g) := by
  unfold verify at ok
  split at ok
  · contradiction
  split at ok
  · contradiction
  rename_i t h
  rw [List.getElem?_toArray] at h
  obtain ⟨good,key⟩ := Bool.and_eq_true_iff.mp
    (List.all_eq_true.mp valid t (List.mem_of_getElem? h))
  refine ⟨t.2,good,fun x y => ?_⟩
  rw [rel,of_decide_eq_true ok x y,of_decide_eq_true key x y]

def hit (g : Graph 13) := verify Census79.rows g (guess g)
theorem sound (g : Graph 13) (ok : hit g = true) : Row13 (rel g) :=
  safe Census79.verified.2.2 g (guess g) ok

theorem remaining (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (right : Graph 14 → Option Core14.Row)
    (small : ∀ P ∈ enumerate 8 (OpenSetBound.screen 0 36 54 8 s) 11,
      ∃ u : Edges 13 → Proposal 13,
        walk 8 (OpenSetBound.screen 0 36 54 8 s) (fun E => accept hit 8 E (u E)) 2 11 P = true)
    (large : ∀ P ∈ enumerate 7 (OpenSetBound.screen 0 36 56 7 t) 11,
      ∃ v : Edges 14 → Proposal 14,
        walk 7 (OpenSetBound.screen 0 36 56 7 t) (fun E => accept (packed14 right) 7 E (v E)) 3 11 P = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 :=
  OpenEnd.reduce (s := s) (t := t)
    (OpenSetBound.split 0 11 (by decide) 8 54 s hit sound small)
    (OpenSetBound.split 0 11 (by decide) 7 56 t _ (sound14 right) large)
end Dispatch79
