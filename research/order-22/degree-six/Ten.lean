import CutToHalf

/-! On 22 vertices, a ten-set spanning at most five edges forces a sparse half. -/
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W A B : Finset V}

lemma splitDegree (G : SimpleGraph V) (aw : A ⊆ W) (v : V) :
    d G A v + d G (W \ A) v = d G W v := by
  classical
  unfold d near
  rw [card_filter,card_filter,card_filter,add_comm,sum_sdiff aw]

lemma tenLower (size : W.card = 22) (tri : G.CliqueFree 3) (bad : ¬ Half G W)
    (aw : A ⊆ W) (a10 : A.card = 10) : 10 ≤ e G A A := by
  classical
  by_contra! few
  let B := W \ A
  have big := dense_of_no_half bad
  have b12 : B.card = 12 := by unfold B; rw [card_sdiff_of_subset aw,size,a10]
  have lower (i : V) (hi : i ∈ B) : 6 ≤ d G A i := by
    obtain ⟨iw,out⟩ := mem_sdiff.mp hi
    have t := big (insert i A) (insert_subset iw aw) (by rw [card_insert_of_notMem out,a10])
    rw [insertE G out] at t
    omega
  have z : e G B B = 0 := by
    apply edge_free
    intro i hi j hj ij
    have := lower i hi
    have := lower j hj
    have := edgeBound tri A ij
    omega
  have := big B sdiff_subset (by omega)
  omega

/-- The complement of a ten-set with at most five edges would need at least
thirteen edges. Every vertex has at most three neighbors in this complement. -/
theorem ten_to_half (size : W.card = 22) (tri : G.CliqueFree 3) (aw : A ⊆ W)
    (a10 : A.card = 10) (few : (G.induce (A : Set V)).edgeFinset.card ≤ 5) :
    Half G W := by
  classical
  by_contra bad
  let B := W \ A
  have bw : B ⊆ W := sdiff_subset
  have sep : Disjoint A B := disjoint_sdiff_self_right
  have b12 : B.card = 12 := by unfold B; rw [card_sdiff_of_subset aw,size,a10]
  have big := dense_of_no_half bad
  have a : e G A A ≤ 10 := by rw [edge_count]; omega
  have b : 24 < e G B B := by
    by_contra! le
    have lower12 : Dense G W 12 24 :=
      gain (t:=2) big 20 (fun S h k => big S h (by omega)) (by decide)
    exact ten tri big lower12 aw bw sep a10 b12 (by omega)
  have cross (i : V) (hi : i ∈ B) : 5 ≤ d G A i := by
    obtain ⟨iw,out⟩ := mem_sdiff.mp hi
    have t := big (insert i A) (insert_subset iw aw) (by rw [card_insert_of_notMem out,a10])
    rw [insertE G out] at t
    omega
  have cap (i : V) (hi : i ∈ B) : d G B i ≤ 3 := by
    have u : d G W i < 9 := lt_of_not_ge (fun h => bad (high_degree size tri (x:=i) h))
    have s : d G A i + d G B i = d G W i := splitDegree G aw i
    have := cross i hi
    omega
  obtain ⟨v,hv,dv⟩ : ∃ v ∈ B, d G B v = 3 := by
    by_contra! h
    have z := sum_le_sum (s:=B) (fun i hi => show d G B i ≤ 2 from by
      have := cap i hi
      have := h i hi
      omega)
    rw [sum_const,smul_eq_mul,b12] at z
    exact (not_le_of_gt b) z
  let T := near G A v
  have ta : T ⊆ A := filter_subset _ _
  have five : T.card = 5 := by
    have u : d G W v < 9 := lt_of_not_ge (fun h => bad (high_degree size tri (x:=v) h))
    have s : d G A v + d G B v = d G W v := splitDegree G aw v
    have := cross v hv
    change d G A v = 5
    omega
  have alt (i : V) (hi : i ∈ B) (j : V) (hj : j ∈ B) (ij : G.Adj i j) :
      d G T i + d G T j = 5 := by
    have di := cross i hi
    have dj := cross j hj
    have sub : near G A i ∪ near G A j ⊆ A := union_subset (filter_subset _ _) (filter_subset _ _)
    have all := eq_of_subset_of_card_le sub (by
      rw [card_union_of_disjoint (disj tri A ij),a10]
      unfold d at di dj
      omega)
    have cover : near G T i ∪ near G T j = T := by
      apply Subset.antisymm (union_subset (filter_subset _ _) (filter_subset _ _))
      intro k kt
      have ka := ta kt
      rw [← all] at ka
      exact (mem_union.mp ka).elim (fun h => mem_union_left _ (mem.mpr ⟨kt,(mem.mp h).2⟩))
        (fun h => mem_union_right _ (mem.mpr ⟨kt,(mem.mp h).2⟩))
    unfold d
    rw [← card_union_of_disjoint (disj tri T ij),cover,five]
  let L := B.filter (fun i => d G T i ≤ 2)
  let H := B \ L
  have lb : L ⊆ B := filter_subset _ _
  have hb : H ⊆ B := sdiff_subset
  have low (i : V) (hi : i ∈ L) : d G T i ≤ 2 := (mem_filter.mp hi).2
  have high (i : V) (hi : i ∈ H) : 3 ≤ d G T i :=
    Nat.lt_of_not_ge (fun h => (mem_sdiff.mp hi).2 (mem_filter.mpr ⟨hb hi,h⟩))
  have across (i : V) (hi : i ∈ H) : d G B i = d G L i := by
    apply congrArg card
    ext j
    simp only [mem]
    constructor
    · rintro ⟨jb,ij⟩
      have := high i hi
      have := alt i (hb hi) j jb ij
      exact ⟨mem_filter.mpr ⟨jb,by omega⟩,ij⟩
    · exact fun h => ⟨lb h.1,h.2⟩
  have many : 5 ≤ L.card := by
    have s : e G B B = e G H B + e G L B := (sum_sdiff lb).symm
    have z : e G H B = e G L H := (sum_congr rfl across).trans (swap G H L)
    have lower : e G L H ≤ e G L B :=
      sum_le_sum fun _ _ => card_le_card (filter_subset_filter _ hb)
    have upper := sum_le_sum (s:=L) (fun i hi => cap i (lb hi))
    rw [sum_const,smul_eq_mul] at upper
    change e G L B ≤ _ at upper
    omega
  let Z := near G B v
  have zero (i : V) (hi : i ∈ Z) : d G T i = 0 := by
    have z := edgeBound tri T (mem.mp hi).2
    have full : d G T v = 5 :=
      (congrArg card (show near G T v = T from filter_true_of_mem fun _ h => (mem.mp h).2)).trans five
    omega
  have zl : Z ⊆ L := fun i hi => mem_filter.mpr ⟨(mem.mp hi).1,by rw [zero i hi]; decide⟩
  have z3 : Z.card = 3 := dv
  obtain ⟨U,zu,ul,u5⟩ := exists_subsuperset_card_eq zl (by omega) many
  have u0 : e G U U = 0 := by
    apply edge_free
    intro i hi j hj ij
    have := low i (ul hi)
    have := low j (ul hj)
    have := alt i (lb (ul hi)) j (lb (ul hj)) ij
    omega
  have t0 : e G T T = 0 := edge_free G fun i hi j hj ij =>
    tri _ (is3Clique_triple_iff.mpr ⟨(mem.mp hi).2,(mem.mp hj).2,ij⟩)
  have cost : e G U T ≤ 4 := by
    have z := sum_le_sum (s:=U \ Z) (fun i hi => low i (ul (mem_sdiff.mp hi).1))
    rw [sum_const,smul_eq_mul,card_sdiff_of_subset zu,u5,z3] at z
    unfold e
    rw [← sum_sdiff zu,sum_eq_zero zero,add_zero]
    exact z
  have dis := sep.symm.mono (ul.trans lb) ta
  have lower := tenLower size tri bad (union_subset ((ul.trans lb).trans bw) (ta.trans aw))
    (by rw [card_union_of_disjoint dis,u5,five])
  rw [unionE G dis,u0,t0] at lower
  omega
end SparseHalf
