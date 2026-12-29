import OpenScreen
/-! Every visible neighborhood of a later vertex is lexicographically bounded by
each earlier row up to that row's diagonal. -/
namespace OrderedBound
open Orderly BaseCut PrefixTree Finset FixedColumns Spare OpenSetBound
open scoped Classical
variable {n a lo hi : ℕ} {H : Matrix n}

theorem compareRow (top : Top H) (r j x : Fin n) (jr : j < r) (rx : r ≤ x)
    (same : ∀ t < j, H r t ↔ H x t) (e : H x j) : H r j := by
  by_contra bad
  let p := Equiv.swap r x
  have fix (t : Fin n) (h : t < r) : p t = t :=
    Equiv.swap_apply_of_ne_of_ne h.ne (lt_of_lt_of_le h rx).ne
  apply not_lt_of_ge (top p)
  unfold key
  refine List.lt_iff_exists.mpr (.inr ⟨r.val,by simp,by simp,?_,?_⟩)
  · intro k hk
    simp only [List.getElem_ofFn]
    exact Blank.rows p r fix _ hk
  simp only [List.getElem_ofFn,row]
  have pr : p r = x := by simp [p]
  refine List.lt_iff_exists.mpr (.inr ⟨j.val,by simp,by simp,?_,?_⟩)
  · intro k hk
    let t : Fin n := ⟨k,by omega⟩
    have tj : t < j := hk
    have tr := lt_trans tj jr
    simp only [List.getElem_ofFn]
    exact if_congr (show t < r ∧ H r t ↔ t < r ∧ act H p r t by
      simp [act,pr,fix _ tr,same t tj]) rfl rfl
  simp only [List.getElem_ofFn]
  change (if j < r ∧ H r j then 1 else 0) < (if j < r ∧ act H p r j then 1 else 0)
  simp [act,pr,fix _ jr,jr,e,bad]

def fits (E : Edges n) (k : ℕ) (J : Finset (Fin n)) : Bool :=
  decide (∀ r : Fin n, r.val < k → ∀ j ∈ J, j < r →
    (∀ t : Fin n, t < j → ((r,t) ∈ E ↔ t ∈ J)) → (r,j) ∈ E)

theorem legal (peak : RangeTree.Peak H a lo hi) (k : ℕ) (x : Fin n)
    (hx : x ∈ late n k) :
    fits (PrefixTree.slice H k) k ((univ \ late n k).filter (H x)) = true := by
  apply decide_eq_true
  intro r rk j hj jr same
  have kx := (mem_filter.mp hx).2
  have rx : r ≤ x := by omega
  refine mem_filter.mpr ⟨mem_univ _,rk,jr,compareRow peak.2 r j x jr rx ?_ (mem_filter.mp hj).2⟩
  intro t tj
  have tr := tj.trans jr
  have tk : t.val < k := lt_trans tr rk
  simpa [PrefixTree.slice,late,tr,rk,tk] using same t tj

def bound (E : Edges n) (k d : ℕ) :=
  ((choices E k d).filter (fun J => fits E k J = true)).sup Finset.card
theorem capacity (peak : RangeTree.Peak H a lo hi) (k d : ℕ)
    (cap : ∀ x, deg H x ≤ d) :
    let E := PrefixTree.slice H k
    let t := (late n k).card
    lo ≤ volume E + (t * bound E k d) + t*d ∧
      2*lo ≤ 2*volume E + 4*(t * bound E k d) + t^2 := by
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
  have each (x : Fin n) (hx : x ∈ S) : A x ≤ bound E k d := by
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
    have ok : J ∈ (choices E k d).filter (fun I => fits E k I = true) := mem_filter.mpr ⟨mem,legal peak k x hx⟩
    exact Finset.le_sup (f := Finset.card) ok
  have totalBound : (∑ x ∈ S, A x) ≤ S.card * bound E k d := by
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
  have upper : (∑ x ∈ S, deg H x) ≤ S.card*d := by
    simpa using (sum_le_sum (s := S) (fun x _ => cap x))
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
  change lo ≤ volume E + (S.card * bound E k d) + S.card*d ∧
    2*lo ≤ 2*volume E + 4*(S.card * bound E k d) + S.card^2
  constructor
  · omega
  simp_rw [parts] at total
  rw [sum_add_distrib,same] at total
  omega
def reject (z : Fin n) (a lo k : ℕ) (E : Edges n) : Bool :=
  let d := Strong.bound z a k E
  let t := (late n k).card
  let u := t * bound E k d
  let v := volume E
  decide (v + u + t*d < lo ∨ 2*v + 4*u + t^2 < 2*lo)

theorem exclude (z : Fin n) (hz : z.val = 0) (k : ℕ) (E : Edges n)
    (pass : reject z a lo k E = true) :
    ¬ ∃ H : Matrix n, RangeTree.Peak H a lo hi ∧ PrefixTree.slice H k = E := by
  rintro ⟨H,h,rfl⟩
  obtain ⟨one,two⟩ := capacity h k _ (Strong.le_bound h z hz k)
  exact (of_decide_eq_true pass).elim (Nat.not_lt_of_ge one) (Nat.not_lt_of_ge two)
end OrderedBound
