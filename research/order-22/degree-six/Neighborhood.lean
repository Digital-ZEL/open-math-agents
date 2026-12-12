import Eight
/-! Local constraints around a degree-six vertex of a putative counterexample. -/
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W L : Finset V}

def NoFour (G : SimpleGraph V) (L : Finset V) : Prop :=
  ∀ U ⊆ L, U.card = 4 → e G U U ≠ 0

lemma smallNonneighbors (tri : G.CliqueFree 3) (no : NoFour G L) (x : V) (hx : x ∈ L) :
    L.card ≤ d G L x + 6 := by
  classical
  let R := (L \ near G L x).erase x
  have xl : x ∈ L \ near G L x := mem_sdiff.mpr ⟨hx,by simp⟩
  by_contra! h
  have ok : 6 ≤ R.card := by
    unfold R
    rw [card_erase_of_mem xl,card_sdiff_of_subset (show near G L x ⊆ L from filter_subset _ _)]
    unfold d at h
    omega
  obtain ⟨U,sub,u3,zero⟩ := sixRamsey tri ok
  have un : x ∉ U := fun a => notMem_erase x _ (sub a)
  have inL : U ⊆ L := sub.trans ((erase_subset _ _).trans sdiff_subset)
  have none : near G U x = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro i hi
    obtain ⟨iu,xi⟩ := mem.mp hi
    exact (mem_sdiff.mp (mem_of_mem_erase (sub iu))).2 (mem.mpr ⟨inL iu,xi⟩)
  apply no (insert x U) (insert_subset hx inL) (by rw [card_insert_of_notMem un,u3])
  rw [insertE G un,zero,d,none]
  simp

lemma ramseyNine (tri : G.CliqueFree 3) (no : NoFour G L) (size : L.card = 9) : False := by
  have reg (x : V) (hx : x ∈ L) : d G L x = 3 := by
    have low := smallNonneighbors tri no x hx
    by_contra! ne
    have large : 4 ≤ (near G L x).card := show 4 ≤ d G L x by omega
    obtain ⟨U,sub,sz⟩ := exists_subset_card_eq large
    exact no U (sub.trans (filter_subset _ _)) sz (edge_free G fun i hi j hj ij =>
      tri _ (is3Clique_triple_iff.mpr ⟨(mem.mp (sub hi)).2,(mem.mp (sub hj)).2,ij⟩))
  have eq := edge_count G L
  rw [e,sum_congr rfl reg,sum_const,smul_eq_mul,size] at eq
  omega

lemma nonadjacentPair (tri : G.CliqueFree 3) (h : 3 ≤ L.card) :
    ∃ U ⊆ L, U.card = 2 ∧ e G U U = 0 := by
  obtain ⟨S,sub,sz⟩ := exists_subset_card_eq h
  obtain ⟨x,hx,y,hy,ne,n⟩ : ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ ¬ G.Adj x y := by
    by_contra! all
    exact tri S ⟨fun i hi j hj neq => all i hi j hj neq,sz⟩
  have n' : ¬ G.Adj y x := fun t => n t.symm
  exact ⟨{x,y},insert_subset (sub hx) (singleton_subset_iff.mpr (sub hy)),
    by simp [ne],edge_free G (by simp [n,n'])⟩

theorem pivotBudget (sz : W.card = 22) (tri : G.CliqueFree 3) (bad : ¬ Half G W)
    (cap : ∀ i ∈ W, d G W i ≤ 6) {v : V} (vw : v ∈ W) (deg : d G W v = 6) :
    let A := near G W v
    let T := (W \ A).erase v
    T.card = 15 ∧ e G T A ≤ 30 ∧ (T.filter (fun i => d G A i = 0)).card ≤ 2 ∧
    (∀ i ∈ T, d G T i + d G A i = d G W i) ∧
    (∀ U ⊆ T, U.card = 5 → 20 ≤ e G U U + 2 * e G U A) ∧
    (e G T A = 30 → ∀ i ∈ A, d G W i = 6) := by
  classical
  let A := near G W v
  let B := W \ A
  let T := B.erase v
  have aw : A ⊆ W := filter_subset _ _
  have a6 : A.card = 6 := deg
  have vb : v ∈ B := mem_sdiff.mpr ⟨vw,by simp [A]⟩
  have sub : T ⊆ W \ A := erase_subset _ _
  have a0 : e G A A = 0 := edge_free G fun _ hi _ hj ij =>
    tri _ (is3Clique_triple_iff.mpr ⟨(mem.mp hi).2,(mem.mp hj).2,ij⟩)
  have total : e G T A + 6 = e G A W := by
    have split : e G A A + e G A B = e G A W := by
      rw [e,e,e,← sum_add_distrib]
      exact sum_congr rfl fun i _ => splitDegree G aw i
    have full : near G A v = A := filter_true_of_mem fun _ h => (mem.mp h).2
    have va : d G A v = 6 := (congrArg card full).trans a6
    rw [a0,zero_add,swap G A B,e,← add_sum_erase B _ vb,va,add_comm] at split
    exact split
  have lim : e G A W ≤ 36 := by
    have h := sum_le_sum (s:=A) (fun i hi => cap i (aw hi))
    rw [sum_const,smul_eq_mul,a6] at h
    exact h
  refine ⟨?_,show e G T A ≤ 30 by omega,?_,?_,?_,?_⟩
  · change (B.erase v).card = 15
    rw [card_erase_of_mem vb,show B.card = 16 by unfold B; rw [card_sdiff_of_subset aw,sz,a6]]
  · let Z := T.filter (fun i => d G A i = 0)
    change Z.card ≤ 2
    by_contra! big
    obtain ⟨U,uz,u2,u0⟩ := nonadjacentPair tri big
    have ub : U ⊆ W \ A := uz.trans ((filter_subset _ _).trans sub)
    have sep : Disjoint U A := disjoint_left.mpr fun _ h => (mem_sdiff.mp (ub h)).2
    have ua : e G U A = 0 := sum_eq_zero fun _ hi => (mem_filter.mp (uz hi)).2
    have zero : e G (U ∪ A) (U ∪ A) = 0 := by rw [unionE G sep,u0,a0,ua]
    have free : ∀ i ∈ U ∪ A, ∀ j ∈ U ∪ A, ¬ G.Adj i j := by
      intro i hi j hj ij
      have pos : 0 < d G (U ∪ A) i := card_pos.mpr ⟨j,mem.mpr ⟨hj,ij⟩⟩
      have q : 0 < e G (U ∪ A) (U ∪ A) := sum_pos' (fun _ _ => Nat.zero_le _) ⟨i,hi,pos⟩
      omega
    have uw := union_subset (ub.trans sdiff_subset) aw
    have eight : (U ∪ A).card = 8 := by rw [card_union_of_disjoint sep,u2,a6]
    apply bad
    apply eight_to_half sz tri uw eight free
    have h := sum_le_sum (s:=U ∪ A) (fun i hi => cap i (uw hi))
    rw [sum_const,smul_eq_mul,eight] at h
    exact h.trans (by decide)
  · intro i hi
    have non : ¬ G.Adj i v := fun iv => (mem_sdiff.mp (sub hi)).2 (mem.mpr ⟨sdiff_subset (sub hi),iv.symm⟩)
    have eq : near G T i = near G B i := by
      ext j
      by_cases jv : j = v
      · simp [jv,non]
      · simp [T,jv]
    exact (add_comm _ _).trans ((congrArg (d G A i + ·) (congrArg card eq)).trans (splitDegree G aw i))
  · intro U ut u5
    have ub := ut.trans sub
    have sep : Disjoint U A := disjoint_left.mpr fun _ h => (mem_sdiff.mp (ub h)).2
    have t := dense_of_no_half bad (U ∪ A) (union_subset (ub.trans sdiff_subset) aw)
      (by rw [card_union_of_disjoint sep,u5,a6])
    rw [unionE G sep,a0,add_zero] at t
    exact t
  · intro eq i hi
    change i ∈ A at hi
    change e G T A = 30 at eq
    have l := sum_le_sum (s:=A.erase i) (fun j hj => cap j (aw (mem_of_mem_erase hj)))
    rw [sum_const,smul_eq_mul,card_erase_of_mem hi,a6] at l
    have h : e G A W = 36 := by omega
    rw [e,← add_sum_erase _ _ hi] at h
    have := cap i (aw hi)
    omega
end SparseHalf
