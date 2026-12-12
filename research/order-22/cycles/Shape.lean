import Six
/-! The equality configuration for a six-edge ten-set, before finite search. -/
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W A B : Finset V}

lemma outsideFour (tri : G.CliqueFree 3) (big : Dense G W 11 20)
    (bw : B ⊆ W) (sz : B.card = 12) (bb : e G B B = 24)
    {x : V} (xw : x ∈ W) (out : x ∉ B) : 4 ≤ d G B x := by
  classical
  have reg := regular12 big bw sz bb
  have key (y : V) (h : 2 ≤ d G B y) :
      ∃ i ∈ near G B y, ∃ j ∈ near G B y, i ≠ j ∧ 2 ≤ d G ((B.erase i).erase j) x := by
    obtain ⟨i,hi,j,hj,ne⟩ := one_lt_card.mp (show 1 < (near G B y).card from h)
    refine ⟨i,hi,j,hj,ne,?_⟩
    obtain ⟨ib,yi⟩ := mem.mp hi
    obtain ⟨jb,yj⟩ := mem.mp hj
    have je := mem_erase.mpr ⟨Ne.symm ne,jb⟩
    have non : ¬ G.Adj j i := fun a => tri _ (is3Clique_triple_iff.mpr ⟨yj,yi,a⟩)
    have same : near G (B.erase i) j = near G B j := by
      ext w
      by_cases wi : w=i
      · simp [wi,non]
      · simp [wi]
    have eq := bb
    rw [eraseE G ib,eraseE G je,reg i ib,show d G (B.erase i) j = 2 from
      (congrArg card same).trans (reg j jb)] at eq
    have sub : (B.erase i).erase j ⊆ B := (erase_subset _ _).trans (erase_subset _ _)
    have no : x ∉ (B.erase i).erase j := fun hx => out (sub hx)
    have t := big (insert x ((B.erase i).erase j)) (insert_subset xw (sub.trans bw))
      (by rw [card_insert_of_notMem no,card_erase_of_mem je,card_erase_of_mem ib,sz])
    rw [insertE G no] at t
    omega
  obtain ⟨v,hv⟩ := card_pos.mp (show 0 < B.card by omega)
  obtain ⟨i,_,j,_,_,lower⟩ := key v (reg v hv).ge
  have two : 2 ≤ d G B x := lower.trans (card_le_card (by
    intro u hu
    exact mem.mpr ⟨mem_of_mem_erase (mem_of_mem_erase (mem.mp hu).1),(mem.mp hu).2⟩))
  obtain ⟨p,hp,q,hq,ne,last⟩ := key x two
  have qe := mem_erase.mpr ⟨ne.symm,hq⟩
  unfold near at qe hp
  unfold d near at last ⊢
  rw [filter_erase,filter_erase,card_erase_of_mem qe,card_erase_of_mem hp] at last
  omega

theorem sixShape (size : W.card = 22) (tri : G.CliqueFree 3) (bad : ¬ Half G W)
    (cap : ∀ i ∈ W, d G W i ≤ 6) (aw : A ⊆ W) (a10 : A.card = 10)
    (a6 : e G A A = 12) :
    let B := W \ A
    B.card = 12 ∧ e G B B = 24 ∧ e G B A = 48 ∧
    (∀ i ∈ B, d G B i = 2 ∧ d G A i = 4) ∧
    (∀ i ∈ A, d G A i ≤ 2 ∧ d G A i + d G B i = 6) := by
  let B := W \ A
  have b12 : B.card = 12 := by unfold B; rw [card_sdiff_of_subset aw,size,a10]
  have reg := regularOfSix size bad cap aw a10 a6
  have sum (S : Finset V) (sw : S ⊆ W) : e G S A + e G S B = S.card * 6 := by
    rw [e,e,← sum_add_distrib]
    have t := sum_congr (s₁:=S) rfl (fun i hi => (splitDegree G aw i).trans (reg i (sw hi)))
    simpa only [sum_const,smul_eq_mul] using t
  have a := sum A aw
  rw [a10,a6,swap G A B] at a
  have b := sum B sdiff_subset
  rw [b12] at b
  have cost : e G B B = 24 := by omega
  have big := dense_of_no_half bad
  refine ⟨b12,cost,show e G B A = 48 by omega,?_,?_⟩
  · intro i hi
    have hr : d G B i = 2 := regular12 big sdiff_subset b12 cost i hi
    have h : d G A i + d G B i = 6 := (splitDegree G aw i).trans (reg i (sdiff_subset hi))
    exact ⟨hr,by omega⟩
  · intro i hi
    have hr : 4 ≤ d G B i := outsideFour tri big sdiff_subset b12 cost (aw hi) (fun h => (mem_sdiff.mp h).2 hi)
    have h : d G A i + d G B i = 6 := (splitDegree G aw i).trans (reg i (aw hi))
    exact ⟨by omega,h⟩
end SparseHalf
