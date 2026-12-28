import MoveBase
import Cut27
/-! The two short tests can be replaced by finite weighted inequalities on bare matrices. -/
namespace BaseOnly
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut
open scoped Classical
set_option maxHeartbeats 4000000

theorem applyTest {n a : ℕ} (test : BaseCut.Test n a) (size : n+a=21) (pos : 0<a)
    (G : SimpleGraph V) (T : SetV) (c : Conditions G T a) (hi : vol G T ≤ 54)
    (I : SetV) (A : Family) (arr : Arrangement G T a I A) :
    ∃ S ⊆ T, inside G T S + 2 * ∑ j ∈ I, fee (A j) S ≤ 34 := by
  have card : Fintype.card ↥(T : Set V) = n := by
    change Fintype.card ↥T = n
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin n ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  apply BaseCut.transfer G T e I A arr pos
  apply test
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

theorem remaining (r : CutSeven27.Regular) (s : BaseCut.Test 14 7) (t : BaseCut.Test 13 8) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply Cut27.remaining r
  · intro G T c hi _ I A arr _
    exact applyTest s rfl (by decide) G T c hi I A arr
  · intro G T c hi _ I A arr _
    exact applyTest t rfl (by decide) G T c hi I A arr
end BaseOnly
