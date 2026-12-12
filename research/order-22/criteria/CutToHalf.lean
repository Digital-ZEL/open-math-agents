import Mathlib
/-!
# A cut-to-sparse-half implication at order 22

A triangle-free graph with a coloring losing at most 17 edges contains
an induced 11-vertex subgraph with at most nine edges. This file uses
only Mathlib. The coloring is a hypothesis.
-/
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*}
noncomputable def near (G : SimpleGraph V) (A : Finset V) (x : V) := A.filter (G.Adj x)
noncomputable def d (G : SimpleGraph V) (A : Finset V) (x : V) := (near G A x).card
noncomputable def e (G : SimpleGraph V) (A B : Finset V) := ∑ i ∈ A, d G B i
def Dense (G : SimpleGraph V) (W : Finset V) (k m : ℕ) :=
  ∀ A ⊆ W, k ≤ A.card → m ≤ e G A A
variable {G : SimpleGraph V} {W A B T : Finset V} {x y : V}
@[simp] lemma mem : y ∈ near G A x ↔ y ∈ A ∧ G.Adj x y := mem_filter
lemma swap (G : SimpleGraph V) (A B : Finset V) : e G A B = e G B A := by
  simp only [e,d,near,card_filter]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [G.adj_comm j i]

lemma edge_count (G : SimpleGraph V) (A : Finset V) :
    e G A A = 2 * (G.induce (A : Set V)).edgeFinset.card := by
  let H := G.induce (A : Set V)
  have row (i : ↥(A : Set V)) : d G A i.val = H.degree i := by
    rw [d,near,card_filter,Finset.sum_subtype A (fun _ => Iff.rfl)]
    change (∑ j, if H.Adj i j then (1 : ℕ) else 0) = H.degree i
    rw [← sum_filter,← neighborFinset_eq_filter,sum_const,nsmul_eq_mul,mul_one,
      card_neighborFinset_eq_degree]
    simp
  unfold e
  rw [Finset.sum_subtype A (fun _ => Iff.rfl)]
  simp_rw [row]
  exact H.sum_degrees_eq_twice_card_edges

lemma unionE (G : SimpleGraph V) (sep : Disjoint A B) :
    e G (A ∪ B) (A ∪ B) = e G A A + e G B B + 2 * e G A B := by
  have split (T : Finset V) : e G (A ∪ B) T = e G A T + e G B T := sum_union sep
  rw [split,swap G A (A ∪ B),swap G B (A ∪ B),split,split,swap G B A]
  omega

lemma insertE (G : SimpleGraph V) (hx : x ∉ A) :
    e G (insert x A) (insert x A) = e G A A + 2 * d G A x := by
  have eq := unionE G (show Disjoint {x} A from disjoint_singleton_left.mpr hx)
  have z : e G {x} {x} = 0 := by simp only [e,d,near,card_filter,sum_singleton]; simp
  rw [singleton_union,z,zero_add] at eq
  simpa only [e,sum_singleton] using eq

lemma eraseE (G : SimpleGraph V) (hx : x ∈ A) :
    e G A A = e G (A.erase x) (A.erase x) + 2 * d G A x := by
  have h := insertE G (notMem_erase x A)
  have same : near G (A.erase x) x = near G A x := by
    ext i
    by_cases z : i=x
    · simp [z]
    · simp [z]
  simpa only [insert_erase hx,d,same] using h

lemma edge_free (G : SimpleGraph V) (z : ∀ i ∈ A, ∀ j ∈ A, ¬ G.Adj i j) :
    e G A A = 0 := by
  simp only [e,d,near,card_filter]
  exact sum_eq_zero fun i hi => sum_eq_zero fun j hj => by simp [z i hi j hj]

lemma gain {k m t : ℕ} (big : Dense G W k m)
    (floorN : ℕ) (floorE : Dense G W (k+1) floorN) (lim : (t-1)*(k+1) < floorN) :
    Dense G W (k+1) (m+2*t) := by
  classical
  intro S sw size
  obtain ⟨U,sub,sz⟩ := exists_subset_card_eq size
  have core : floorN ≤ e G U U := floorE U (sub.trans sw) (by omega)
  have high : ∃ i ∈ U, t ≤ d G U i := by
    by_contra! all
    have l := sum_le_sum (s:=U) (fun i hi => show d G U i ≤ t-1 by have := all i hi; omega)
    rw [sum_const,sz,smul_eq_mul,mul_comm] at l
    unfold e at core
    omega
  obtain ⟨i,hi,high⟩ := high
  have down := big (U.erase i) ((erase_subset _ _).trans (sub.trans sw))
    (by rw [card_erase_of_mem hi,sz]; omega)
  have cnt := eraseE G hi
  have mono : e G U U ≤ e G S S := by
    apply le_trans _ (sum_le_sum_of_subset (f:=d G S) sub)
    exact sum_le_sum fun i _ => card_le_card (filter_subset_filter _ sub)
  omega

lemma disj (tri : G.CliqueFree 3) (A : Finset V) (xy : G.Adj x y) :
    Disjoint (near G A x) (near G A y) := by
  exact disjoint_left.mpr fun _ p q =>
    tri _ (is3Clique_triple_iff.mpr ⟨xy,(mem.mp p).2,(mem.mp q).2⟩)

lemma edgeBound (tri : G.CliqueFree 3) (A : Finset V) (xy : G.Adj x y) :
    d G A x + d G A y ≤ A.card := by
  unfold d
  rw [← card_union_of_disjoint (disj tri A xy)]
  exact card_le_card (union_subset (filter_subset _ _) (filter_subset _ _))

lemma nine (tri : G.CliqueFree 3) (big : Dense G W 11 20)
    (aw : A ⊆ W) (bw : B ⊆ W) (sep : Disjoint A B)
    (a9 : A.card = 9) (b13 : B.card = 13) (small : e G A A ≤ 2) : False := by
  classical
  let L := B.filter (fun i => d G A i ≤ 4)
  have clique (i : V) (hi : i ∈ L) (j : V) (hj : j ∈ L) (ne : i ≠ j) : G.Adj i j := by
    by_contra non
    obtain ⟨ib,di⟩ := mem_filter.mp hi
    obtain ⟨jb,dj⟩ := mem_filter.mp hj
    have ia := disjoint_right.mp sep ib
    have ja := disjoint_right.mp sep jb
    have outside : i ∉ insert j A := by simp [ne,ia]
    have l := big (insert i (insert j A)) (insert_subset (bw ib) (insert_subset (bw jb) aw))
      (by rw [card_insert_of_notMem outside,card_insert_of_notMem ja,a9])
    have same : near G (insert j A) i = near G A i := by
      ext x
      by_cases xj : x=j
      · simp [xj,non]
      · simp [xj]
    rw [insertE _ outside,insertE _ ja,show d G (insert j A) i = d G A i from congrArg card same] at l
    omega
  have few : L.card ≤ 2 := by
    by_contra! h
    obtain ⟨S,sub,sz⟩ := exists_subset_card_eq (show 3 ≤ L.card by omega)
    exact tri S ⟨fun i hi j hj ne => clique i (sub hi) j (sub hj) ne,sz⟩
  have low : e G (B \ L) (B \ L) = 0 := by
    have high (i : V) (hi : i ∈ B \ L) : 4 < d G A i :=
      lt_of_not_ge fun h => (mem_sdiff.mp hi).2 (mem_filter.mpr ⟨(mem_sdiff.mp hi).1,h⟩)
    apply edge_free
    intro i hi j hj adj
    have := high i hi
    have := high j hj
    have := edgeBound tri A adj
    omega
  have t := big (B \ L) (sdiff_subset.trans bw) (by
    rw [card_sdiff_of_subset (show L ⊆ B from filter_subset _ _)]
    omega)
  omega

lemma thirteen (small : Dense G W 11 20) (tri : G.CliqueFree 3) (big : Dense G W 12 24)
    (bw : B ⊆ W) (b13 : B.card = 13) : 32 ≤ e G B B := by
  classical
  by_contra! h
  have base : Dense G W 13 24 := fun A h l => big A h (by omega)
  have mid := gain (t:=2) big 24 base (by decide)
  have l := gain (t:=3) big 28 mid (by decide) B bw b13.ge
  obtain ⟨k,hk⟩ : ∃ k, e G B B = 2*k := ⟨_,edge_count G B⟩
  have eq : e G B B = 30 := by omega
  have lim (i : V) (hi : i ∈ B) : d G B i ≤ 3 := by
    have t := big (B.erase i) ((erase_subset _ _).trans bw) (by rw [card_erase_of_mem hi,b13])
    have := eraseE G hi
    omega
  let L := B.filter (fun i => d G B i = 3)
  have many : 3 ≤ L.card := by
    have point (i : V) (hi : i ∈ B) : d G B i ≤ 2 + (if d G B i = 3 then 1 else 0) := by
      have := lim i hi
      split <;> omega
    have z := sum_le_sum point
    rw [sum_add_distrib,sum_const,b13,smul_eq_mul,← card_filter] at z
    unfold e at eq
    unfold L
    omega
  obtain ⟨S,sub,sz⟩ := exists_subset_card_eq many
  refine tri S ⟨?_,sz⟩
  intro i hi j hj ne
  by_contra n
  obtain ⟨ib,di⟩ := mem_filter.mp (sub hi)
  obtain ⟨jb,dj⟩ := mem_filter.mp (sub hj)
  have je := mem_erase.mpr ⟨Ne.symm ne,jb⟩
  have t := small ((B.erase i).erase j) ((erase_subset _ _).trans ((erase_subset _ _).trans bw))
    (by rw [card_erase_of_mem je,card_erase_of_mem ib,b13])
  have z : near G (B.erase i) j = near G B j := by
    ext w
    by_cases wi : w=i
    · have no : ¬ G.Adj j i := fun a => n a.symm
      simp [wi,no]
    · simp [wi]
  have same : d G (B.erase i) j = d G B j := congrArg card z
  rw [eraseE G ib,eraseE G je,same] at eq
  omega
end SparseHalf
/-! A 10–12 cut with at most 17 internal edges forces a sparse half. -/
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W A B T : Finset V}

lemma regular12 (big : Dense G W 11 20) (bw : B ⊆ W) (sz : B.card = 12)
    (cost : e G B B = 24) : ∀ i ∈ B, d G B i = 2 := by
  classical
  have lim : ∀ i ∈ B, d G B i ≤ 2 := by
    intro i hi
    have t := big (B.erase i) ((erase_subset _ _).trans bw) (by rw [card_erase_of_mem hi,sz])
    have := eraseE G hi
    omega
  intro i hi
  have a := sum_le_sum (s:=B.erase i) (fun j hj => lim j (mem_of_mem_erase hj))
  rw [sum_const,smul_eq_mul,card_erase_of_mem hi,sz] at a
  unfold e at cost
  rw [← add_sum_erase B _ hi] at cost
  have := lim i hi
  omega

lemma cheap_side (sz : B.card = 12) (reg : ∀ i ∈ B, d G B i = 2)
    (t5 : T.card = 5)
    (alternate : ∀ i ∈ B, ∀ j ∈ B, G.Adj i j → d G T i + d G T j = 5)
    (pivot : ∃ b ∈ B, near G T b = T)
    (tri : G.CliqueFree 3) :
    ∃ L ⊆ B, L.card = 6 ∧ e G L L = 0 ∧ e G L T ≤ 8 := by
  classical
  let L := B.filter (fun i => d G T i ≤ 2)
  let H := B \ L
  have low := show ∀ i ∈ L, d G T i ≤ 2 from fun _ h => (mem_filter.mp h).2
  have high : ∀ i ∈ H, 2 < d G T i := by
    intro i h
    obtain ⟨ib,n⟩ := mem_sdiff.mp h
    exact lt_of_not_ge fun d => n (mem_filter.mpr ⟨ib,d⟩)
  have lb : L ⊆ B := filter_subset _ _
  have hb : H ⊆ B := sdiff_subset
  have fromL (i : V) (hi : i ∈ L) : d G H i = 2 := by
    have same : near G H i = near G B i := by
      ext j
      simp only [mem,H,mem_sdiff]
      constructor
      · exact fun h => ⟨h.1.1,h.2⟩
      · rintro ⟨jb,ij⟩
        refine ⟨⟨jb,?_⟩,ij⟩
        intro jl
        have := low j jl
        have := low i hi
        have := alternate i (lb hi) j jb ij
        omega
    exact (congrArg card same).trans (reg i (lb hi))
  have fromH (i : V) (hi : i ∈ H) : d G L i = 2 := by
    have same : near G L i = near G B i := by
      ext j
      simp only [mem,L,mem_filter]
      constructor
      · exact fun h => ⟨h.1.1,h.2⟩
      · rintro ⟨jb,ij⟩
        have := high i hi
        have := alternate i (hb hi) j jb ij
        exact ⟨⟨jb,by omega⟩,ij⟩
    exact (congrArg card same).trans (reg i (hb hi))
  have a : e G L H = L.card * 2 := by
    unfold e
    rw [sum_congr rfl fromL,sum_const,smul_eq_mul]
  have b : e G H L = H.card * 2 := by
    unfold e
    rw [sum_congr rfl fromH,sum_const,smul_eq_mul]
  rw [swap] at b
  have z : H.card = 12 - L.card := (card_sdiff_of_subset lb).trans (by rw [sz])
  have six : L.card = 6 := by omega
  refine ⟨L,lb,six,edge_free G ?_,?_⟩
  · intro i hi j hj ij
    have := low i hi
    have := low j hj
    have := alternate i (lb hi) j (lb hj) ij
    omega
  · obtain ⟨v,hv,all⟩ := pivot
    have zero (i : V) (hi : i ∈ near G B v) : d G T i = 0 := by
      have ij := (mem.mp hi).2
      have l := edgeBound tri T ij
      have m : d G T v = 5 := (congrArg card all).trans t5
      omega
    have sub : near G B v ⊆ L := fun i hi => mem_filter.mpr ⟨(mem.mp hi).1,(zero i hi).le.trans (by decide)⟩
    have t := sum_le_sum (s:=L \ near G B v) (fun i hi => low i (mem_sdiff.mp hi).1)
    rw [sum_const,smul_eq_mul,card_sdiff_of_subset sub,six,show (near G B v).card=2 from reg v hv] at t
    unfold e
    rw [← sum_sdiff sub,sum_eq_zero zero,add_zero]
    exact t

lemma ten (tri : G.CliqueFree 3) (small : Dense G W 11 20) (big : Dense G W 12 24)
    (aw : A ⊆ W) (bw : B ⊆ W) (sep : Disjoint A B)
    (a10 : A.card = 10) (b12 : B.card = 12) (loss : e G A A + e G B B ≤ 34) : False := by
  classical
  have b24 := big B bw b12.ge
  have lower (i : V) (hi : i ∈ B) : 20 ≤ e G A A + 2 * d G A i := by
    have n := disjoint_right.mp sep hi
    have m := small (insert i A) (insert_subset (bw hi) aw) (by rw [card_insert_of_notMem n,a10])
    rwa [insertE G n] at m
  have two (i : V) (hi : i ∈ B) (j : V) (hj : j ∈ B) (edge : G.Adj i j) :
      e G B B = 24 ∧ d G A i = 5 ∧ d G A j = 5 := by
    have := lower i hi
    have := lower j hj
    have := edgeBound tri A edge
    omega
  have edge : ∃ i ∈ B, ∃ j ∈ B, G.Adj i j := by
    by_contra! n
    have := edge_free G n
    omega
  obtain ⟨v,hv,w,hw,vw⟩ := edge
  obtain ⟨tot,deg,_⟩ := two v hv w hw vw
  let T := near G A v
  have ta : T ⊆ A := filter_subset _ _
  have five : T.card = 5 := deg
  have alt (i : V) (hi : i ∈ B) (j : V) (hj : j ∈ B) (ij : G.Adj i j) :
      d G T i + d G T j = 5 := by
    obtain ⟨_,di,dj⟩ := two i hi j hj ij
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
  have piv : near G T v = T := filter_true_of_mem (fun _ h => (mem.mp h).2)
  obtain ⟨L,lb,six,no,sp⟩ := cheap_side b12 (regular12 small bw b12 tot) five alt ⟨v,hv,piv⟩ tri
  have dis := sep.symm.mono lb ta
  have z : e G T T = 0 := edge_free G fun i hi j hj ij =>
    tri _ (is3Clique_triple_iff.mpr ⟨(mem.mp hi).2,(mem.mp hj).2,ij⟩)
  have final := small (L ∪ T) (union_subset (lb.trans bw) (ta.trans aw))
    (by rw [card_union_of_disjoint dis,six,five])
  rw [unionE G dis,no,z] at final
  omega
end SparseHalf
/-! At order 22, a triangle-free cut of cost at most 17 implies a sparse half. -/
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W A B : Finset V}

lemma impossible (tri : G.CliqueFree 3) (small : Dense G W 11 20)
    (aw : A ⊆ W) (bw : B ⊆ W) (sep : Disjoint A B) (sz : A.card + B.card = 22)
    (order : A.card ≤ B.card) (loss : e G A A + e G B B ≤ 34) : False := by
  have b12 : Dense G W 12 24 :=
    gain (t:=2) small 20 (fun S h l => small S h (by omega)) (by decide)
  have b13 : Dense G W 13 30 :=
    gain (t:=3) b12 28 (gain (t:=2) b12 24 (fun S h l => b12 S h (by omega)) (by decide)) (by decide)
  have b14 : Dense G W 14 36 :=
    gain (t:=3) b13 30 (fun S h l => b13 S h (by omega)) (by decide)
  by_cases high : 14 ≤ B.card
  · have := b14 B bw high
    omega
  by_cases x : B.card = 13
  · have t := thirteen small tri b12 bw x
    exact nine tri small aw bw sep (by omega) x (by omega)
  by_cases y : B.card = 12
  · exact ten tri small b12 aw bw sep (by omega) y loss
  have := small A aw (by omega)
  have := small B bw (by omega)
  omega

/-- The hypothesis counts each monochromatic edge in both orientations. -/
theorem transfer (sz : W.card = 22) (tri : G.CliqueFree 3)
    (cut : ∃ c : V → Bool, (∑ i ∈ W, ∑ j ∈ W,
      if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 34) :
    ∃ H ⊆ W, H.card = 11 ∧ (G.induce (H : Set V)).edgeFinset.card ≤ 9 := by
  classical
  obtain ⟨c,bound⟩ := cut
  let A := W.filter (fun i => c i = true)
  let B := W \ A
  have aw : A ⊆ W := filter_subset _ _
  have bw : B ⊆ W := sdiff_subset
  have sep : Disjoint A B := disjoint_sdiff_self_right
  have cover : A ∪ B = W := union_sdiff_of_subset aw
  have size : A.card + B.card = 22 := by rw [← card_union_of_disjoint sep,cover,sz]
  let f (i j : V) := if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0
  have ca (i : V) (hi : i ∈ A) : c i = true := (mem_filter.mp hi).2
  have cb (i : V) (hi : i ∈ B) : c i = false := by
    have z : c i ≠ true := fun h => (mem_sdiff.mp hi).2 (mem_filter.mpr ⟨bw hi,h⟩)
    exact Bool.eq_false_iff.mpr z
  have aa (i : V) (hi : i ∈ A) : (∑ j ∈ W, f i j) = d G A i := by
    have zero : (∑ j ∈ B, f i j) = 0 :=
      sum_eq_zero fun j hj => by simp [f,ca i hi,cb j hj]
    rw [← cover,sum_union sep,zero,add_zero,d,near,card_filter]
    exact sum_congr rfl fun j hj => by simp [f,ca i hi,ca j hj]
  have bb (i : V) (hi : i ∈ B) : (∑ j ∈ W, f i j) = d G B i := by
    have zero : (∑ j ∈ A, f i j) = 0 :=
      sum_eq_zero fun j hj => by simp [f,cb i hi,ca j hj]
    rw [← cover,sum_union sep,zero,zero_add,d,near,card_filter]
    exact sum_congr rfl fun j hj => by simp [f,cb i hi,cb j hj]
  have loss : e G A A + e G B B ≤ 34 := by
    unfold e
    rw [← sum_congr rfl aa,← sum_congr rfl bb,← sum_union sep,cover]
    exact bound
  by_contra! no
  have big : Dense G W 11 20 := by
    intro S sw enough
    obtain ⟨U,us,k⟩ := exists_subset_card_eq enough
    have lower := no U (us.trans sw) k
    have n : 20 ≤ e G U U := by rw [edge_count]; omega
    apply n.trans
    apply le_trans _ (sum_le_sum_of_subset (f:=d G S) us)
    exact sum_le_sum fun _ _ => card_le_card (filter_subset_filter _ us)
  rcases le_total A.card B.card with l|l
  · exact impossible tri big aw bw sep size l loss
  · exact impossible tri big bw aw sep.symm (by omega) l (by omega)

/-- Same conclusion expressed with the numerical threshold from Erdős 128. -/
theorem at22 [Fintype V] (size : Fintype.card V = 22) (tri : G.CliqueFree 3)
    (cut : ∃ c : V → Bool, (∑ i : V, ∑ j : V,
      if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 34) :
    ∃ S : Set V, 2 * S.ncard + 1 ≥ Fintype.card V ∧
      50 * (G.induce S).edgeSet.ncard ≤ Fintype.card V ^ 2 := by
  classical
  obtain ⟨H,_,sz,edges⟩ := transfer (W:=univ) (by simpa using size) tri cut
  refine ⟨H,?_,?_⟩
  · rw [Set.ncard_coe_finset,sz,size]
    decide
  · have eq : (G.induce (H : Set V)).edgeSet.ncard = (G.induce (H : Set V)).edgeFinset.card := by
      rw [← Set.ncard_coe_finset,coe_edgeFinset]
    rw [eq,size]
    omega
end SparseHalf
/-! Direct sparse-half criteria that do not require a coloring. -/
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W A : Finset V}

def Half (G : SimpleGraph V) (W : Finset V) : Prop :=
  ∃ H ⊆ W, H.card = 11 ∧ (G.induce (H : Set V)).edgeFinset.card ≤ 9

lemma dense_of_no_half (bad : ¬ Half G W) : Dense G W 11 20 := by
  classical
  intro S sw enough
  obtain ⟨U,us,k⟩ := exists_subset_card_eq enough
  have n : 20 ≤ e G U U := by
    have lower : 9 < (G.induce (U : Set V)).edgeFinset.card :=
      lt_of_not_ge fun l => bad ⟨U,us.trans sw,k,l⟩
    rw [edge_count]
    omega
  apply n.trans
  apply le_trans _ (sum_le_sum_of_subset (f:=d G S) us)
  exact sum_le_sum fun _ _ => card_le_card (filter_subset_filter _ us)

/-- A single sparse nine-set suffices even in the absence of a cut. -/
theorem nine_to_half (size : W.card = 22) (tri : G.CliqueFree 3) (sub : A ⊆ W)
    (nineA : A.card = 9) (few : (G.induce (A : Set V)).edgeFinset.card ≤ 1) :
    Half G W := by
  classical
  by_contra h
  exact nine tri (dense_of_no_half h) sub (B:=W \ A) sdiff_subset disjoint_sdiff_self_right
    nineA (by rw [card_sdiff_of_subset sub,size,nineA]) (by rw [edge_count]; omega)

theorem high_degree (size : W.card = 22) (tri : G.CliqueFree 3) {x : V}
    (high : 9 ≤ (W.filter (G.Adj x)).card) : Half G W := by
  classical
  obtain ⟨A,sub,k⟩ := exists_subset_card_eq high
  refine nine_to_half size tri (sub.trans (filter_subset _ _)) k ?_
  have z : e G A A = 0 := edge_free G fun i hi j hj ij =>
    tri _ (is3Clique_triple_iff.mpr ⟨(mem_filter.mp (sub hi)).2,(mem_filter.mp (sub hj)).2,ij⟩)
  rw [edge_count] at z
  omega

/-- In a putative counterexample every outside vertex has at least two
neighbors in each independent eight-set. -/
lemma two_neighbors (size : W.card = 22) (tri : G.CliqueFree 3) (bad : ¬ Half G W)
    (sub : A ⊆ W) (eight : A.card = 8) (free : ∀ i ∈ A, ∀ j ∈ A, ¬ G.Adj i j)
    {x : V} (w : x ∈ W) (outside : x ∉ A) : 2 ≤ d G A x := by
  classical
  by_contra! h
  apply bad
  refine nine_to_half size tri (insert_subset w sub) (by rw [card_insert_of_notMem outside,eight]) ?_
  have z := insertE G outside
  rw [edge_free G free,edge_count] at z
  omega
end SparseHalf
