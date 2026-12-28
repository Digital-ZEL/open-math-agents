import Strong
/-! If there is an unseen edge, every earlier vertex must miss an endpoint.
Without one the entire remaining edge budget has to cross the cut. -/
namespace Fork
open Orderly BaseCut PrefixTree Finset FixedColumns Spare
open scoped Classical
variable {n a lo hi : ℕ} {H : Matrix n}

def reduced (E : Edges n) (k d : ℕ) :=
  ∑ x ∈ univ \ late n k,
    if closed E k x then 0 else min ((late n k).card - 1) (d - seen E x)

theorem capacity (peak : RangeTree.Peak H a lo hi) (k d : ℕ)
    (cap : ∀ x, deg H x ≤ d) :
    let E := PrefixTree.slice H k
    let t := (late n k).card
    lo ≤ volume E + 2*slack E k d ∨
      2*lo ≤ 2*volume E + 4*reduced E k d + t^2 := by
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

  simp_rw [parts] at total
  rw [sum_add_distrib,same] at total
  by_cases edge : ∃ u ∈ S, ∃ v ∈ S, H u v
  case neg =>
    have zero : (∑ x ∈ S, B x) = 0 := by
      apply sum_eq_zero
      intro x hx
      have none : S.filter (H x) = ∅ := filter_eq_empty_iff.mpr
        (fun y hy e => edge ⟨x,hx,y,hy,e⟩)
      simp [B,none]
    left
    change lo ≤ volume E + 2*slack E k d
    omega
  right
  obtain ⟨u,hu,v,hv,uv⟩ := edge
  have fewer (x : Fin n) : B x ≤ S.card - 1 := by
    have lt : S.filter (H x) ⊂ S := by
      refine ⟨filter_subset _ _,fun sub => ?_⟩
      exact peak.1.tri x u v (mem_filter.mp (sub hu)).2 (mem_filter.mp (sub hv)).2 uv
    exact Nat.le_sub_one_of_lt (card_lt_card lt)
  have tight : (∑ x ∈ T, B x) ≤ reduced E k d := by
    apply sum_le_sum
    intro x hx
    split
    · rename_i eq
      have none : S.filter (H x) = ∅ :=
        filter_eq_empty_iff.mpr (freeze peak k x eq)
      simp [B,none]
    · apply le_min (fewer x)
      rw [← vis x hx]
      have := cap x
      rw [parts] at this
      change B x ≤ d - A x
      omega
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
  change 2*lo ≤ 2*volume E + 4*reduced E k d + S.card^2
  omega

def check (z : Fin n) (lo a k : ℕ) (E : Edges n) :=
  if k < 10 then true else
    let d := Strong.bound z a k E
    let t := (late n k).card
    let v := volume E
    decide (lo ≤ v + 2*slack E k d ∨ 2*lo ≤ 2*v + 4*reduced E k d + t^2)

def screen (z : Fin n) (lo hi a : ℕ) (pick : Adaptive.Hints n) (k : ℕ) (E : Edges n) :=
  Strong.screen z lo hi a pick k E && check z lo a k E
theorem safe (peak : RangeTree.Peak H a lo hi) (z : Fin n) (hz : z.val = 0)
    (k : ℕ) : check z lo a k (PrefixTree.slice H k) = true := by
  unfold check
  split
  · rfl
  exact decide_eq_true (capacity peak k _ (Strong.le_bound peak z hz k))

theorem complete (h : RangeTree.Band H a lo hi) (z : Fin n) (hz : z.val = 0)
    (pick : Adaptive.Hints n) :
    ∃ p, ∃ E ∈ enumerate a (screen z lo hi a pick) n,
      adj E = act H p ∧ RangeTree.Peak (adj E) a lo hi := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  refine ⟨p,_,RangeTree.path hp.1 _ (fun k _ =>
    Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Star.safe hp z hz pick k,Trim.safe hp k⟩,TailBound.safe hp k⟩,Strong.safe hp z hz k⟩,safe hp z hz k⟩) n le_rfl,
    RangeTree.full hp.1,?_⟩
  rw [RangeTree.full hp.1]
  exact hp
end Fork
