import FixedColumns
/-! Bound all still possible edges using visible degree deficits,
closed columns and the unseen induced subgraph. -/
namespace Spare
open Orderly BaseCut PrefixTree Finset FixedColumns
open scoped Classical
variable {n a lo hi : ℕ} {H : Matrix n}

def seen (E : Edges n) (x : Fin n) :=
  (univ.filter fun y => (x,y) ∈ E ∨ (y,x) ∈ E).card

def slack (E : Edges n) (k d : ℕ) :=
  ∑ x ∈ univ \ late n k,
    if closed E k x then 0 else min (late n k).card (d - seen E x)

theorem capacity (peak : RangeTree.Peak H a lo hi) (k d : ℕ)
    (cap : ∀ x, deg H x ≤ d) :
    let E := PrefixTree.slice H k
    let t := (late n k).card
    lo ≤ volume E + slack E k d + t*d ∧
      2*lo ≤ 2*volume E + 4*slack E k d + t^2 := by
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
  have cross : (∑ x ∈ T, B x) ≤ slack E k d := by
    apply sum_le_sum
    intro x hx
    split
    · rename_i eq
      have none : S.filter (H x) = ∅ :=
        filter_eq_empty_iff.mpr (freeze peak k x eq)
      simp [B,none]
    · apply le_min (card_le_card (filter_subset _ _))
      rw [← vis x hx]
      have := cap x
      rw [parts] at this
      change B x ≤ d - A x
      omega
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
  change lo ≤ volume E + slack E k d + S.card*d ∧
    2*lo ≤ 2*volume E + 4*slack E k d + S.card^2
  constructor
  · omega
  simp_rw [parts] at total
  rw [sum_add_distrib,same] at total
  omega
end Spare
