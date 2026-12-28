import Dispatch79
import Paired64
/-! The index may be arbitrary. The data array must come from verified rows.
A proposed key cannot replace the full adjacency check. -/
namespace Index64
open PrefixTree BaseCut BranchCut ProofLeaves WalkLeaves TwoTrees TwoBooleans
open Nine Finset SimpleGraph Gain Support Complement22
open scoped Classical
set_option maxHeartbeats 6000000
set_option maxRecDepth 12000
abbrev Records := List (Nat × Core13.Row)
abbrev Positions := Array (Nat × Nat)

def positions (rows : Records) : Positions :=
  (rows.map Prod.fst).zipIdx.toArray.qsort (fun a b => decide (a.1 < b.1))

def query (arr : Array (Nat × Core13.Row)) (index : Positions) (g : Graph 13) : Bool :=
  match index.binSearch (Dispatch79.code g,0) (fun a b => decide (a.1 < b.1)) with
  | none => false
  | some (_,i) =>
    match arr[i]? with
    | none => false
    | some t => decide (∀ x y, g x y = Aligned.graph t.1 x y)

theorem sound {rows : Records} (ok : rows.all Aligned.valid = true)
    (index : Positions) (g : Graph 13) (h : query rows.toArray index g = true) :
    Row13 (rel g) := by
  unfold query at h
  split at h
  · contradiction
  rename_i k i _
  exact Dispatch79.safe ok g (some i) h

def Ready (s : Adaptive.Hints 13) (alt : Graph 13 → Bool) : Prop :=
  ∀ P ∈ enumerate 8 (OpenSetBound.screen 0 36 54 8 s) 11,
    ∃ u : Edges 13 → Proposal 13, Paired64.check s (fun E => accept alt 8 E (u E)) P = true

theorem eight {s : Adaptive.Hints 13} {alt : Graph 13 → Bool}
    (correct : ∀ g, alt g = true → Row13 (rel g)) (small : Ready s alt) :
    Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := Paired64.reach s alt correct small _ (band c top e)
  let f := p.trans e
  rcases hp with ⟨r,ok,eq⟩ | cert
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) cert

theorem reduce {s : Adaptive.Hints 13} {t : Adaptive.Hints 14}
    {alt : Graph 13 → Bool} (correct : ∀ g, alt g = true → Row13 (rel g))
    (small : Ready s alt)
    (large : OpenSetBound.Prepared Row14 7 36 56 0 t) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply Peak.remaining FinalSix30.six (Band28.seven (OpenEnd.seven large))
  apply Advance28.eight Advance28.exactTwo
  intro G T c bound out _ I A arr screen
  by_cases exactSize : vol G T = 56
  · refine Down28.exactEight G T c exactSize I A arr.1 ?_
    intro i hi
    have p := (arr.2.1 i hi).1
    exact ⟨p.1,p.2.1⟩
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  exact eight correct small G T c (by omega) out I A arr screen


end Index64
