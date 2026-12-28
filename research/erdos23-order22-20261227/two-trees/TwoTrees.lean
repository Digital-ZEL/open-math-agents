import ProofLeaves
import Routed13
import Seven28
/-! Use the earlier degree-seven pivot theorem directly. Extending the 14-vertex
tree through 28 edges includes regular graphs. The 13-vertex tree still ends at 27.
The two remaining checks may independently use packed or branching certificates. -/
namespace TwoTrees
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut ProofLeaves
open scoped Classical
set_option maxHeartbeats 6000000

def Row13 (H : Matrix 13) := ∃ r : Core13.Row, Quick13.good r = true ∧
  ∀ x y, H x y ↔ Core13.edge r.g x y = true

def Row14 (H : Matrix 14) := ∃ r : Core14.Row, Quick14.good r = true ∧
  ∀ x y, H x y ↔ Core14.edge r.g x y = true

theorem band {n a hi : ℕ} {G : SimpleGraph V} {T : SetV}
    (c : Conditions G T a) (top : vol G T ≤ hi) (e : Fin n ≃ ↥(T : Set V)) :
    RangeTree.Band (matrix G T e) a 36 hi := by
  constructor
  · exact fun _ _ h => SimpleGraph.Adj.symm h
  · exact fun _ => G.loopless.irrefl _
  · intro x y z h k l
    exact c.triangle _ (is3Clique_triple_iff.mpr ⟨h,k,l⟩)
  · intro x
    rw [← degrees G T e]
    exact c.cap _ (e x).property
  · rw [← volume G T e]
    exact ⟨c.edges.1,top⟩

theorem eight {s : ℕ → List (Equiv.Perm (Fin 13))}
    (small : Ready Row13 8 36 54 s) : Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := reach small _ (band c top e)
  let f := p.trans e
  rcases hp with ⟨r,ok,eq⟩ | cert
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) cert

theorem seven {t : ℕ → List (Equiv.Perm (Fin 14))}
    (large : Ready Row14 7 36 56 t) : Band28.Outside 7 Core14.Listed := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 14 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 14 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := reach large _ (band c top e)
  let f := p.trans e
  rcases hp with ⟨r,ok,eq⟩ | cert
  · refine Core14.fromRow G T I A arr.1 ?_ r (Quick14.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) cert

theorem remaining {s : ℕ → List (Equiv.Perm (Fin 13))}
    {t : ℕ → List (Equiv.Perm (Fin 14))}
    (small : Ready Row13 8 36 54 s) (large : Ready Row14 7 36 56 t) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply Peak.remaining FinalSix30.six (Band28.seven (seven large))
  apply Advance28.eight Advance28.exactTwo
  intro G T c bound out _ I A arr screen
  by_cases exactSize : vol G T = 56
  · refine Down28.exactEight G T c exactSize I A arr.1 ?_
    intro i hi
    have p := (arr.2.1 i hi).1
    exact ⟨p.1,p.2.1⟩
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  exact eight small G T c (by omega) out I A arr screen
end TwoTrees
