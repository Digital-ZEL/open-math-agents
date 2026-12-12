import Mathlib
/-!
# A saturated 22-vertex triangle-free graph with a vertex of degree at most 3

If the maximum degree is at most 7, there is a two-coloring with at most
17 monochromatic edges. The statement counts 34 ordered pairs.
Credit: Digital-ZEL. The independent-set extension is taken from the
author's reduction at https://github.com/lefttosolve2/open-math-agents/pull/272597.
This standalone version has no Open Math Agents imports.
-/
namespace IndependentExtension
open Finset SimpleGraph
open scoped Classical
lemma extendCut (W N : Finset (Fin 25)) (K : SimpleGraph (Fin 25))
    (sub : N ⊆ W) (ind : ∀ i ∈ N, ∀ j ∈ N, ¬ K.Adj i j) (S : Finset (Fin 25)) :
    let R := W \ N
    ∃ c : Fin 25 → Bool,
      (∑ i ∈ W, ∑ j ∈ W, if K.Adj i j ∧ c i = c j then 1 else 0) =
      (∑ i ∈ R, ∑ j ∈ R, if K.Adj i j ∧ (i ∈ S ↔ j ∈ S) then (1 : ℕ) else 0) +
      2 * ∑ i ∈ N, min (R.filter (fun j => K.Adj i j ∧ j ∈ S)).card
        (R.filter (fun j => K.Adj i j ∧ j ∉ S)).card := by
  intro R
  let p (i : Fin 25) := (R.filter (fun j => K.Adj i j ∧ j ∈ S)).card
  let q (i : Fin 25) := (R.filter (fun j => K.Adj i j ∧ j ∉ S)).card
  let c (i : Fin 25) := if i ∈ N then decide (p i ≤ q i) else decide (i ∈ S)
  let f (i j : Fin 25) : ℕ := if K.Adj i j ∧ c i = c j then 1 else 0
  have outside {i : Fin 25} (hi : i ∈ R) : c i = decide (i ∈ S) :=
    if_neg (mem_sdiff.mp hi).2
  have split (g : Fin 25 → ℕ) :
      (∑ i ∈ W, g i) = (∑ i ∈ R, g i) + ∑ i ∈ N, g i :=
    (sum_sdiff sub).symm
  have rr : (∑ i ∈ R, ∑ j ∈ R, f i j) =
      ∑ i ∈ R, ∑ j ∈ R, if K.Adj i j ∧ (i ∈ S ↔ j ∈ S) then (1 : ℕ) else 0 := by
    refine sum_congr rfl fun i hi => sum_congr rfl fun j hj => ?_
    simp [f, outside hi, outside hj]
  have nn : (∑ i ∈ N, ∑ j ∈ N, f i j) = 0 := by
    refine sum_eq_zero fun i hi => sum_eq_zero fun j hj => ?_
    simp [f, ind i hi j hj]
  have nr : (∑ i ∈ N, ∑ j ∈ R, f i j) = ∑ i ∈ N, min (p i) (q i) := by
    refine sum_congr rfl fun i hi => ?_
    by_cases h : p i ≤ q i
    · rw [min_eq_left h]
      change _ = (R.filter _).card
      rw [card_filter]
      refine sum_congr rfl fun j hj => ?_
      unfold f
      rw [outside hj, show c i = true by simp [c, hi, h]]
      simp
    · rw [min_eq_right (le_of_not_ge h)]
      change _ = (R.filter _).card
      rw [card_filter]
      refine sum_congr rfl fun j hj => ?_
      unfold f
      rw [outside hj, show c i = false by simp [c, hi, h]]
      simp
  have rn : (∑ i ∈ R, ∑ j ∈ N, f i j) = ∑ i ∈ N, ∑ j ∈ R, f i j := by
    rw [sum_comm]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    simp only [f, K.adj_comm j i, show (c j = c i) ↔ (c i = c j) from eq_comm]
  refine ⟨c, ?_⟩
  change (∑ i ∈ W, ∑ j ∈ W, f i j) = _
  rw [split]
  simp_rw [show ∀ i, (∑ j ∈ W, f i j) = (∑ j ∈ R, f i j) + ∑ j ∈ N, f i j from
    fun i => split (f i)]
  rw [sum_add_distrib, sum_add_distrib, rr, nn, rn, nr, add_zero, add_assoc, two_mul]
end IndependentExtension
/-! Necessary structure for independent-neighborhood cut search.
The maximality condition allows inserting any missing edge inside W. -/
namespace PivotCover
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W : Finset V}

def Supported (G : SimpleGraph V) (W : Finset V) :=
  ∀ x y, G.Adj x y → x ∈ W ∧ y ∈ W

def Saturated (G : SimpleGraph V) (W : Finset V) :=
  ∀ H : SimpleGraph V, G ≤ H → H.CliqueFree 3 → Supported H W → H = G

theorem common (tri : G.CliqueFree 3) (supp : Supported G W) (sat : Saturated G W)
    {x y : V} (hx : x ∈ W) (hy : y ∈ W) (ne : x ≠ y) (miss : ¬ G.Adj x y) :
    ∃ z ∈ W, G.Adj x z ∧ G.Adj y z := by
  let H := G ⊔ edge x y
  have supH : Supported H W := by
    intro a b h
    rcases h with h|h
    · exact supp a b h
    rcases (edge_adj x y a b).mp h with ⟨(⟨rfl,rfl⟩|⟨rfl,rfl⟩),_⟩ <;> exact ⟨by assumption,by assumption⟩
  have nt : ¬ H.CliqueFree 3 := by
    intro t
    have e : H.Adj x y := Or.inr ((edge_adj x y x y).mpr ⟨Or.inl ⟨rfl,rfl⟩,ne⟩)
    rw [sat H le_sup_left t supH] at e
    exact miss e
  unfold CliqueFree at nt
  push Not at nt
  obtain ⟨s,hs⟩ := nt
  obtain ⟨a,b,c,ab,ac,bc,_⟩ := is3Clique_iff.mp hs
  have step {i j k : V} (ij : (edge x y).Adj i j) (ik : H.Adj i k) (jk : H.Adj j k) :
      ∃ z ∈ W, G.Adj x z ∧ G.Adj y z := by
    have ni := ik.ne
    have nj := jk.ne
    have both (h : i = x ∧ j = y ∨ i = y ∧ j = x) : G.Adj i k ∧ G.Adj j k := by
      change (G.Adj i k ∨ (edge x y).Adj i k) at ik
      change (G.Adj j k ∨ (edge x y).Adj j k) at jk
      rw [edge_adj] at ik jk
      grind
    have h := ((edge_adj x y i j).mp ij).1
    obtain ⟨p,q⟩ := both h
    refine ⟨k,(supp i k p).2,?_⟩
    rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> exact ⟨by assumption,by assumption⟩
  have ac' := ac.symm
  have ab' := ab.symm
  have bc' := bc.symm
  rcases ab with ab|ab
  · rcases ac with ac|ac
    · rcases bc with bc|bc
      · exact False.elim (tri _ (is3Clique_triple_iff.mpr ⟨ab,ac,bc⟩))
      · exact step bc ab' ac'
    · exact step ac ab'.symm bc'
  · exact step ab ac bc

noncomputable def zone (G : SimpleGraph V) (W : Finset V) (v : V) :=
  W.filter (fun x => v ≠ x ∧ ¬ G.Adj v x)

variable (tri : G.CliqueFree 3) (supp : Supported G W) (sat : Saturated G W)
  {v : V} (hv : v ∈ W)
include tri supp sat hv

theorem covered {x : V} (hx : x ∈ zone G W v) :
    ∃ j ∈ W, G.Adj v j ∧ G.Adj x j := by
  obtain ⟨h,n,m⟩ := mem_filter.mp hx
  exact common tri supp sat hv h n m

omit hv in
theorem pair {x y : V} (hx : x ∈ zone G W v) (hy : y ∈ zone G W v)
    (ne : x ≠ y) (miss : ¬ G.Adj x y)
    (far : ∀ z ∈ zone G W v, G.Adj x z → ¬ G.Adj y z) :
    ∃ j ∈ W, G.Adj v j ∧ G.Adj x j ∧ G.Adj y j := by
  obtain ⟨j,hj,p,q⟩ := common tri supp sat (mem_filter.mp hx).1 (mem_filter.mp hy).1 ne miss
  refine ⟨j,hj,?_,p,q⟩
  by_contra h
  have n : v ≠ j := by
    rintro rfl
    exact (mem_filter.mp hx).2.2 p.symm
  exact far j (mem_filter.mpr ⟨hj,n,h⟩) p q

omit hv in
theorem dominates {x j : V} (hj : G.Adj v j) (hx : x ∈ zone G W v)
    (miss : ¬ G.Adj j x) : ∃ y ∈ zone G W v, G.Adj j y ∧ G.Adj x y := by
  have n : j ≠ x := by rintro rfl; exact (mem_filter.mp hx).2.2 hj
  obtain ⟨y,hy,p,q⟩ := common tri supp sat (supp v j hj).2 (mem_filter.mp hx).1 n miss
  refine ⟨y,mem_filter.mpr ⟨hy,?_,?_⟩,p,q⟩
  · rintro rfl
    exact (mem_filter.mp hx).2.2 q.symm
  · exact fun e => tri _ (is3Clique_triple_iff.mpr ⟨hj,e,p⟩)
end PivotCover

namespace PivotCover
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W : Finset V}
theorem capacity {v x : V} (hx : x ∈ zone G W v) :
    ((zone G W v).filter (G.Adj x)).card +
      ((W.filter (G.Adj v)).filter (G.Adj x)).card = (W.filter (G.Adj x)).card := by
  have eq : (zone G W v).filter (G.Adj x) = (W.filter (G.Adj x)).filter (fun y => ¬ G.Adj v y) := by
    ext y
    simp only [zone,mem_filter]
    have h : G.Adj x y → v ≠ y := by
      rintro adj rfl
      exact (mem_filter.mp hx).2.2 adj.symm
    tauto
  rw [eq,filter_comm (G.Adj v) (G.Adj x),add_comm]
  exact card_filter_add_card_filter_not ..

theorem capDrop (tri : G.CliqueFree 3) (supp : Supported G W) (sat : Saturated G W)
    {v x : V} (hv : v ∈ W) (hx : x ∈ zone G W v) :
    ((zone G W v).filter (G.Adj x)).card < (W.filter (G.Adj x)).card := by
  obtain ⟨j,hj,p,q⟩ := covered tri supp sat hv hx
  rw [← capacity hx]
  exact Nat.lt_add_of_pos_right (card_pos.mpr ⟨j,mem_filter.mpr ⟨mem_filter.mpr ⟨hj,p⟩,q⟩⟩)

theorem independent (tri : G.CliqueFree 3) {j x y : V} (p : G.Adj j x) (q : G.Adj j y) :
    ¬ G.Adj x y := fun e => tri _ (is3Clique_triple_iff.mpr ⟨p,q,e⟩)
end PivotCover
/-! Scalar lemmas for the three groups of six and for the search. -/
namespace Scalar
def fee (a b : ℕ) := min a (b+1) + min b (a+1)
theorem localFee (a b : ℕ) (h : a+b ≤ 6) :
    fee a b ≤ 6 ∧ (fee a b = 6 ↔ a=3 ∧ b=3) ∧
    (4 ≤ fee a b → 2 ≤ a ∧ a ≤ 4 ∧ 2 ≤ b ∧ b ≤ 4) := by
  unfold fee
  omega

theorem corner (b c b' c' left right k : ℤ)
    (rows : b = left) (cols : c = right)
    (row' : b' = right + k) (col' : c' = left + k)
    (y : (18 - b) + (b' - 18) ≤ 2) (z : (18 - c) + (c' - 18) ≤ 2) : k ≤ 2 := by
  omega

/-- For a second balanced vertex let i and j be its overlaps with the
two fixed neighborhoods. Off-diagonal holes and degree deficits bound them. -/
theorem overlaps (i j : ℕ) (a : i ≤ 3) (b : j ≤ 3)
    (p : 0 < i → 2 ≤ j) (q : 0 < j → 2 ≤ i)
    (r : j < 3 → i ≤ 2) (s : i < 3 → j ≤ 2) :
    (i=0 ∧ j=0) ∨ (i=2 ∧ j=2) ∨ (i=3 ∧ j=3) := by omega

theorem noMixed (col row corner : ℕ) (largeC : 2 ≤ col) (largeR : 2 ≤ row)
    (unionBound : row + col ≤ corner + 1) (small : corner ≤ 2) : False := by omega

theorem lastCut (bad k total a b : ℕ) (badBound : bad ≤ 2) (small : k ≤ 2)
    (cost : a+b ≤ 6-bad + 6*bad) (h : total ≤ 7 + k + min a b) : total ≤ 17 := by omega

theorem averaging (sum scores steps d : ℕ)
    (bound : sum < d * (18*steps)) (account : d * scores = sum) :
    scores < 18*steps := by
  rw [← account] at bound
  exact Nat.lt_of_mul_lt_mul_left bound

theorem feeCap (a b : ℕ) (h : a + b ≤ 6) : min a (1+b) ≤ 3 := by omega

theorem reach (d delta : ℕ) (cap : d ≤ 7) (low : delta ≤ 3) (cover : 22 ≤ 1 + delta*d) :
    delta=3 ∧ d=7 := by
  have h := Nat.mul_le_mul_left delta cap
  have g := Nat.mul_le_mul_right d low
  omega
end Scalar
/-! Reduction for arbitrary 22-vertex triangle-free graphs. The middle
degree statement is an explicit premise and is not discharged here. -/
namespace Bridge
open Finset SimpleGraph PivotCover
open scoped Classical
abbrev V := Fin 25
noncomputable def deg (G : SimpleGraph V) (W : Finset V) (u : V) :=
  (W.filter (G.Adj u)).card

theorem reach (G : SimpleGraph V) (W : Finset V) (tri : G.CliqueFree 3)
    (supp : Supported G W) (sat : Saturated G W) (u : V) (hu : u ∈ W)
    (d : ℕ) (bd : ∀ x ∈ W, deg G W x ≤ d) :
    W.card ≤ 1 + deg G W u * d := by
  let A := W.filter (G.Adj u)
  let B (j : V) := insert j ((W.filter (G.Adj j)).erase u)
  have cover : W ⊆ insert u (A.biUnion B) := by
    intro x hx
    by_cases ne : u = x
    · exact mem_insert.mpr (Or.inl ne.symm)
    refine mem_insert.mpr (Or.inr (mem_biUnion.mpr ?_))
    by_cases e : G.Adj u x
    · exact ⟨x,mem_filter.mpr ⟨hx,e⟩,mem_insert_self ..⟩
    obtain ⟨j,hj,uj,xj⟩ := common tri supp sat hu hx ne e
    exact ⟨j,mem_filter.mpr ⟨hj,uj⟩,mem_insert.mpr (Or.inr (mem_erase.mpr
      ⟨Ne.symm ne,mem_filter.mpr ⟨hx,xj.symm⟩⟩))⟩
  have size (j : V) (hj : j ∈ A) : (B j).card ≤ d := by
    obtain ⟨w,e⟩ := mem_filter.mp hj
    have h := card_erase_add_one (s := W.filter (G.Adj j)) (a := u) (mem_filter.mpr ⟨hu,e.symm⟩)
    exact (card_insert_le ..).trans (h.le.trans (bd j w))
  have a := card_le_card cover
  have b := card_insert_le u (A.biUnion B)
  have c := card_biUnion_le (s := A) (t := B)
  have f := sum_le_sum size
  simp only [sum_const,smul_eq_mul] at f
  change W.card ≤ 1 + A.card * d
  omega

def Goal (G : SimpleGraph V) (W : Finset V) :=
  ∃ c : V → Bool, (∑ i ∈ W, ∑ j ∈ W,
    if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 34

end Bridge
/-! Three independent groups forced by equality in the two-step degree bound. -/
namespace Rings22
open Finset SimpleGraph Bridge PivotCover
open scoped Classical
abbrev Bag := Finset V
abbrev Graph := SimpleGraph V
noncomputable def nb (G : Graph) (A : Bag) (x : V) := A.filter (G.Adj x)
noncomputable def ct (G : Graph) (A : Bag) (x : V) := (nb G A x).card
@[simp] lemma mem_nb {G : Graph} {A : Bag} {x y : V} :
    y ∈ nb G A x ↔ y ∈ A ∧ G.Adj x y := mem_filter
variable {G : Graph} {W X Y Z : Bag} {u a b c : V}

structure Arm (G : Graph) (W : Bag) (u a : V) (X : Bag) : Prop where
  root : G.Adj u a
  ctr : a ∈ W
  six : X.card = 6
  sub : X ⊆ W
  mem : ∀ x ∈ X, G.Adj a x
  no : u ∉ X

structure Frame (G : Graph) (W : Bag) (u a b c : V) (X Y Z : Bag) : Prop where
  tri : G.CliqueFree 3
  size : W.card = 22
  hu : u ∈ W
  bd : ∀ i ∈ W, deg G W i ≤ 7
  ax : Arm G W u a X
  bys : Arm G W u b Y
  cz : Arm G W u c Z
  cover : ∀ i ∈ W, i = u ∨ i = a ∨ i = b ∨ i = c ∨ i ∈ X ∨ i ∈ Y ∨ i ∈ Z

lemma Frame.rotate (h : Frame G W u a b c X Y Z) : Frame G W u b c a Y Z X :=
  ⟨h.tri,h.size,h.hu,h.bd,h.bys,h.cz,h.ax,fun i w => by have := h.cover i w; tauto⟩

lemma Frame.parts (h : Frame G W u a b c X Y Z) :
    (Disjoint X Y ∧ Disjoint Y Z ∧ Disjoint Z X) ∧
    (∀ i ∈ X ∪ Y ∪ Z, i ≠ u ∧ i ≠ a ∧ i ≠ b ∧ i ≠ c) ∧
    a ≠ b ∧ b ≠ c ∧ a ≠ c := by
  let T := X ∪ Y ∪ Z
  let U : Bag := {u,a,b,c}
  have all : W ⊆ T ∪ U := by
    intro i hi
    have := h.cover i hi
    simp only [U,T,mem_union,mem_insert,mem_singleton]
    tauto
  have m := card_le_card all
  have z := card_union_le T U
  have f : U.card ≤ 4 := by
    dsimp [U]
    have := card_insert_le u ({a,b,c} : Bag)
    have := card_insert_le a ({b,c} : Bag)
    have := card_insert_le b ({c} : Bag)
    simp only [card_singleton] at *
    omega
  have six := h.ax.six
  have s := h.bys.six
  have t := h.cz.six
  have size := h.size
  have p : T.card ≤ (X ∪ Y).card + Z.card := card_union_le _ _
  have q := card_union_le X Y
  have eq : (X ∪ Y).card = X.card + Y.card := by omega
  have eq' : (X ∪ Y ∪ Z).card = (X ∪ Y).card + Z.card := by change T.card = _; omega
  have d := card_union_eq_card_add_card.mp eq
  obtain ⟨xz,yz⟩ := disjoint_union_left.mp (card_union_eq_card_add_card.mp eq')
  have cross := card_union_eq_card_add_card.mp (show (T ∪ U).card = T.card + U.card by omega)
  have cnt : U.card = 4 := by omega
  refine ⟨⟨d,yz,xz.symm⟩,?_,?_⟩
  · intro i hi
    have hi' : i ∉ U := fun e => disjoint_left.mp cross hi e
    simpa [U] using hi'
  · have h4 : ({a,b,c} : Bag).card ≥ 3 := by
      have r := card_insert_le u ({a,b,c} : Bag)
      change (insert u ({a,b,c} : Bag)).card = 4 at cnt
      omega
    have l (i j : V) : (insert i ({j} : Bag)).card ≤ 2 := by simpa using card_insert_le i ({j} : Bag)
    refine ⟨?_,?_,?_⟩
    · rintro rfl
      rw [insert_idem] at h4
      have := l a c; omega
    · rintro rfl
      rw [insert_eq_of_mem (mem_singleton_self b)] at h4
      have := l a b; omega
    · rintro rfl
      rw [insert_comm,insert_eq_of_mem (mem_singleton_self a)] at h4
      have := l b a; omega

set_option maxHeartbeats 900000 in
lemma makeFrame (tri : G.CliqueFree 3) (supp : Supported G W) (sat : Saturated G W)
    (size : W.card = 22) (hu : u ∈ W) (low : deg G W u = 3)
    (bd : ∀ i ∈ W, deg G W i ≤ 7) :
    ∃ a b c X Y Z, Frame G W u a b c X Y Z := by
  change (nb G W u).card = 3 at low
  obtain ⟨a,b,c,_,_,_,abc⟩ := card_eq_three.mp low
  let L (j : V) := (nb G W j).erase u
  have info (i : V) (h : i ∈ nb G W u) :
      (L i).card ≤ 6 ∧ ((L i).card = 6 → Arm G W u i (L i)) := by
    obtain ⟨w,p⟩ := mem_nb.mp h
    have z := card_erase_add_one (s:=nb G W i) (a:=u) (mem_nb.mpr ⟨hu,p.symm⟩)
    have t : (nb G W i).card ≤ 7 := bd i w
    exact ⟨by unfold L; omega,fun six => ⟨p,w,six,fun _ h => (mem_nb.mp (mem_erase.mp h).2).1,
      fun _ h => (mem_nb.mp (mem_erase.mp h).2).2,notMem_erase _ _⟩⟩
  obtain ⟨aa,ha⟩ := info a (by rw [abc]; simp)
  obtain ⟨bb,hb⟩ := info b (by rw [abc]; simp)
  obtain ⟨cc,hc⟩ := info c (by rw [abc]; simp)
  have cover (i : V) (w : i ∈ W) :
      i = u ∨ i = a ∨ i = b ∨ i = c ∨ i ∈ L a ∨ i ∈ L b ∨ i ∈ L c := by
    by_cases ne : u = i
    · exact Or.inl ne.symm
    by_cases e : G.Adj u i
    · have eq : i ∈ nb G W u := mem_nb.mpr ⟨w,e⟩
      rw [abc] at eq
      simp only [mem_insert,mem_singleton] at eq
      tauto
    obtain ⟨j,hj,uj,ij⟩ := common tri supp sat hu w ne e
    have y : j ∈ nb G W u := mem_nb.mpr ⟨hj,uj⟩
    have x : i ∈ L j := mem_erase.mpr ⟨Ne.symm ne,mem_nb.mpr ⟨w,ij.symm⟩⟩
    rw [abc] at y
    simp only [mem_insert,mem_singleton] at y
    rcases y with rfl|rfl|rfl <;> tauto
  have sub : W ⊆ (insert u (nb G W u)) ∪ (L a ∪ L b ∪ L c) := by
    intro i w
    rw [abc]
    simp only [mem_union,mem_insert,mem_singleton]
    have := cover i w
    tauto
  have p := card_le_card sub
  have q := card_union_le (insert u (nb G W u)) (L a ∪ L b ∪ L c)
  have r := card_insert_le u (nb G W u)
  have s := card_union_le (L a ∪ L b) (L c)
  have t := card_union_le (L a) (L b)
  have n : (nb G W u).card = 3 := low
  exact ⟨a,b,c,L a,L b,L c,tri,size,hu,bd,ha (by omega),hb (by omega),hc (by omega),cover⟩
variable (h : Frame G W u a b c X Y Z)
include h
lemma Frame.more {x : V} (hx : x ∈ X) : x ≠ u ∧ x ≠ a ∧ x ≠ b ∧ x ≠ c :=
  h.parts.2.1 x (mem_union_left _ (mem_union_left _ hx))

lemma Frame.full {x : V} (hx : x ∈ W) (e : G.Adj a x) (n : x ≠ u) : x ∈ X := by
  have sub : insert u X ⊆ W.filter (G.Adj a) := insert_subset (mem_filter.mpr ⟨h.hu,h.ax.root.symm⟩)
    (fun i hi => mem_filter.mpr ⟨h.ax.sub hi,h.ax.mem i hi⟩)
  have sz : (W.filter (G.Adj a)).card ≤ 7 := h.bd a h.ax.ctr
  have eq := eq_of_subset_of_card_le sub (by rw [card_insert_of_notMem h.ax.no,h.ax.six]; exact sz)
  have ku : x ∈ insert u X := by rw [eq]; exact mem_filter.mpr ⟨hx,e⟩
  exact (mem_insert.mp ku).resolve_left n

lemma Frame.ind {i j : V} (hi : i ∈ X) (hj : j ∈ X) : ¬ G.Adj i j :=
  independent h.tri (h.ax.mem i hi) (h.ax.mem j hj)

lemma Frame.degrees {i : V} (hi : i ∈ X) : ct G Y i + ct G Z i ≤ 6 := by
  have sub : insert a (nb G Y i ∪ nb G Z i) ⊆ W.filter (G.Adj i) := by
    refine insert_subset (mem_filter.mpr ⟨h.ax.ctr,(h.ax.mem i hi).symm⟩) ?_
    intro j hj
    rcases mem_union.mp hj with l|r
    · exact mem_filter.mpr ⟨h.bys.sub (mem_nb.mp l).1,(mem_nb.mp l).2⟩
    · exact mem_filter.mpr ⟨h.cz.sub (mem_nb.mp r).1,(mem_nb.mp r).2⟩
  have sep : Disjoint (nb G Y i) (nb G Z i) :=
    h.parts.1.2.1.mono (filter_subset _ _) (filter_subset _ _)
  have no : a ∉ nb G Y i ∪ nb G Z i := by
    intro ax
    rcases mem_union.mp ax with l|r
    · exact (h.rotate.more (mem_nb.mp l).1).2.2.2 rfl
    · exact (h.rotate.rotate.more (mem_nb.mp r).1).2.2.1 rfl
  have z := (card_le_card sub).trans (h.bd i (h.ax.sub hi))
  rw [card_insert_of_notMem no,card_union_of_disjoint sep] at z
  unfold ct
  omega
end Rings22
/-! Exact two-orientation inequality by eliminating the first arm and the root. -/
namespace Rings22
open Finset SimpleGraph Bridge PivotCover
open IndependentExtension
open scoped Classical
variable {G : Graph} {W X Y Z : Bag} {u a b c : V}
noncomputable def mono (G : Graph) (f : V → Bool) (i j : V) : ℕ :=
  if G.Adj i j ∧ f i = f j then 1 else 0
noncomputable def inside (G : Graph) (Y Z : Bag) (f : V → Bool) : ℕ :=
  ∑ i ∈ Y, ∑ j ∈ Z, mono G f i j
noncomputable def tally (G : Graph) (Y Z : Bag) (f : V → Bool) (v : Bool) (i : V) : ℕ :=
  ∑ j ∈ Y ∪ Z, if G.Adj i j ∧ f j = v then 1 else 0
noncomputable def tax (Y Z : Bag) (f : V → Bool) : ℕ :=
  (∑ j ∈ Y, if f j = false then 1 else 0) + (∑ j ∈ Z, if f j = true then 1 else 0)

lemma mono_sym (G : Graph) (f : V → Bool) (i j : V) : mono G f i j = mono G f j i := by
  simp only [mono,G.adj_comm i j,show (f i = f j) ↔ (f j = f i) from eq_comm]

lemma addV (G : Graph) (T : Bag) (f : V → Bool) (r : V) (hr : r ∉ T) :
    inside G (insert r T) (insert r T) f =
    inside G T T f + 2 * ∑ j ∈ T, mono G f r j := by
  unfold inside
  rw [sum_insert hr,sum_insert hr]
  simp_rw [sum_insert hr]
  rw [sum_add_distrib,show (∑ i ∈ T, mono G f i r) = ∑ i ∈ T, mono G f r i from
    sum_congr rfl (fun i _ => mono_sym G f i r),show mono G f r r = 0 by simp [mono]]
  omega

variable (h : Frame G W u a b c X Y Z)
include h
lemma Frame.exclude {i : V} (hi : i ∈ Y ∪ Z) :
    i ≠ u ∧ i ≠ a ∧ i ≠ b ∧ i ≠ c :=
  h.parts.2.1 i (by rw [union_assoc]; exact mem_union_right _ hi)

lemma Frame.notin : a ∉ Y ∪ Z ∧ b ∉ Y ∪ Z ∧ c ∉ Y ∪ Z :=
  ⟨fun p => (h.exclude p).2.1 rfl,fun p => (h.exclude p).2.2.1 rfl,
   fun p => (h.exclude p).2.2.2 rfl⟩

lemma Frame.rest : W \ insert u X = insert a (insert b (insert c (Y ∪ Z))) := by
  obtain ⟨⟨xy,yz,zx⟩,sep,_⟩ := h.parts
  ext i
  simp only [mem_sdiff,mem_insert,mem_union]
  constructor
  · rintro ⟨w,n⟩
    have := h.cover i w
    tauto
  · have sub (e : i ∈ Y ∪ Z) : i ∈ W ∧ ¬ (i = u ∨ i ∈ X) := by
      have ne := (h.exclude e).1
      rcases mem_union.mp e with y|z
      · exact ⟨h.bys.sub y,not_or.mpr ⟨ne,fun x => disjoint_left.mp xy x y⟩⟩
      · exact ⟨h.cz.sub z,not_or.mpr ⟨ne,fun x => disjoint_left.mp zx z x⟩⟩
    rintro (rfl|rfl|rfl|p)
    · exact ⟨h.ax.ctr,not_or.mpr ⟨h.ax.root.ne.symm,fun x => (h.more x).2.1 rfl⟩⟩
    · exact ⟨h.bys.ctr,not_or.mpr ⟨h.bys.root.ne.symm,fun x => (h.more x).2.2.1 rfl⟩⟩
    · exact ⟨h.cz.ctr,not_or.mpr ⟨h.cz.root.ne.symm,fun x => (h.more x).2.2.2 rfl⟩⟩
    · exact sub (mem_union.mpr p)

lemma Frame.pure (f : V → Bool) : inside G X X f = 0 :=
  sum_eq_zero fun i hi => sum_eq_zero fun j hj => by simp [mono,h.ind hi hj]

lemma Frame.inside_eq (f : V → Bool) (bf : f b = false) (cf : f c = true) :
    inside G (W \ insert u X) (W \ insert u X) f =
      2 * (inside G Y Z f + tax Y Z f) := by
  obtain ⟨ab,bc,ac⟩ := h.parts.2.2
  obtain ⟨na,nb,nc⟩ := h.notin
  have nbc : b ∉ insert c (Y ∪ Z) := by simp [bc,nb]
  have nab : a ∉ insert b (insert c (Y ∪ Z)) := by simp [ab,ac,na]
  have aa : (∑ j ∈ insert b (insert c (Y ∪ Z)), mono G f a j) = 0 := by
    refine sum_eq_zero fun j hj => ?_
    have no : ¬ G.Adj a j := by
      intro e
      rcases mem_insert.mp hj with rfl|w
      · exact independent h.tri h.ax.root h.bys.root e
      rcases mem_insert.mp w with rfl|w
      · exact independent h.tri h.ax.root h.cz.root e
      have ne := Ne.symm (h.exclude w).1
      rcases mem_union.mp w with y|z
      · exact disjoint_left.mp h.parts.1.1 (h.full (h.bys.sub y) e (Ne.symm ne)) y
      · exact disjoint_left.mp h.parts.1.2.2 z (h.full (h.cz.sub z) e (Ne.symm ne))
    simp [mono,no]
  have yz := h.parts.1.2.1
  have zeroB : (∑ j ∈ Z, mono G f b j) = 0 := by
    refine sum_eq_zero fun j hj => ?_
    have no : ¬ G.Adj b j := fun e =>
      disjoint_left.mp yz (h.rotate.full (h.cz.sub hj) e (h.rotate.rotate.more hj).1) hj
    simp [mono,no]
  have zeroC : (∑ j ∈ Y, mono G f c j) = 0 := by
    refine sum_eq_zero fun j hj => ?_
    have no : ¬ G.Adj c j := fun e =>
      disjoint_left.mp yz hj (h.rotate.rotate.full (h.bys.sub hj) e (h.rotate.more hj).1)
    simp [mono,no]
  have bb : (∑ j ∈ insert c (Y ∪ Z), mono G f b j) =
      ∑ j ∈ Y, if f j = false then 1 else 0 := by
    rw [sum_insert nc,sum_union yz,zeroB,add_zero,show mono G f b c = 0 by simp [mono,bf,cf],zero_add]
    exact sum_congr rfl fun i hi => by simp only [mono,h.bys.mem i hi,bf,true_and,show (false = f i) ↔ (f i = false) from eq_comm]
  have cc : (∑ j ∈ Y ∪ Z, mono G f c j) =
      ∑ j ∈ Z, if f j = true then 1 else 0 := by
    rw [sum_union yz,zeroC,zero_add]
    exact sum_congr rfl fun i hi => by simp only [mono,h.cz.mem i hi,cf,true_and,show (true = f i) ↔ (f i = true) from eq_comm]
  have uu : inside G (Y ∪ Z) (Y ∪ Z) f = 2 * inside G Y Z f := by
    have swap : inside G Z Y f = inside G Y Z f := by
      unfold inside
      rw [sum_comm]
      exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => mono_sym G f j i
    have py := h.rotate.pure f
    have pz := h.rotate.rotate.pure f
    unfold inside at *
    simp_rw [sum_union yz,sum_add_distrib]
    omega
  rw [h.rest,addV _ _ _ _ nab,addV _ _ _ _ nbc,addV _ _ _ _ nc,aa,bb,cc,uu]
  unfold tax
  omega
lemma Frame.rootfree {x : V} (hx : x ∈ X) : ¬ G.Adj u x :=
  independent h.tri h.ax.root.symm (h.ax.mem x hx)

set_option maxHeartbeats 750000 in
lemma Frame.orientation (bad : ¬ Goal G W) (f : V → Bool) (t : Bool) :
    17 ≤ inside G Y Z f + tax Y Z f +
      ∑ i ∈ X, min (tally G Y Z f true i + if t = true then 1 else 0)
        (tally G Y Z f false i + if t = false then 1 else 0) := by
  let N := insert u X
  let R := W \ N
  let g (i : V) := if i = a then t else if i = b then false else if i = c then true else f i
  have off {i : V} (e : i ∈ Y ∪ Z) : g i = f i := by
    obtain ⟨_,x,y,z⟩ := h.exclude e
    simp [g,x,y,z]
  obtain ⟨ab,bc,ac⟩ := h.parts.2.2
  have ga : g a = t := by simp [g]
  have gb : g b = false := by simp [g,Ne.symm ab]
  have gc : g c = true := by simp [g,Ne.symm ac,Ne.symm bc]
  have sub : N ⊆ W := insert_subset h.hu h.ax.sub
  have ind : ∀ i ∈ N, ∀ j ∈ N, ¬ G.Adj i j := by
    intro i hi j hj
    rcases mem_insert.mp hi with rfl|p <;> rcases mem_insert.mp hj with rfl|q
    · exact G.loopless.irrefl _
    · exact h.rootfree q
    · exact fun e => h.rootfree p e.symm
    · exact h.ind p q
  let S := univ.filter (fun i => g i = true)
  obtain ⟨k,eq⟩ := extendCut W N G sub ind S
  let pay (v : Bool) (i : V) := ∑ j ∈ R, if G.Adj i j ∧ g j = v then (1 : ℕ) else 0
  have test : 34 < inside G R R g + 2 * ∑ i ∈ N, min (pay true i) (pay false i) := by
    have d : 34 < (∑ i ∈ W, ∑ j ∈ W, if G.Adj i j ∧ k i = k j then (1 : ℕ) else 0) :=
      lt_of_not_ge fun e => bad ⟨k,e⟩
    rw [eq] at d
    have yes (i : V) : i ∈ S ↔ g i = true := by simp [S]
    have no (i : V) : i ∉ S ↔ g i = false := by rw [yes]; cases g i <;> decide
    have same (i j : V) : (i ∈ S ↔ j ∈ S) ↔ g i = g j := by rw [yes,yes]; cases g i <;> cases g j <;> decide
    simp only [card_filter,same] at d
    simp only [no] at d
    simp only [yes] at d
    exact d
  obtain ⟨na,nb,nc⟩ := h.notin
  have nbc : b ∉ insert c (Y ∪ Z) := by simp [bc,nb]
  have nab : a ∉ insert b (insert c (Y ∪ Z)) := by simp [ab,ac,na]
  have expand (v : Bool) (i : V) : pay v i =
      (if G.Adj i a ∧ g a = v then 1 else 0) +
      ((if G.Adj i b ∧ g b = v then 1 else 0) +
      ((if G.Adj i c ∧ g c = v then 1 else 0) + tally G Y Z f v i)) := by
    unfold pay R N
    rw [h.rest,sum_insert nab,sum_insert nbc,sum_insert nc]
    congr 1
    congr 1
    congr 1
    exact sum_congr rfl fun j hj => by rw [off hj]
  have val (v : Bool) (i : V) (hi : i ∈ X) :
      pay v i = tally G Y Z f v i + if t = v then 1 else 0 := by
    have ne := (h.more hi).1
    have ib : ¬ G.Adj i b := fun e => disjoint_left.mp h.parts.1.1 hi
      (h.rotate.full (h.ax.sub hi) e.symm ne)
    have ic : ¬ G.Adj i c := fun e => disjoint_left.mp h.parts.1.2.2
      (h.rotate.rotate.full (h.ax.sub hi) e.symm ne) hi
    rw [expand]
    simp [(h.ax.mem i hi).symm,ib,ic,ga,add_comm]
  have root (v : Bool) : tally G Y Z f v u = 0 := by
    refine sum_eq_zero fun j hj => ?_
    have no : ¬ G.Adj u j := by
      rcases mem_union.mp hj with y|z
      · exact h.rotate.rootfree y
      · exact h.rotate.rotate.rootfree z
    simp [no]
  have one : min (pay true u) (pay false u) = 1 := by
    rw [expand,expand,root,root,ga,gb,gc]
    cases t <;> simp [h.ax.root,h.bys.root,h.cz.root]
  have inner : inside G R R g = 2 * (inside G Y Z f + tax Y Z f) := by
    have fst : inside G Y Z g = inside G Y Z f := by
      refine sum_congr rfl fun i hi => sum_congr rfl fun j hj => ?_
      simp only [mono,off (mem_union_left Z hi),off (mem_union_right Y hj)]
    have snd : tax Y Z g = tax Y Z f := by
      unfold tax
      exact congrArg₂ (· + ·) (sum_congr rfl fun i hi => by rw [off (mem_union_left Z hi)])
        (sum_congr rfl fun j hj => by rw [off (mem_union_right Y hj)])
    exact (h.inside_eq g gb gc).trans (by rw [fst,snd])
  have rest : (∑ i ∈ X, min (pay true i) (pay false i)) =
      ∑ i ∈ X, min (tally G Y Z f true i + if t = true then 1 else 0)
        (tally G Y Z f false i + if t = false then 1 else 0) :=
    sum_congr rfl fun i hi => by rw [val true i hi,val false i hi]
  rw [inner,show N = insert u X from rfl,sum_insert h.ax.no,one,rest] at test
  omega

lemma Frame.bound (bad : ¬ Goal G W) (f : V → Bool) :
    34 ≤ 2 * (inside G Y Z f + tax Y Z f) +
      ∑ i ∈ X, Scalar.fee (tally G Y Z f true i) (tally G Y Z f false i) := by
  have p := h.orientation bad f true
  have q := h.orientation bad f false
  simp only [Bool.false_eq_true,Bool.true_eq_false,↓reduceIte,add_zero] at p q
  unfold Scalar.fee
  rw [sum_add_distrib]
  simp_rw [show ∀ i, min (tally G Y Z f false i) (tally G Y Z f true i + 1) =
      min (tally G Y Z f true i + 1) (tally G Y Z f false i) from fun _ => min_comm _ _]
  omega
end Rings22
/-! Every group contains at most two exceptions to the 3+3 degree pattern. -/
namespace Rings22
open Finset SimpleGraph Bridge
open scoped Classical
variable {G : Graph} {W X Y Z B C : Bag} {u a b c : V}
def Good (G : Graph) (Y Z : Bag) (x : V) : Prop := ct G Y x = 3 ∧ ct G Z x = 3
noncomputable def oddRows (G : Graph) (X Y Z : Bag) := X.filter (fun x => ¬ Good G Y Z x)
structure Regular (G : Graph) (Y Z : Bag) : Prop where
  six : Y.card = 6
  rangeD : ∀ y ∈ Y, 2 ≤ ct G Z y ∧ ct G Z y ≤ 4
  few : (Y.filter (fun y => ct G Z y ≠ 3)).card ≤ 2
lemma tally_card (G : Graph) (Y Z : Bag) (f : V → Bool) (v : Bool) (i : V) :
    tally G Y Z f v i = ((nb G (Y ∪ Z) i).filter (fun j => f j = v)).card := by
  unfold nb
  rw [filter_filter,card_filter]
  rfl

lemma tally_total (G : Graph) (Y Z : Bag) (f : V → Bool) (i : V) (yz : Disjoint Y Z) :
    tally G Y Z f true i + tally G Y Z f false i = ct G Y i + ct G Z i := by
  have hf : ((nb G (Y ∪ Z) i).filter fun j => f j = false) = ((nb G (Y ∪ Z) i).filter fun j => ¬ f j = true) := by ext j; simp
  rw [tally_card,tally_card,hf,card_filter_add_card_filter_not]
  unfold ct nb
  rw [filter_union,card_union_of_disjoint (yz.mono (filter_subset _ _) (filter_subset _ _))]

variable (h : Frame G W u a b c X Y Z) (bad : ¬ Goal G W)
include h bad
lemma Frame.mass :
    34 ≤ ∑ i ∈ X, Scalar.fee (ct G Y i) (ct G Z i) := by
  let f (i : V) := decide (i ∈ Y)
  have mem (i : V) (hi : i ∈ Y) : f i = true := by simp [f,hi]
  have no (j : V) (hj : j ∈ Z) : f j = false := by
    have n : j ∉ Y := fun y => disjoint_left.mp h.parts.1.2.1 y hj
    simp [f,n]
  have t : tax Y Z f = 0 := by
    have g : (∑ j ∈ Y, if f j = false then (1 : ℕ) else 0) = 0 :=
      sum_eq_zero fun i hi => by simp [mem i hi]
    unfold tax
    rw [g,zero_add]
    exact sum_eq_zero fun i hi => by simp [no i hi]
  have inside0 : inside G Y Z f = 0 :=
    sum_eq_zero fun i hi => sum_eq_zero fun j hj => by simp [mono,mem i hi,no j hj]
  have val (i : V) : tally G Y Z f true i = ct G Y i := by
    rw [tally_card]
    unfold ct
    congr 1
    ext j
    simp only [mem_filter,mem_nb,mem_union,f,decide_eq_true_eq]
    tauto
  have other (i : V) : tally G Y Z f false i = ct G Z i := by
    have s := tally_total G Y Z f i h.parts.1.2.1
    rw [val] at s
    omega
  have l := h.bound bad f
  simp_rw [inside0,t,val,other] at l
  simpa using l

lemma Frame.exceptions : (oddRows G X Y Z).card ≤ 2 ∧
    (∀ i ∈ X, 2 ≤ ct G Y i ∧ ct G Y i ≤ 4 ∧ 2 ≤ ct G Z i ∧ ct G Z i ≤ 4) := by
  let F (i : V) := Scalar.fee (ct G Y i) (ct G Z i)
  have mass : 34 ≤ ∑ i ∈ X, F i := h.mass bad
  have cap (i : V) (hi : i ∈ X) : F i ≤ 6 := (Scalar.localFee _ _ (h.degrees hi)).1
  constructor
  · have d (i : V) (hi : i ∈ X) : F i + (if ¬ Good G Y Z i then 1 else 0) ≤ 6 := by
      have l := cap i hi
      have eq : F i = 6 ↔ Good G Y Z i := (Scalar.localFee _ _ (h.degrees hi)).2.1
      split
      · rename_i no
        have n : F i ≠ 6 := fun e => no (eq.mp e)
        omega
      · omega
    have s := sum_le_sum d
    rw [sum_add_distrib,sum_const,h.ax.six,smul_eq_mul] at s
    unfold oddRows
    rw [card_filter]
    omega
  · intro i hi
    have upper := sum_le_sum (s := X.erase i) (fun j hj => cap j (mem_of_mem_erase hj))
    rw [sum_const,card_erase_of_mem hi,h.ax.six,smul_eq_mul] at upper
    rw [← add_sum_erase X F hi] at mass
    apply (Scalar.localFee _ _ (h.degrees hi)).2.2
    change 4 ≤ F i
    omega

lemma Frame.reg : Regular G Y Z ∧ Regular G Z Y := by
  obtain ⟨a,b⟩ := h.rotate.exceptions bad
  obtain ⟨c,d⟩ := h.rotate.rotate.exceptions bad
  refine ⟨⟨h.bys.six,fun i hi => ⟨(b i hi).1,(b i hi).2.1⟩,?_⟩,
    ⟨h.cz.six,fun i hi => (d i hi).2.2,?_⟩⟩
  · apply le_trans _ a
    exact card_le_card fun i hi => mem_filter.mpr ⟨(mem_filter.mp hi).1,
      fun g => (mem_filter.mp hi).2 g.1⟩
  · apply le_trans _ c
    exact card_le_card fun i hi => mem_filter.mpr ⟨(mem_filter.mp hi).1,
      fun g => (mem_filter.mp hi).2 g.2⟩
end Rings22
/-! Alignment of two balanced independent neighborhoods. -/
namespace Rings22
open Finset SimpleGraph Bridge
open scoped Classical
variable {G : Graph} {Y Z B C P Q : Bag}

noncomputable def countE (G : Graph) (Y Z : Bag) := ∑ i ∈ Y, ct G Z i
def EmptyRect (G : Graph) (B C : Bag) := ∀ i ∈ B, ∀ j ∈ C, ¬ G.Adj i j
lemma EmptyRect.sym (r : EmptyRect G B C) : EmptyRect G C B :=
  fun i hi j hj e => r j hj i hi e.symm

lemma ct_parts (G : Graph) (sub : B ⊆ Y) (i : V) :
    ct G (Y \ B) i + ct G B i = ct G Y i := by
  simp only [ct,nb,card_filter]
  exact sum_sdiff sub

lemma swap (G : Graph) (Y Z : Bag) : countE G Y Z = countE G Z Y := by
  simp only [countE,ct,nb,card_filter]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [G.adj_comm j i]

lemma splitE (G : Graph) (sub : B ⊆ Y) (Z : Bag) :
    countE G (Y \ B) Z + countE G B Z = countE G Y Z := sum_sdiff sub

lemma EmptyRect.zero (r : EmptyRect G B C) : countE G B C = 0 := by
  refine sum_eq_zero fun i hi => ?_
  unfold ct nb
  rw [card_filter]
  exact sum_eq_zero fun j hj => by simp [r i hi j hj]

lemma Regular.discrepancy (r : Regular G Y Z) (sub : B ⊆ Y) (sz : B.card = 3) :
    countE G (Y \ B) Z ≤ countE G B Z + 2 := by
  let e (i : V) := if ct G Z i ≠ 3 then 1 else 0
  have lim : (∑ i ∈ Y, e i) ≤ 2 := by
    have z := r.few
    rw [card_filter] at z
    exact z
  have rows : (∑ i ∈ Y \ B, ct G Z i) ≤ ∑ i ∈ Y \ B, (3+e i) := by
    refine sum_le_sum fun i hi => ?_
    have w := r.rangeD i (mem_sdiff.mp hi).1
    unfold e
    split <;> omega
  have cols : (∑ _i ∈ B, (3:ℕ)) ≤ ∑ i ∈ B, (ct G Z i+e i) := by
    refine sum_le_sum fun i hi => ?_
    have w := r.rangeD i (sub hi)
    unfold e
    split <;> omega
  rw [sum_add_distrib,sum_const,card_sdiff_of_subset sub,r.six,sz,smul_eq_mul] at rows
  rw [sum_add_distrib,sum_const,sz,smul_eq_mul] at cols
  have both := sum_sdiff (f:=e) sub
  unfold countE
  omega

lemma corner (r : Regular G Y Z) (s : Regular G Z Y) (byy : B ⊆ Y) (cz : C ⊆ Z)
    (b3 : B.card = 3) (c3 : C.card = 3) (no : EmptyRect G B C) :
    countE G (Y \ B) (Z \ C) ≤ 2 := by
  have h := r.discrepancy byy b3
  have j := s.discrepancy cz c3
  have p := splitE G byy (Z \ C)
  have q := splitE G cz (Y \ B)
  have f := splitE G byy C
  have g := splitE G cz B
  rw [swap G (Y \ B) Z] at h
  rw [swap G (Z \ C) Y] at j
  rw [swap G (Z \ C) (Y \ B),swap G C (Y \ B)] at q
  rw [no.zero,swap G Y C] at f
  rw [no.sym.zero,swap G Z B,swap G (Z \ C) B] at g
  omega

lemma row_le (G : Graph) {i : V} (hi : i ∈ Y) (Z : Bag) : ct G Z i ≤ countE G Y Z :=
  single_le_sum (f:=ct G Z) (fun _ _ => Nat.zero_le _) hi

lemma row_column (G : Graph) {i j : V} (hi : i ∈ Y) (hj : j ∈ Z) :
    ct G Z i + ct G Y j ≤ countE G Y Z + 1 := by
  have v := row_le G hj (Y.erase i)
  rw [swap] at v
  have t : ct G (Y.erase i) j + (if G.Adj j i then 1 else 0) = ct G Y j := by
    simp only [ct,nb,card_filter]
    exact sum_erase_add _ _ hi
  have eq : countE G (Y.erase i) Z + ct G Z i = countE G Y Z := sum_erase_add _ _ hi
  split at t <;> omega

structure Triple (G : Graph) (Y Z B C : Bag) : Prop where
  sub : B ⊆ Y
  sub' : C ⊆ Z
  three : B.card = 3
  three' : C.card = 3
  empty : EmptyRect G B C

lemma Triple.flip (p : Triple G Y Z B C) : Triple G Z Y C B :=
  ⟨p.sub',p.sub,p.three',p.three,p.empty.sym⟩

variable (r : Regular G Y Z) (s : Regular G Z Y) (p : Triple G Y Z B C)
    (q : Triple G Y Z P Q)
include p q
lemma common_row (six : Z.card = 6) {i : V} (hi : i ∈ B ∩ P) :
    ct G Z i ≤ (C ∩ Q).card := by
  obtain ⟨b,z⟩ := mem_inter.mp hi
  have sub : nb G Z i ⊆ Z \ (C ∪ Q) := by
    intro j hj
    obtain ⟨w,e⟩ := mem_nb.mp hj
    exact mem_sdiff.mpr ⟨w,fun h => (mem_union.mp h).elim
      (fun a => p.empty i b j a e) (fun a => q.empty i z j a e)⟩
  have l := card_le_card sub
  have k := card_union_add_card_inter C Q
  rw [card_sdiff_of_subset (union_subset p.sub' q.sub'),six] at l
  rw [p.three',q.three'] at k
  unfold ct
  omega

include r
lemma common_pos (six : Z.card = 6) (pos : 0 < (B ∩ P).card) : 2 ≤ (C ∩ Q).card := by
  obtain ⟨i,hi⟩ := card_pos.mp pos
  exact (r.rangeD i (p.sub (mem_inter.mp hi).1)).1.trans (common_row p q six hi)

omit r in
lemma common_few (six : Z.card = 6) (low : (C ∩ Q).card < 3) :
    B ∩ P ⊆ Y.filter (fun i => ct G Z i ≠ 3) := by
  intro i hi
  exact mem_filter.mpr ⟨p.sub (mem_inter.mp hi).1,ne_of_lt ((common_row p q six hi).trans_lt low)⟩

lemma heavy (six : Z.card = 6) (i2 : (B ∩ P).card = 2) (j2 : (C ∩ Q).card = 2) :
    ∃ i ∈ Y \ B, 2 ≤ ct G (Z \ C) i := by
  have sub := common_few p q six (by omega)
  have eq := eq_of_subset_of_card_le sub (r.few.trans (by omega))
  have out : 0 < (P \ B).card := by rw [card_sdiff,q.three]; omega
  obtain ⟨i,hi⟩ := card_pos.mp out
  obtain ⟨ip,ib⟩ := mem_sdiff.mp hi
  have z := q.sub ip
  have full : ct G Z i = 3 := by
    by_contra n
    have hh : i ∈ Y.filter (fun j => ct G Z j ≠ 3) := mem_filter.mpr ⟨z,n⟩
    rw [← eq] at hh
    exact ib (mem_inter.mp hh).1
  have m : nb G C i ⊆ C \ Q := by
    intro j hj
    obtain ⟨w,e⟩ := mem_nb.mp hj
    exact mem_sdiff.mpr ⟨w,fun a => q.empty i ip j a e⟩
  have l := card_le_card m
  rw [card_sdiff,p.three',inter_comm,j2] at l
  have split := ct_parts G p.sub' i
  refine ⟨i,mem_sdiff.mpr ⟨z,ib⟩,?_⟩
  unfold ct at *
  omega

include s
lemma alignment : ((B ∩ P).card = 0 ∧ (C ∩ Q).card = 0) ∨
    ((B ∩ P).card = 3 ∧ (C ∩ Q).card = 3) := by
  have h := Scalar.overlaps (B ∩ P).card (C ∩ Q).card
    ((card_le_card inter_subset_left).trans p.three.le)
    ((card_le_card inter_subset_left).trans p.three'.le)
    (common_pos r p q s.six) (common_pos s p.flip q.flip r.six)
    (fun l => (card_le_card (common_few p q s.six l)).trans r.few)
    (fun l => (card_le_card (common_few p.flip q.flip r.six l)).trans s.few)
  rcases h with z|⟨i2,j2⟩|z
  · exact Or.inl z
  · obtain ⟨i,hi,large⟩ := heavy r p q s.six i2 j2
    obtain ⟨j,hj,large'⟩ := heavy s p.flip q.flip r.six j2 i2
    exact False.elim (Scalar.noMixed _ _ _ large' large (row_column G hi hj)
      (corner r s p.sub p.sub' p.three p.three' p.empty))
  · exact Or.inr z
end Rings22
/-! The degree-three case of the 22-vertex cut problem. -/
namespace Rings22
open Finset SimpleGraph Bridge PivotCover
open scoped Classical
variable {G : Graph} {W X Y Z B C : Bag} {u a b c : V}

noncomputable def paint (B C : Bag) (i : V) : Bool := decide (i ∈ B ∪ C)
lemma paint_y (p : Triple G Y Z B C) (sep : Disjoint Y Z) {i : V} (hi : i ∈ Y) :
    paint B C i = decide (i ∈ B) := by
  have no : i ∉ C := fun z => disjoint_left.mp sep hi (p.sub' z)
  simp [paint,no]

lemma paint_z (p : Triple G Y Z B C) (sep : Disjoint Y Z) {i : V} (hi : i ∈ Z) :
    paint B C i = decide (i ∈ C) := by
  have no : i ∉ B := fun z => disjoint_left.mp sep (p.sub z) hi
  simp [paint,no]

lemma tax_eq (p : Triple G Y Z B C) (sep : Disjoint Y Z) (six : Y.card = 6) :
    tax Y Z (paint B C) = 6 := by
  have l : Y.filter (fun i => paint B C i = false) = Y \ B := by
    ext i
    by_cases y : i ∈ Y
    · simp [y,paint_y p sep y]
    · simp [y]
  have r : Z.filter (fun i => paint B C i = true) = C := by
    ext i
    by_cases z : i ∈ Z
    · simp [z,paint_z p sep z]
    · have n : i ∉ C := fun m => z (p.sub' m)
      simp [z,n]
  unfold tax
  rw [← card_filter,← card_filter,l,r,card_sdiff_of_subset p.sub,six,p.three,p.three']

lemma inside_paint (p : Triple G Y Z B C) (sep : Disjoint Y Z) :
    inside G Y Z (paint B C) = countE G (Y \ B) (Z \ C) := by
  have left : Y \ B = Y.filter fun i => i ∉ B := by ext; simp
  have right : Z \ C = Z.filter fun j => j ∉ C := by ext; simp
  unfold countE
  rw [left,right,sum_filter]
  refine sum_congr rfl fun i hi => ?_
  by_cases b : i ∈ B
  · rw [if_neg (not_not.mpr b)]
    refine sum_eq_zero fun j hj => ?_
    by_cases c : j ∈ C
    · simp [mono,p.empty i b j c]
    · simp [mono,paint_y p sep hi,paint_z p sep hj,b,c]
  · rw [if_pos b]
    unfold ct nb
    rw [filter_filter,card_filter]
    refine sum_congr rfl fun j hj => ?_
    simp [mono,paint_y p sep hi,paint_z p sep hj,b,and_comm]

lemma tally_paint (p : Triple G Y Z B C) (sep : Disjoint Y Z) (i : V) :
    tally G Y Z (paint B C) true i =
       (B ∩ nb G Y i).card + (C ∩ nb G Z i).card := by
  rw [tally_card,← card_union_of_disjoint (show Disjoint (B ∩ nb G Y i) (C ∩ nb G Z i)
    from sep.mono (inter_subset_left.trans p.sub) (inter_subset_left.trans p.sub'))]
  congr 1
  ext j
  simp only [mem_filter,paint,decide_eq_true_eq,mem_union,mem_inter,mem_nb]
  have h₁ : j ∈ B → j ∈ Y := fun e => p.sub e
  have h₂ : j ∈ C → j ∈ Z := fun e => p.sub' e
  tauto

lemma tripleOf (tri : G.CliqueFree 3) {i : V} (good : Good G Y Z i) :
    Triple G Y Z (nb G Y i) (nb G Z i) :=
  ⟨filter_subset _ _,filter_subset _ _,good.1,good.2,
    fun _ y _ z => independent tri (mem_nb.mp y).2 (mem_nb.mp z).2⟩

lemma Frame.solve (h : Frame G W u a b c X Y Z) : Goal G W := by
  by_contra bad
  obtain ⟨r,s⟩ := h.reg bad
  have limit := (h.exceptions bad).1
  have first : ∃ x ∈ X, Good G Y Z x := by
    by_contra! no
    have eq : oddRows G X Y Z = X := filter_true_of_mem no
    rw [eq,h.ax.six] at limit
    omega
  obtain ⟨x,_,good⟩ := first
  let B := nb G Y x
  let C := nb G Z x
  have p : Triple G Y Z B C := tripleOf h.tri good
  have yz := h.parts.1.2.1
  let f := paint B C
  have has := h.bound bad f
  have k : inside G Y Z f ≤ 2 := (inside_paint p yz).le.trans
    (corner r s p.sub p.sub' p.three p.three' p.empty)
  have e : tax Y Z f = 6 := tax_eq p yz r.six
  let cost (i : V) := Scalar.fee (tally G Y Z f true i) (tally G Y Z f false i)
  have point (i : V) (hi : i ∈ X) :
      cost i ≤ 1 + 5 * (if ¬ Good G Y Z i then 1 else 0) := by
    have total := tally_total G Y Z f i yz
    split
    · exact (Scalar.localFee _ _ (total.le.trans (h.degrees hi))).1
    · rename_i n
      have g := not_not.mp n
      have six : tally G Y Z f true i + tally G Y Z f false i = 6 := by
        rw [total,g.1,g.2]
      have choices := alignment r s p (tripleOf h.tri g)
      have v : tally G Y Z f true i = 0 ∨ tally G Y Z f true i = 6 := by
        rw [show f = paint B C from rfl,tally_paint p yz i]
        rcases choices with ⟨l,m⟩|⟨l,m⟩ <;> rw [l,m] <;> decide
      unfold cost Scalar.fee
      omega
  have all := sum_le_sum point
  rw [sum_add_distrib,← mul_sum,sum_const,h.ax.six,smul_eq_mul,← card_filter] at all
  change (∑ i ∈ X, cost i) ≤ 6 * 1 + 5 * (oddRows G X Y Z).card at all
  change 34 ≤ 2 * (inside G Y Z f + tax Y Z f) + ∑ i ∈ X, cost i at has
  omega

/-- Every edge-maximal triangle-free graph of order 22 and maximum degree
at most seven that has a vertex of degree at most three admits the cut. -/
theorem lowVertex (size : W.card = 22) (tri : G.CliqueFree 3)
    (supp : Supported G W) (sat : Saturated G W)
    (cap : ∀ i ∈ W, deg G W i ≤ 7) (hu : u ∈ W) (low : deg G W u ≤ 3) :
    Goal G W := by
  have rr := Bridge.reach G W tri supp sat u hu 7 cap
  rw [size] at rr
  have eq := (Scalar.reach 7 _ le_rfl low rr).1
  obtain ⟨_,_,_,_,_,_,h⟩ := makeFrame tri supp sat size hu eq cap
  exact h.solve

end Rings22
