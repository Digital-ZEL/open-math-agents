import LowVertex
import CutToHalf
import Low
/-! The two standalone proofs combine without the parent project. -/
open Bridge PivotCover
open scoped Classical
theorem sparse_of_low_vertex {G : SimpleGraph V} {W : Finset V} {u : V}
    (size : W.card = 22) (tri : G.CliqueFree 3) (supp : Supported G W) (sat : Saturated G W)
    (cap : ∀ i ∈ W, deg G W i ≤ 7) (hu : u ∈ W) (low : deg G W u ≤ 3) :
    ∃ H ⊆ W, H.card = 11 ∧ (G.induce (H : Set V)).edgeFinset.card ≤ 9 :=
  SparseHalf.transfer size tri (Rings22.lowVertex size tri supp sat cap hu low)
#print Bridge.Goal
#print PivotCover.Supported
#print PivotCover.Saturated
#check Rings22.lowVertex
#check SparseHalf.transfer
#check SparseHalf.at22
#check sparse_of_low_vertex
#print axioms Rings22.lowVertex
#print axioms SparseHalf.transfer
#print axioms SparseHalf.at22
#print axioms sparse_of_low_vertex

namespace Rings22
open Bridge PivotCover SparseHalf
open scoped Classical
/-- Smaller hypothesis for the sparse-half problem alone. -/
def HalfRemaining : Prop :=
  ∀ (G : Graph) (W : Bag), W.card = 22 → G.CliqueFree 3 → Supported G W →
    Saturated G W → ∀ v ∈ W, (∀ i ∈ W, deg G W i ≤ deg G W v) →
    6 ≤ deg G W v → deg G W v ≤ 8 →
    (deg G W v ≤ 7 → ∀ i ∈ W, 4 ≤ deg G W i) →
    (∀ A ⊆ W, A.card = 9 → 2 ≤ (G.induce (A : Set V)).edgeFinset.card) →
    Half G W

theorem reduceHalf (pending : HalfRemaining) {G : Graph} {W : Bag}
    (size : W.card = 22) (tri : G.CliqueFree 3) (supp : Supported G W) : Half G W := by
  classical
  let S : Set Graph := {K | K.CliqueFree 3 ∧ Supported K W}
  obtain ⟨K,sub,hk⟩ := (Set.toFinite S).exists_le_maximal (a:=G) ⟨tri,supp⟩
  have sat : Saturated K W := fun H e t s => le_antisymm (hk.2 ⟨t,s⟩ e) e
  have t := hk.1.1
  have s := hk.1.2
  suffices z : Half K W by
    obtain ⟨H,w,n,l⟩ := z
    refine ⟨H,w,n,?_⟩
    have mono : e G H H ≤ e K H H :=
      Finset.sum_le_sum fun i _ => Finset.card_le_card fun j hj =>
        mem.mpr ⟨(mem.mp hj).1, sub (mem.mp hj).2⟩
    rw [edge_count,edge_count] at mono
    omega
  obtain ⟨v,hv,hi⟩ := Finset.exists_max_image W (deg K W) (Finset.card_pos.mp (by omega))
  by_cases low : deg K W v ≤ 5
  · exact SparseHalf.transfer size t (Low.five K t W size (fun i w => (hi i w).trans low))
  by_cases high : 9 ≤ deg K W v
  · exact high_degree size t (x:=v) high
  by_contra bad
  apply bad
  refine pending K W size t s sat v hv hi (by omega) (by omega) ?_ ?_
  · intro lim i w
    by_contra! h
    exact bad (sparse_of_low_vertex size t s sat (fun j p => (hi j p).trans lim) w (by omega))
  · intro A w k
    by_contra! h
    exact bad (nine_to_half size t w k (by omega))
end Rings22
#print Rings22.HalfRemaining
#print SparseHalf.Half
#print axioms Rings22.reduceHalf
#print axioms SparseHalf.nine_to_half
#print axioms SparseHalf.high_degree
#print axioms SparseHalf.two_neighbors
