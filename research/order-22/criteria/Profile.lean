import Eight

namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W : Finset V}

/-- A degree-eight vertex has a neighborhood of total degree at least 55
in any putative counterexample. -/
theorem eightNeighborhood (size : W.card = 22) (tri : G.CliqueFree 3) (bad : ¬ Half G W)
    (v : V) (vw : v ∈ W) (deg : d G W v = 8) :
    55 ≤ ∑ i ∈ near G W v, d G W i := by
  classical
  let A := near G W v
  have aw : A ⊆ W := filter_subset _ _
  have free : ∀ i ∈ A, ∀ j ∈ A, ¬ G.Adj i j := fun _ hi _ hj ij =>
    tri _ (is3Clique_triple_iff.mpr ⟨(mem.mp hi).2,(mem.mp hj).2,ij⟩)
  have lower := (eightBudget size tri bad aw deg free).1
  have full : near G A v = A := filter_true_of_mem fun _ h => (mem.mp h).2
  have d8 : d G A v = 8 := (congrArg card full).trans deg
  have out : v ∈ W \ A := mem_sdiff.mpr ⟨vw,by simp [A]⟩
  have extra : 4 ≤ excess G (W \ A) A := by
    unfold excess
    rw [← add_sum_erase _ _ out,d8]
    omega
  rw [swap] at lower
  have h : e G A (W \ A) ≤ e G A W :=
    sum_le_sum fun _ _ => card_le_card (filter_subset_filter _ sdiff_subset)
  change 55 ≤ e G A W
  omega

/-- Necessary conditions only. Edge counts in FloorAt are undirected. -/
def Profile (G : SimpleGraph V) (W : Finset V) : Prop :=
  FloorAt G W 10 6 ∧
  (∀ A ⊆ W, A.card = 8 → (∀ i ∈ A, ∀ j ∈ A, ¬ G.Adj i j) →
    51 + excess G (W \ A) A ≤ e G (W \ A) A ∧
    (∀ x ∈ W \ A, d G A x = 2 → 52 + excess G (W \ A) A ≤ e G (W \ A) A)) ∧
  (∀ v ∈ W, d G W v = 8 → 55 ≤ ∑ i ∈ near G W v, d G W i) ∧
  ((∀ i ∈ W, d G W i ≤ 6) →
    FloorAt G W 8 1 ∧ FloorAt G W 9 3 ∧
    ((∀ i ∈ W, d G W i = 6) ∨ (FloorAt G W 10 7 ∧ FloorAt G W 9 4)))

theorem necessary (size : W.card = 22) (tri : G.CliqueFree 3) (bad : ¬ Half G W) :
    Profile G W := by
  classical
  refine ⟨floorTen size tri bad,fun _ => eightBudget size tri bad,
    eightNeighborhood size tri bad,?_⟩
  intro cap
  refine ⟨?_,sixProfile size tri cap bad⟩
  intro A aw a8
  by_contra! few
  have free : ∀ i ∈ A, ∀ j ∈ A, ¬ G.Adj i j := by
    intro i hi j hj ij
    have a : 1 ≤ d G A i := card_pos.mpr ⟨j,mem.mpr ⟨hj,ij⟩⟩
    have pos : 0 < e G A A := sum_pos' (fun _ _ => Nat.zero_le _) ⟨i,hi,a⟩
    rw [edge_count] at few pos
    omega
  apply bad
  apply eight_to_half size tri aw a8 free
  have z := sum_le_sum (s:=A) (fun i h => cap i (aw h))
  rw [sum_const,smul_eq_mul,a8] at z
  exact z.trans (by decide)

end SparseHalf
