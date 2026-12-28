import Routed13
/-! Split generation up to permutation from checking just the representative matrices. -/
namespace Routed14
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut
open scoped Classical
set_option maxHeartbeats 4000000

def Covers (D : Matrix 14 → Prop) : Prop :=
  ∀ H : Matrix 14, Input H 7 → ∃ p : Equiv.Perm (Fin 14), D (fun x y => H (p x) (p y))

def Checked (L : List Core14.Row) (D : Matrix 14 → Prop) : Prop :=
  ∀ H, D H →
    (∃ r ∈ Core14.Universal.table ++ L, ∀ x y, H x y ↔ Core14.edge r.g x y = true) ∨
    ∃ (C : Finset (Part 14)) (w : Part 14 → ℕ), ∀ M, largest H M →
      (∑ S ∈ C, w S * (cost H S + 7 * (2 * price M S))) < ∑ S ∈ C, w S * 36

theorem seven {L : List Core14.Row} (ok : L.all Quick14.good = true)
    {D : Matrix 14 → Prop} (covers : Covers D) (checked : Checked L D) :
    CutSeven27.Seven := by
  intro G T c hi _ I A arr _
  have card : Fintype.card ↥T = 14 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 14 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  have input : Input (matrix G T e) 7 := by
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
  · refine Core14.fromRow G T I A arr.1 ?_ r (Quick14.justify r
      (List.all_eq_true.mp (show (Core14.Universal.table ++ L).all Quick14.good = true by
        rw [List.all_append, Core14.Universal.table_ok, ok]; rfl) r hr)) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) (sufficient _ _ C w hw)

theorem remaining {D : Matrix 14 → Prop} {E : Matrix 13 → Prop}
    {L : List Core14.Row} (ok : L.all Quick14.good = true)
    (covers : Covers D) (checked : Checked L D)
    (covers13 : Routed13.Covers E) (checked13 : Routed13.Checked E)
    (r : CutSeven27.Regular) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 :=
  Cut27.remaining r (seven ok covers checked) (Routed13.eight covers13 checked13)
end Routed14
