import Fork
/-! Each future neighborhood on the visible side is independent and can
only use columns still open with positive residual degree. -/
namespace OpenSetBound
open Orderly BaseCut PrefixTree Finset FixedColumns Spare
open scoped Classical
variable {n a lo hi : ℕ} {H : Matrix n}

def available (E : Edges n) (k d : ℕ) :=
  (univ \ late n k).filter fun j => closed E k j = false ∧ seen E j < d

def choices (E : Edges n) (k d : ℕ) :=
  (available E k d).powerset.filter fun J =>
    ∀ i ∈ J, ∀ j ∈ J, (i,j) ∉ E

def alpha (E : Edges n) (k d : ℕ) :=
  (choices E k d).sup Finset.card

theorem capacity (peak : RangeTree.Peak H a lo hi) (k d : ℕ)
    (cap : ∀ x, deg H x ≤ d) :
    let E := PrefixTree.slice H k
    let t := (late n k).card
    lo ≤ volume E + (t * alpha E k d) + t*d ∧
      2*lo ≤ 2*volume E + 4*(t * alpha E k d) + t^2 := by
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
  have each (x : Fin n) (hx : x ∈ S) : A x ≤ alpha E k d := by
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
    exact Finset.le_sup (f := Finset.card) mem
  have bound : (∑ x ∈ S, A x) ≤ S.card * alpha E k d := by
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
  change lo ≤ volume E + (S.card * alpha E k d) + S.card*d ∧
    2*lo ≤ 2*volume E + 4*(S.card * alpha E k d) + S.card^2
  constructor
  · omega
  simp_rw [parts] at total
  rw [sum_add_distrib,same] at total
  omega
end OpenSetBound
