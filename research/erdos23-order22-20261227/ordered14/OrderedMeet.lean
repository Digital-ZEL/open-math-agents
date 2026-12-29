import OrderedBound
/-! A refinement of OpenSetBound.capacity. When all largest available
neighborhoods intersect pairwise, attaining maximum cross volume forces
an edgeless tail. Otherwise at least one cross edge is lost. -/
namespace OrderedMeet
open Orderly BaseCut PrefixTree Finset FixedColumns Spare OpenSetBound
open scoped Classical
variable {n a lo hi : ℕ} {H : Matrix n}

def meet (E : Edges n) (k d : ℕ) : Bool :=
  let u := OrderedBound.bound E k d
  let M := ((choices E k d).filter (fun I => OrderedBound.fits E k I = true)).filter fun J => J.card = u
  decide (∀ J ∈ M, ∀ L ∈ M, ∃ i ∈ J, i ∈ L)

theorem capacity (peak : RangeTree.Peak H a lo hi) (k d : ℕ)
    (cap : ∀ x, deg H x ≤ d)
    (hits : meet (PrefixTree.slice H k) k d = true) :
    let E := PrefixTree.slice H k
    let t := (late n k).card
    lo ≤ volume E + 2*(t * OrderedBound.bound E k d) ∨
    2*lo + 4 ≤ 2*volume E + 4*(t * OrderedBound.bound E k d) + t^2 := by
  let E := PrefixTree.slice H k
  let S := late n k
  let T := univ \ S
  let A (x : Fin n) := (T.filter (H x)).card
  let B (x : Fin n) := (S.filter (H x)).card
  have parts (x : Fin n) : deg H x = A x + B x := by
    simp only [deg,A,B,card_filter,T]
    rw [sum_sdiff (subset_univ S)]
  have vis (x : Fin n) (hx : x ∈ T) : A x = seen E x := by
    have early : x.val < k := by simpa [T,S,late] using hx
    apply congrArg Finset.card
    ext y
    simp only [mem_filter,mem_univ,true_and]
    change y ∈ T ∧ H x y ↔ adj (PrefixTree.slice H k) x y
    simp [RangeTree.atSlice peak.1,early,T,S,late]
  have prior : (∑ x ∈ T, A x) ≤ volume E := by
    rw [sum_congr rfl vis]
    exact sum_le_sum_of_subset (subset_univ _)
  have choice (x : Fin n) (hx : x ∈ S) : T.filter (H x) ∈ (choices E k d).filter (fun I => OrderedBound.fits E k I = true) := by
    let J := T.filter (H x)
    have mem : J ∈ choices E k d := by
      apply mem_filter.mpr
      constructor
      · apply mem_powerset.mpr
        intro j hj
        obtain ⟨jt,edge⟩ := mem_filter.mp hj
        refine mem_filter.mpr ⟨jt,?_,?_⟩
        · apply Bool.eq_false_iff.mpr
          intro frozen
          exact freeze peak k j frozen x hx (peak.1.sym _ _ edge)
        rw [← vis j jt]
        have positive : 0 < B j :=
          card_pos.mpr ⟨x,mem_filter.mpr ⟨hx,peak.1.sym _ _ edge⟩⟩
        have c := cap j
        rw [parts] at c
        omega
      · intro i hi' j hj bad
        have ij := ((RangeTree.atSlice peak.1 k i j).mp (Or.inl bad)).2.2
        exact peak.1.tri x i j (mem_filter.mp hi').2 (mem_filter.mp hj).2 ij
    exact mem_filter.mpr ⟨mem,OrderedBound.legal peak k x hx⟩
  have each (x : Fin n) (hx : x ∈ S) : A x ≤ OrderedBound.bound E k d :=
    Finset.le_sup (f := Finset.card) (choice x hx)
  have bound : (∑ x ∈ S, A x) ≤ S.card * OrderedBound.bound E k d := by
    simpa using sum_le_sum (s := S) each
  have same : (∑ x ∈ S, A x) = ∑ x ∈ T, B x := by
    simp only [A,B,card_filter]
    rw [sum_comm]
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
    simp only [show H y x ↔ H x y from ⟨peak.1.sym _ _,peak.1.sym _ _⟩]
  have total : lo ≤ (∑ x ∈ T, A x) + (∑ x ∈ T, B x) + ∑ x ∈ S, deg H x := by
    rw [← sum_add_distrib]
    simp_rw [← parts]
    rw [show T = univ \ S from rfl, sum_sdiff (subset_univ S)]
    exact peak.1.edges.1
  let K : Matrix n := fun x y => x ∈ S ∧ y ∈ S ∧ H x y
  have hK : RangeTree.Band K (n+1) 0 (∑ x, deg K x) := by
    refine ⟨fun x y e => ⟨e.2.1,e.1,peak.1.sym _ _ e.2.2⟩,
      fun x e => peak.1.ir x e.2.2,fun x y z e f g =>
        peak.1.tri x y z e.2.2 f.2.2 g.2.2,?_,Nat.zero_le _,le_rfl⟩
    intro x
    exact Nat.lt_succ_of_le ((card_le_univ _).trans_eq (Fintype.card_fin n))
  have inside := TailBound.mantel hK S (fun _ _ _ e => e.2.1)
  have eq : (∑ x ∈ S, deg K x) = ∑ x ∈ S, B x := by
    refine sum_congr rfl fun x hx => ?_
    apply congrArg Finset.card
    ext y
    simp [K,hx]
  rw [eq] at inside

  simp_rw [parts] at total
  rw [sum_add_distrib,same] at total
  change lo ≤ volume E + 2*(S.card * OrderedBound.bound E k d) ∨
    2*lo + 4 ≤ 2*volume E + 4*(S.card * OrderedBound.bound E k d) + S.card^2
  by_cases full : ∀ x ∈ S, A x = OrderedBound.bound E k d
  · left
    let M := ((choices E k d).filter (fun I => OrderedBound.fits E k I = true)).filter fun J => J.card = OrderedBound.bound E k d
    have maximal (x : Fin n) (hx : x ∈ S) : T.filter (H x) ∈ M :=
      mem_filter.mpr ⟨choice x hx, full x hx⟩
    have zero : (∑ x ∈ S, B x) = 0 := by
      apply sum_eq_zero
      intro x hx
      apply card_eq_zero.mpr
      apply eq_empty_of_forall_notMem
      intro y hy
      obtain ⟨sy,xy⟩ := mem_filter.mp hy
      unfold meet at hits
      obtain ⟨i,xi,yi⟩ := of_decide_eq_true hits _ (maximal x hx) _ (maximal y sy)
      exact peak.1.tri x y i xy (mem_filter.mp xi).2 (mem_filter.mp yi).2
    omega
  right
  push Not at full
  obtain ⟨x,hx,diff⟩ := full
  have strict : (∑ y ∈ S, A y) < S.card * OrderedBound.bound E k d := by
    simpa using sum_lt_sum (s := S) each ⟨x,hx,lt_of_le_of_ne (each x hx) diff⟩
  omega

def reject (z : Fin n) (a lo k : ℕ) (E : Edges n) : Bool :=
  let d := Strong.bound z a k E
  let t := (late n k).card
  let u := t * OrderedBound.bound E k d
  let v := volume E
  decide (v + 2*u < lo ∧ 2*v + 4*u + t^2 < 2*lo + 4) && meet E k d

theorem exclude (z : Fin n) (hz : z.val = 0) (k : ℕ) (E : Edges n)
    (pass : reject z a lo k E = true) :
    ¬ ∃ H : Matrix n, RangeTree.Peak H a lo hi ∧ PrefixTree.slice H k = E := by
  rintro ⟨H,h,rfl⟩
  obtain ⟨small,hits⟩ := Bool.and_eq_true_iff.mp pass
  obtain ⟨one,two⟩ := of_decide_eq_true small
  exact (capacity h k _ (Strong.le_bound h z hz k) hits).elim
    (Nat.not_le_of_lt one) (Nat.not_le_of_lt two)
end OrderedMeet
