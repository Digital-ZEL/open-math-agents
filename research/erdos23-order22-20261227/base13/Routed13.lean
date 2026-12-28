import BaseOnly
import MaxCert
import Bare87
import FinishUni
/-! Split generation up to permutation from checking just the representative matrices. -/
namespace Routed13
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut
open scoped Classical
set_option maxHeartbeats 4000000

def Covers (D : Matrix 13 → Prop) : Prop :=
  ∀ H : Matrix 13, Input H 8 → ∃ p : Equiv.Perm (Fin 13), D (fun x y => H (p x) (p y))

def Checked (D : Matrix 13 → Prop) : Prop :=
  ∀ H, D H →
    (∃ r ∈ Core13.Raw.bare87, ∀ x y, H x y ↔ Core13.edge r.g x y = true) ∨
    ∃ (C : Finset (Part 13)) (w : Part 13 → ℕ), ∀ M, largest H M →
      (∑ S ∈ C, w S * (cost H S + 8 * (2 * price M S))) < ∑ S ∈ C, w S * 36

theorem eight {D : Matrix 13 → Prop} (covers : Covers D) (checked : Checked D) :
    Down28.Eight := by
  intro G T c hi _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  have input : Input (matrix G T e) 8 := by
    constructor
    · exact fun _ _ h => SimpleGraph.Adj.symm h
    · exact fun _ => G.loopless.irrefl _
    · intro x y z h k l
      exact c.triangle _ (is3Clique_triple_iff.mpr ⟨h,k,l⟩)
    · intro x
      rw [← degrees G T e]
      exact c.cap _ (e x).property
    · rw [← volume G T e]
      exact ⟨c.edges.1,hi⟩
  obtain ⟨p,hp⟩ := covers _ input
  let f := p.trans e
  have hd : D (matrix G T f) := hp
  rcases checked _ hd with ⟨r,hr,eq⟩ | ⟨C,w,hw⟩
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r
      (List.all_eq_true.mp Core13.Raw.bare87_ok r hr)) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) (sufficient _ _ C w hw)

theorem remaining {D : Matrix 13 → Prop} (covers : Covers D) (checked : Checked D)
    (r : CutSeven27.Regular) (s : UniformCover.Outside14 Core14.Universal.table) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 :=
  Cut27.remaining r (UniformCover.seven _ Core14.Universal.table_ok s) (eight covers checked)
end Routed13
