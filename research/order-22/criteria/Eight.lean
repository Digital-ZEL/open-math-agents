import Six
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W A B L : Finset V}

lemma sixRamsey (tri : G.CliqueFree 3) (large : 6 ≤ L.card) :
    ∃ U ⊆ L, U.card = 3 ∧ e G U U = 0 := by
  classical
  by_cases h : ∃ i ∈ L, 3 ≤ d G L i
  · obtain ⟨v,_,n⟩ := h
    obtain ⟨U,sub,sz⟩ := exists_subset_card_eq n
    exact ⟨U,sub.trans (filter_subset _ _),sz,edge_free G fun i hi j hj ij =>
      tri _ (is3Clique_triple_iff.mpr ⟨(mem.mp (sub hi)).2,(mem.mp (sub hj)).2,ij⟩)⟩
  push Not at h
  obtain ⟨v,hv⟩ := card_pos.mp (show 0 < L.card by omega)
  let R := (L \ near G L v).erase v
  have vl : v ∈ L \ near G L v := mem_sdiff.mpr ⟨hv,by simp⟩
  have r3 : 3 ≤ R.card := by
    have z := h v hv
    unfold d at z
    unfold R
    rw [card_erase_of_mem vl,card_sdiff_of_subset (show near G L v ⊆ L from filter_subset _ _)]
    omega
  obtain ⟨T,tr,t3⟩ := exists_subset_card_eq r3
  obtain ⟨x,hx,y,hy,ne,non⟩ : ∃ x ∈ T, ∃ y ∈ T, x ≠ y ∧ ¬ G.Adj x y := by
    by_contra! all
    exact tri T ⟨fun i hi j hj n => all i hi j hj n,t3⟩
  have prop (i : V) (hi : i ∈ T) : i ≠ v ∧ i ∈ L ∧ ¬ G.Adj v i := by
    obtain ⟨n,hs⟩ := mem_erase.mp (tr hi)
    obtain ⟨il,no⟩ := mem_sdiff.mp hs
    exact ⟨n,il,fun a => no (mem.mpr ⟨il,a⟩)⟩
  obtain ⟨xv,xl,vx⟩ := prop x hx
  obtain ⟨yv,yl,vy⟩ := prop y hy
  refine ⟨{v,x,y},insert_subset hv (insert_subset xl (singleton_subset_iff.mpr yl)),by simp [Ne.symm xv,Ne.symm yv,ne],edge_free G ?_⟩
  have xv' : ¬ G.Adj x v := fun a => vx a.symm
  have yv' : ¬ G.Adj y v := fun a => vy a.symm
  have yx : ¬ G.Adj y x := fun a => non a.symm
  simp [vx,vy,non,xv',yv',yx]

lemma cheapTriple (tri : G.CliqueFree 3) (bad : ¬ Half G W)
    (aw : A ⊆ W) (a8 : A.card = 8) (z : e G A A = 0)
    (lb : L ⊆ W \ A) (cheap : ∀ i ∈ L, d G A i ≤ 3) : L.card ≤ 5 := by
  classical
  by_contra! many
  obtain ⟨U,ul,u3,u0⟩ := sixRamsey tri many
  have sep : Disjoint U A := disjoint_left.mpr fun _ h => (mem_sdiff.mp (lb (ul h))).2
  have total := dense_of_no_half bad (U ∪ A)
    (union_subset ((ul.trans lb).trans sdiff_subset) aw)
    (by rw [card_union_of_disjoint sep,u3,a8])
  rw [unionE G sep,z,u0] at total
  have cost := sum_le_sum (s:=U) (fun i hi => cheap i (ul hi))
  rw [sum_const,smul_eq_mul,u3] at cost
  change e G U A ≤ _ at cost
  omega

lemma paired (size : W.card = 22) (tri : G.CliqueFree 3) (bad : ¬ Half G W)
    (aw : A ⊆ W) (a8 : A.card = 8) (z : e G A A = 0)
    {x y : V} (hx : x ∈ W \ A) (hy : y ∈ W \ A) (ne : y ≠ x)
    (two : d G A x = 2) (cheap : d G A y ≤ 3) : G.Adj x y ∧ d G A y = 3 := by
  classical
  obtain ⟨xw,xa⟩ := mem_sdiff.mp hx
  obtain ⟨yw,ya⟩ := mem_sdiff.mp hy
  have out : y ∉ insert x A := by simp [ne,ya]
  have t := floorTen size tri bad (insert y (insert x A)) (insert_subset yw (insert_subset xw aw))
    (by rw [card_insert_of_notMem out,card_insert_of_notMem xa,a8])
  rw [insertE G out,insertE G xa,z,two] at t
  have f : d G (insert x A) y = (if G.Adj y x then 1 else 0) + d G A y := by
    rw [d,near,card_filter,sum_insert xa,d,near,card_filter]
  split at f
  · exact ⟨by rename_i h; exact h.symm,by omega⟩
  · omega

noncomputable def excess (G : SimpleGraph V) (B A : Finset V) :=
  ∑ i ∈ B, (d G A i - 4)

/-- A sparse half is forced unless the eight independent vertices have at
least 51 incident edges, with an extra unit required if a two-neighbor exists. -/
theorem eightBudget (size : W.card = 22) (tri : G.CliqueFree 3) (bad : ¬ Half G W)
    (aw : A ⊆ W) (a8 : A.card = 8) (free : ∀ i ∈ A, ∀ j ∈ A, ¬ G.Adj i j) :
    51 + excess G (W \ A) A ≤ e G (W \ A) A ∧ (∀ x ∈ W \ A, d G A x = 2 → 52 + excess G (W \ A) A ≤ e G (W \ A) A) := by
  classical
  let B := W \ A
  let L := B.filter (fun i => d G A i ≤ 3)
  have b14 : B.card = 14 := by unfold B; rw [card_sdiff_of_subset aw,size,a8]
  have lb : L ⊆ B := filter_subset _ _
  have cheap : ∀ i ∈ L, d G A i ≤ 3 := fun _ h => (mem_filter.mp h).2
  have z := edge_free G free
  have high : (14-L.card)*4 + excess G B A ≤ e G (B \ L) A := by
    have high4 (i : V) (hi : i ∈ B \ L) : 4 ≤ d G A i :=
      Nat.lt_of_not_ge fun l => (mem_sdiff.mp hi).2 (mem_filter.mpr ⟨(mem_sdiff.mp hi).1,l⟩)
    have h := sum_le_sum (s:=B \ L) (fun i hi => show 4 + (d G A i - 4) ≤ d G A i from by
      have := high4 i hi
      omega)
    rw [sum_add_distrib,sum_const,smul_eq_mul,card_sdiff_of_subset lb,b14] at h
    have z : (∑ i ∈ L, (d G A i - 4)) = 0 := sum_eq_zero fun i hi => by
      have := cheap i hi
      omega
    unfold excess
    rw [← sum_sdiff lb,z,add_zero]
    exact h
  have splitE : e G B A = e G (B \ L) A + e G L A := (sum_sdiff lb).symm
  have tight (x : V) (xb : x ∈ B) (two : d G A x = 2) : 52 + excess G B A ≤ e G B A := by
    have xl : x ∈ L := mem_filter.mpr ⟨xb,by omega⟩
    have p (y : V) (hy : y ∈ L.erase x) : G.Adj x y ∧ d G A y = 3 :=
      paired size tri bad aw a8 z xb (lb (mem_of_mem_erase hy)) (mem_erase.mp hy).1 two
        (cheap y (mem_of_mem_erase hy))
    have few : (L.erase x).card ≤ 2 := by
      by_contra! many
      obtain ⟨U,sub,u3⟩ := exists_subset_card_eq many
      have no : e G U U = 0 := edge_free G fun i hi j hj ij =>
        tri _ (is3Clique_triple_iff.mpr ⟨(p i (sub hi)).1,(p j (sub hj)).1,ij⟩)
      have sep : Disjoint U A := disjoint_left.mpr fun _ h =>
        (mem_sdiff.mp (lb (mem_of_mem_erase (sub h)))).2
      have t := dense_of_no_half bad (U ∪ A)
        (union_subset (((sub.trans (erase_subset _ _)).trans lb).trans sdiff_subset) aw)
        (by rw [card_union_of_disjoint sep,u3,a8])
      have sum : e G U A = 9 := by
        unfold e
        rw [sum_congr rfl (fun i hi => (p i (sub hi)).2),sum_const,smul_eq_mul,u3]
      rw [unionE G sep,no,z,sum] at t
      omega
    have cost : e G L A = 2 + (L.erase x).card * 3 := by
      unfold e
      rw [← add_sum_erase L _ xl,two,sum_congr rfl (fun i hi => (p i hi).2),sum_const,smul_eq_mul]
    rw [card_erase_of_mem xl] at few cost
    omega
  refine ⟨?_,tight⟩
  change 51 + excess G B A ≤ e G B A
  by_cases h : ∃ x ∈ B, d G A x = 2
  · obtain ⟨x,xb,hx⟩ := h
    have := tight x xb hx
    omega
  push Not at h
  have low (x : V) (xl : x ∈ L) : 3 ≤ d G A x := by
    obtain ⟨xw,xa⟩ := mem_sdiff.mp (lb xl)
    have := two_neighbors size tri bad aw a8 free xw xa
    have := h x (lb xl)
    omega
  have total := sum_le_sum low
  rw [sum_const,smul_eq_mul] at total
  change _ ≤ e G L A at total
  have := cheapTriple tri bad aw a8 z lb cheap
  omega

theorem eight_to_half (size : W.card = 22) (tri : G.CliqueFree 3) (aw : A ⊆ W)
    (a8 : A.card = 8) (free : ∀ i ∈ A, ∀ j ∈ A, ¬ G.Adj i j)
    (budget : (∑ i ∈ A, d G W i) ≤ 50) : Half G W := by
  classical
  by_contra bad
  have l := (eightBudget size tri bad aw a8 free).1
  rw [swap] at l
  have h := sum_le_sum (s:=A) (fun i _ => show d G (W \ A) i ≤ d G W i from
    card_le_card (filter_subset_filter _ sdiff_subset))
  exact (by unfold e at l; omega)
end SparseHalf
