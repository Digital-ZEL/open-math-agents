import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.IntervalCases
/-! Necessary conditions for the 16-edge target on a seven-regular triangle-free 22-set. -/
namespace DeficitCut28
open Finset SimpleGraph
open scoped Classical
set_option maxHeartbeats 5000000
variable {V : Type} [DecidableEq V]

lemma cut (G : SimpleGraph V) (W H : Finset V) (sub : H ⊆ W) :
    let L := W \ H
    let c : V → Bool := fun i => decide (i ∈ H)
    (∑ i ∈ W, ∑ j ∈ W, if G.Adj i j ∧ c i = c j then (1:ℕ) else 0) +
      2 * (∑ i ∈ L, (H.filter (G.Adj i)).card) =
    ∑ i ∈ W, (W.filter (G.Adj i)).card := by
  intro L c
  let F (i j : V) : ℕ := if G.Adj i j ∧ c i = c j then 1 else 0
  have a (i : V) (hi : i ∈ L) :
      (∑ j ∈ W, F i j) + (H.filter (G.Adj i)).card = (W.filter (G.Adj i)).card := by
    have out := (mem_sdiff.mp hi).2
    rw [card_filter,card_filter,← sum_sdiff sub (f := fun j => F i j)]
    have z : (∑ j ∈ H, F i j) = 0 := sum_eq_zero fun j hj => by simp [F,c,out,hj]
    rw [z,add_zero,← sum_sdiff sub (f := fun j => if G.Adj i j then (1:ℕ) else 0)]
    exact congrArg (· + _) (sum_congr rfl fun j hj => by simp [F,c,out,(mem_sdiff.mp hj).2])
  have b (i : V) (hi : i ∈ H) :
      (∑ j ∈ W, F i j) + (L.filter (G.Adj i)).card = (W.filter (G.Adj i)).card := by
    rw [card_filter,card_filter,← sum_sdiff sub (f := fun j => F i j)]
    have z : (∑ j ∈ W \ H, F i j) = 0 := sum_eq_zero fun j hj => by
      simp [F,c,hi,(mem_sdiff.mp hj).2]
    rw [z,zero_add,← sum_sdiff sub (f := fun j => if G.Adj i j then (1:ℕ) else 0),add_comm]
    exact congrArg (_ + ·) (sum_congr rfl fun j hj => by simp [F,c,hi,hj])
  have cross : (∑ i ∈ H, (L.filter (G.Adj i)).card) = ∑ i ∈ L, (H.filter (G.Adj i)).card := by
    simp only [card_filter]
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by simp only [G.adj_comm j i]
  have p := sum_congr (show L = L from rfl) a
  have q := sum_congr (show H = H from rfl) b
  rw [sum_add_distrib] at p
  rw [sum_add_distrib,cross] at q
  change (∑ i ∈ W, ∑ j ∈ W, F i j) + 2 * (∑ i ∈ L, (H.filter (G.Adj i)).card) = _
  rw [← sum_sdiff sub (f := fun i => ∑ j ∈ W, F i j),
      ← sum_sdiff sub (f := fun i => (W.filter (G.Adj i)).card)]
  unfold L at *
  omega

end DeficitCut28
namespace ChargeFlip
open Finset SimpleGraph
open scoped Classical
set_option maxHeartbeats 24000000
variable {V : Type} [DecidableEq V]

lemma countInside (G : SimpleGraph V) (W A : Finset V) (sub : A ⊆ W) :
    (∑ i ∈ W \ A, (A.filter (G.Adj i)).card) +
      (∑ i ∈ A, (A.filter (G.Adj i)).card) = ∑ i ∈ A, (W.filter (G.Adj i)).card := by
  rw [sum_sdiff sub]
  simp only [card_filter]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by simp only [G.adj_comm j i]

lemma twice (G : SimpleGraph V) (W : Finset V) :
    ∃ m : ℕ, (∑ i ∈ W, (W.filter (G.Adj i)).card) = 2*m := by
  induction W using Finset.induction_on with
  | empty => exact ⟨0,by simp⟩
  | @insert a W hn ih =>
    obtain ⟨m,hm⟩ := ih
    refine ⟨m+(W.filter (G.Adj a)).card,?_⟩
    have other (i : V) (_ : i ∈ W) : ((insert a W).filter (G.Adj i)).card =
        (W.filter (G.Adj i)).card + if G.Adj a i then 1 else 0 := by
      rw [card_filter,sum_insert hn,← card_filter,G.adj_comm i a,add_comm]
    rw [sum_insert hn,sum_congr (show W = W from rfl) other,sum_add_distrib,hm,← card_filter]
    have e : ((insert a W).filter (G.Adj a)).card = (W.filter (G.Adj a)).card := by
      rw [card_filter,sum_insert hn,← card_filter,if_neg (G.loopless.irrefl a),zero_add]
    rw [e]
    change (W.filter (G.Adj a)).card + (2*m+(W.filter (G.Adj a)).card) = _
    omega

noncomputable def dn (G : SimpleGraph V) (S : Finset V) (i : V) := (S.filter (G.Adj i)).card
noncomputable def crossing (G : SimpleGraph V) (W A : Finset V) := ∑ i ∈ W \ A, dn G A i

omit [DecidableEq V] in
lemma swapDN (G : SimpleGraph V) (A B : Finset V) :
    (∑ i ∈ A, dn G B i) = ∑ i ∈ B, dn G A i := by
  simp only [dn,card_filter]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by simp only [G.adj_comm j i]

lemma addDN (G : SimpleGraph V) (A B : Finset V) (dis : Disjoint A B) (i : V) :
    dn G (A ∪ B) i = dn G A i + dn G B i := by
  unfold dn
  rw [filter_union,card_union_of_disjoint (Disjoint.mono (filter_subset _ _) (filter_subset _ _) dis)]

lemma soloInd (G : SimpleGraph V) (tri : G.CliqueFree 3) (Z : Finset V) (x : V) :
    ∀ i ∈ Z.filter (G.Adj x), ∀ j ∈ Z.filter (G.Adj x), ¬ G.Adj i j :=
  fun _ hi _ hj ij => tri _ (is3Clique_triple_iff.mpr ⟨(mem_filter.mp hi).2,(mem_filter.mp hj).2,ij⟩)

omit [DecidableEq V] in
lemma soloSwap (G : SimpleGraph V) (A B : Finset V) (w : V → ℕ) :
    (∑ x ∈ A, ∑ i ∈ B.filter (G.Adj x), w i) = ∑ i ∈ B, dn G A i * w i := by
  simp only [sum_filter,dn,card_filter,sum_mul,ite_mul,one_mul,zero_mul]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun x _ => by simp only [G.adj_comm x i]

lemma volUnion (G : SimpleGraph V) (A C : Finset V) (dis : Disjoint A C) :
    (∑ i ∈ A ∪ C, dn G (A ∪ C) i) =
    (∑ i ∈ A, dn G A i)+(∑ i ∈ C, dn G C i)+2*∑ i ∈ C, dn G A i := by
  rw [sum_union dis]
  simp_rw [addDN G A C dis,sum_add_distrib,swapDN G A C]
  omega

/- Three tests for all subsets outside the two open neighborhoods of an edge. -/

theorem sixteenTests (G : SimpleGraph V) (W : Finset V) (size : W.card=22)
    (tri : G.CliqueFree 3) (reg : ∀ i ∈ W, dn G W i=7)
    (hard : ¬ ∃ c : V → Bool,
      (∑ i ∈ W, ∑ j ∈ W, if G.Adj i j ∧ c i=c j then (1:ℕ) else 0) ≤ 32)
    (x y : V) (hx : x ∈ W) (hy : y ∈ W) (xy : G.Adj x y) :
    let A := W.filter (G.Adj x)
    let B := W.filter (G.Adj y)
    let D := W \ (A ∪ B)
    D.card=8 ∧ ∀ S ⊆ D,
      let v := ∑ i ∈ S, dn G S i
      7*S.card ≤ 48+v ∧
      7*S.card ≤ 11+v+2*(∑ i ∈ S, dn G A i) ∧
      7*S.card ≤ 11+v+2*(∑ i ∈ S, dn G B i) ∧
      (∑ i ∈ S, dn G D i) ≤ 11+v ∧
      (S.card%2=0 → (∑ i ∈ S, dn G D i) ≤ 10+v) := by
  intro A B D
  have aw : A ⊆ W := filter_subset _ _
  have bw : B ⊆ W := filter_subset _ _
  have na : A.card=7 := reg x hx
  have nb : B.card=7 := reg y hy
  have dis : Disjoint A B := disjoint_left.mpr fun i ia ib =>
    tri _ (is3Clique_triple_iff.mpr ⟨xy,(mem_filter.mp ia).2,(mem_filter.mp ib).2⟩)
  have uw := union_subset aw bw
  have n : D.card+(A ∪ B).card=W.card := card_sdiff_add_card_eq_card uw
  rw [card_union_of_disjoint dis] at n
  refine ⟨by omega,?_⟩
  intro S sd v
  have sw := sd.trans (show D ⊆ W from sdiff_subset)
  have du : Disjoint (A ∪ B) S := Disjoint.mono_right sd sdiff_disjoint.symm
  have bound (P : Finset V) (pw : P ⊆ W) (ps : Disjoint P S) :
      7*P.card+7*S.card ≤ 60+(∑ i ∈ P, dn G P i)+v+2*(∑ i ∈ S, dn G P i) := by
    let X := P ∪ S
    have xw := union_subset pw sw
    have a := DeficitCut28.cut G W X xw
    let c := fun i => decide (i ∈ X)
    have b : 32 < ∑ i ∈ W, ∑ j ∈ W, if G.Adj i j ∧ c i=c j then (1:ℕ) else 0 :=
      lt_of_not_ge fun e => hard ⟨c,e⟩
    change (∑ i ∈ W, ∑ j ∈ W, if G.Adj i j ∧ c i=c j then (1:ℕ) else 0) +
      2*crossing G W X=∑ i ∈ W, dn G W i at a
    have u : crossing G W X + (∑ i ∈ X, dn G X i) = ∑ i ∈ X, dn G W i := countInside G W X xw
    rw [sum_congr (show W=W from rfl) reg,sum_const,smul_eq_mul] at a
    rw [sum_congr (show X=X from rfl) (fun i hi => reg i (xw hi)),sum_const,smul_eq_mul] at u
    have t : X.card=P.card+S.card := card_union_of_disjoint ps
    have z : (∑ i ∈ X, dn G X i)=(∑ i ∈ P, dn G P i)+v+2*(∑ i ∈ S, dn G P i) := volUnion G P S ps
    omega
  have pr : ({x,y} : Finset V) ⊆ W := insert_subset hx (singleton_subset_iff.mpr hy)
  have un : ({x,y} : Finset V) ⊆ A ∪ B :=
    insert_subset (mem_union.mpr (.inr (mem_filter.mpr ⟨hx,xy.symm⟩)))
      (singleton_subset_iff.mpr (mem_union.mpr (.inl (mem_filter.mpr ⟨hy,xy⟩))))
  have r := bound _ pr (Disjoint.mono_left un du)
  have quiet (i : V) (hi : i ∈ S) : dn G {x,y} i=0 := by
    apply card_eq_zero.mpr
    apply filter_eq_empty_iff.mpr
    intro j hj ij
    have iw := sw hi
    apply (mem_sdiff.mp (sd hi)).2
    simp only [mem_insert,mem_singleton] at hj
    rcases hj with rfl|rfl
    · exact mem_union.mpr (.inl (mem_filter.mpr ⟨iw,ij.symm⟩))
    · exact mem_union.mpr (.inr (mem_filter.mpr ⟨iw,ij.symm⟩))
  have sx : dn G {x,y} x=1 := by simp [dn,card_filter,sum_pair xy.ne,xy]
  have sy : dn G {x,y} y=1 := by simp [dn,card_filter,sum_pair xy.ne,xy.symm]
  rw [sum_congr (show S=S from rfl) quiet,sum_const,smul_eq_mul,card_pair xy.ne,sum_pair xy.ne,sx,sy] at r
  have side (P : Finset V) (pw : P ⊆ W) (ps : Disjoint P S) (pc : P.card=7)
      (free : ∀ i ∈ P, ∀ j ∈ P, ¬ G.Adj i j) :
      7*S.card ≤ 11+v+2*(∑ i ∈ S, dn G P i) := by
    have z : (∑ i ∈ P, dn G P i)=0 := sum_eq_zero fun i hi =>
      card_eq_zero.mpr (filter_eq_empty_iff.mpr (free i hi))
    have t := bound P pw ps
    omega
  have a := side A aw (Disjoint.mono_left subset_union_left du) na (soloInd G tri W x)
  have b := side B bw (Disjoint.mono_left subset_union_right du) nb (soloInd G tri W y)
  have e := sum_congr (show S=S from rfl) fun i hi =>
    show dn G D i+(dn G A i+dn G B i)=7 by
      rw [← addDN G A B dis,← addDN G D (A ∪ B) sdiff_disjoint,sdiff_union_of_subset uw]
      exact reg i (sw hi)
  rw [sum_add_distrib,sum_add_distrib,sum_const,smul_eq_mul] at e
  obtain ⟨m,hm⟩ := twice G S
  change v=2*m at hm
  exact ⟨by omega,a,b,by omega,by intro h; omega⟩

/- Capacities and cross edges for the search. Apply also with the orientation reversed. -/
theorem sharpRow (G : SimpleGraph V) (W : Finset V) (size : W.card=22)
    (tri : G.CliqueFree 3) (reg : ∀ i ∈ W, dn G W i=7)
    (hard : ¬ ∃ c : V → Bool,
      (∑ i ∈ W, ∑ j ∈ W, if G.Adj i j ∧ c i=c j then (1:ℕ) else 0) ≤ 32)
    (x y : V) (hx : x ∈ W) (hy : y ∈ W) (xy : G.Adj x y) :
    let A := W.filter (G.Adj x)
    let B := W.filter (G.Adj y)
    let D := W \ (A ∪ B)
    ∀ p ∈ A, let J := D.filter (G.Adj p)
             J.card + (∑ i ∈ J, dn G D i) ≤ 14 := by
  intro A B D p hp J
  have aw : A ⊆ W := filter_subset _ _
  have bw : B ⊆ W := filter_subset _ _
  have jd : J ⊆ D := filter_subset _ _
  have dw : D ⊆ W := sdiff_subset
  have ab : Disjoint A B := disjoint_left.mpr fun i ia ib =>
    tri _ (is3Clique_triple_iff.mpr ⟨xy,(mem_filter.mp ia).2,(mem_filter.mp ib).2⟩)
  have uw := union_subset aw bw
  have na : A.card=7 := reg x hx
  have nb : B.card=7 := reg y hy
  have part (i : V) (hi : i ∈ W) : dn G D i+(dn G A i+dn G B i)=7 := by
    rw [← addDN G A B ab,← addDN G D (A ∪ B) sdiff_disjoint,sdiff_union_of_subset uw]
    exact reg i hi
  have e := sum_congr (show J=J from rfl) fun i hi => part i (dw (jd hi))
  rw [sum_add_distrib,sum_add_distrib,sum_const,smul_eq_mul] at e
  obtain ⟨n,test⟩ := sixteenTests G W size tri reg hard x y hx hy xy
  change D.card=8 at n
  have z : (∑ i ∈ J, dn G J i)=0 := sum_eq_zero fun i hi =>
    card_eq_zero.mpr (filter_eq_empty_iff.mpr (soloInd G tri D p i hi))
  have b : 7*J.card ≤ 11+(∑ i ∈ J, dn G J i)+2*(∑ i ∈ J, dn G B i) := (test J jd).2.2.1
  rw [z] at b
  let L := A.erase p
  have la : L ⊆ A := erase_subset _ _
  have nl : L.card=6 := by unfold L; rw [card_erase_of_mem hp,na]
  have zl : (∑ i ∈ L, dn G L i)=0 := sum_eq_zero fun i hi =>
    card_eq_zero.mpr (filter_eq_empty_iff.mpr fun j hj => soloInd G tri W x i (la hi) j (la hj))
  have lj : Disjoint L J := Disjoint.mono (la.trans subset_union_left) jd sdiff_disjoint.symm
  let S := L ∪ J
  have sw := union_subset (la.trans aw) (jd.trans dw)
  have ns : S.card=L.card+J.card := card_union_of_disjoint lj
  have a := DeficitCut28.cut G W S sw
  let c := fun i => decide (i ∈ S)
  have fail : 32 < ∑ i ∈ W, ∑ j ∈ W, if G.Adj i j ∧ c i=c j then (1:ℕ) else 0 :=
    lt_of_not_ge fun h => hard ⟨c,h⟩
  change (∑ i ∈ W, ∑ j ∈ W, if G.Adj i j ∧ c i=c j then (1:ℕ) else 0) +
    2*crossing G W S=∑ i ∈ W, dn G W i at a
  have r : crossing G W S + (∑ i ∈ S, dn G S i)=∑ i ∈ S, dn G W i := countInside G W S sw
  rw [sum_congr (show W=W from rfl) reg,sum_const,smul_eq_mul,size] at a
  rw [sum_congr (show S=S from rfl) (fun i hi => reg i (sw hi)),sum_const,smul_eq_mul] at r
  have v := volUnion G L J lj
  rw [zl,z,swapDN G J L] at v
  change (∑ i ∈ S, dn G S i)=_ at v
  have h := sum_erase_add A (dn G J) hp
  rw [swapDN G A J] at h
  have pp : dn G J p=J.card := congrArg card (filter_true_of_mem fun j hj => (mem_filter.mp hj).2)
  change (∑ i ∈ L, dn G J i)+dn G J p=_ at h
  omega
end ChargeFlip
