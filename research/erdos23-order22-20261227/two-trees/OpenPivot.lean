import ProofLeaves
import MoveBase
/-! No maximum-degree or saturation hypotheses for a pivot of degree seven
or eight. The two finite tests now run over all triangle-free remainders
with at least eighteen edges. Their degree cap is just the order. -/
namespace OpenPivot
open Nine Finset SimpleGraph Gain Support BaseCut Orderly PrefixTree ProofLeaves BranchCut
open scoped Classical
set_option maxHeartbeats 4000000

variable {n a : ℕ}

def Leaves (D : Matrix n → Prop) (a : ℕ) (tests : ℕ → List (Equiv.Perm (Fin n))) :=
  ∀ E ∈ enumerate n (RangeTree.screen 36 (n*n) n tests) n,
    ∃ p, D (act (adj E) p) ∨ ∃ C w, test (permGraph E p) a C w = true

theorem reach {D : Matrix n → Prop} {tests : ℕ → List (Equiv.Perm (Fin n))}
    (checked : Leaves D a tests) (G : SimpleGraph V) (T : Finset V) (tri : G.CliqueFree 3)
    (lo : 36 ≤ vol G T) (e : Fin n ≃ ↥(T : Set V)) :
    ∃ f : Fin n ≃ ↥(T : Set V), D (matrix G T f) ∨ Weights (matrix G T f) a := by
  let H := matrix G T e
  have lt (x : Fin n) : deg H x < n := by
    have k : (univ.filter (H x)).card < (univ : Part n).card := by
      apply card_lt_card
      refine ⟨filter_subset _ _,?_⟩
      intro sub
      exact G.loopless.irrefl _ (mem_filter.mp (sub (mem_univ x))).2
    simpa [deg] using k
  have band : RangeTree.Band H n 36 (n*n) := by
    constructor
    · exact fun _ _ h => SimpleGraph.Adj.symm h
    · exact fun _ => G.loopless.irrefl _
    · intro x y z h k l
      exact tri _ (is3Clique_triple_iff.mpr ⟨h,k,l⟩)
    · exact lt
    · constructor
      · exact lo.trans_eq (BaseCut.volume G T e)
      · calc
          _ ≤ ∑ _x : Fin n, n := sum_le_sum fun x _ => (lt x).le
          _ = _ := by simp
  obtain ⟨p,E,mem,eq,_⟩ := RangeTree.complete H band tests
  obtain ⟨q,hq⟩ := checked E mem
  refine ⟨(q.trans p).trans e,?_⟩
  change D (act (act H p) q) ∨ Weights (act (act H p) q) a
  rw [← eq]
  exact hq.imp_right fun t => by
    rw [← decode]
    exact (exactTest _ _).mp t

theorem transfer (G : SimpleGraph V) (T : Finset V) (e : Fin n ≃ ↥(T : Set V))
    (I : Finset V) (A : V → Finset V) (sz : I.card = a)
    (fr : ∀ i ∈ I, A i ⊆ T ∧ Gain.Free G (A i))
    (pos : 0 < a) (cert : Weights (matrix G T e) a) :
    ∃ S ⊆ T, inside G T S + 2 * ∑ j ∈ I, fee (A j) S ≤ 34 := by
  have ind : ∀ i ∈ I, BaseCut.free (matrix G T e) (pull T e (A i)) := by
    intro i hi x hx y hy
    exact (fr i hi).2 _ (mem_filter.mp hx).2 _ (mem_filter.mp hy).2
  rw [← sz] at cert pos
  obtain ⟨S,h⟩ := BaseCut.choose _ I _ (card_pos.mp pos) ind cert
  have eq := Six.splitLoss G T _ (subset T e S)
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  have bills : (∑ i ∈ I, fee (A i) (send T e S)) = ∑ i ∈ I, BaseCut.price (pull T e (A i)) S :=
    sum_congr rfl fun i hi => prices T e _ (fr i hi).1 S
  refine ⟨send T e S,subset T e S,?_⟩
  rw [← internal G T e] at h
  omega

theorem pivot {D : Matrix n → Prop} {tests : ℕ → List (Equiv.Perm (Fin n))}
    (sum : n+a=21) (pos : 0 < a) (checked : Leaves D a tests)
    (liftRow : ∀ (G : SimpleGraph V) (T N : Finset V) (A : V → Finset V), N.card = a →
      (∀ i ∈ N, A i ⊆ T ∧ Gain.Free G (A i)) →
      ∀ f : Fin n ≃ ↥(T : Set V), D (matrix G T f) →
      ∃ S ⊆ T, inside G T S + 2 * ∑ j ∈ N, fee (A j) S ≤ 34)
    (G : SimpleGraph V) (W : Finset V) (tri : G.CliqueFree 3) (size : W.card = 22)
    (v : V) (hv : v ∈ W) (dv : d G W v = a) : Good G W := by
  by_contra hard
  let N := W.filter (G.Adj v)
  let T := (W \ N).erase v
  let A (j : V) := T.filter (G.Adj j)
  have vr : v ∈ W \ N := mem_sdiff.mpr ⟨hv,by simp [N]⟩
  have card : Fintype.card ↥T = n := by
    rw [Fintype.card_coe]
    unfold T
    rw [card_erase_of_mem vr,card_sdiff_of_subset (show N ⊆ W from filter_subset _ _),
      size,show N.card = a from dv]
    omega
  have fr : ∀ i ∈ N, A i ⊆ T ∧ Gain.Free G (A i) := by
    intro i _
    refine ⟨filter_subset _ _,?_⟩
    intro x hx y hy edge
    exact tri _ (is3Clique_triple_iff.mpr ⟨(mem_filter.mp hx).2,(mem_filter.mp hy).2,edge⟩)
  obtain ⟨_,e,k,hk,_,_⟩ := Budget.restriction G W tri hard v hv
  have lo : 36 ≤ vol G T := by unfold T N; omega
  let u : Fin n ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨f,hf⟩ := reach checked G T tri lo u
  have ok := hf.elim (liftRow G T N A dv fr f) (transfer G T f N A dv fr pos)
  obtain ⟨S,hS,h⟩ := ok
  exact hard (Support.price G W tri v hv S hS h)
end OpenPivot
