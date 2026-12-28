import OpenScreen
/-! Generate only independent neighborhoods that still fit the degree bound.
The restricted extension must preserve every canonical path. -/
namespace Eligible
open BaseCut PrefixTree OpenSetBound FixedColumns Spare Finset
variable {n a lo hi : ℕ} {H : Matrix n}

def add (E : Edges n) (i : Fin n) (J : Finset (Fin n)) : Edges n :=
  E ∪ J.image (fun j => (i,j))

def nextRows (z : Fin n) (a k : ℕ) (E : Edges n) : Finset (Edges n) :=
  if h : k < n then
    let d := Strong.bound z a k E
    ((choices E k d).filter fun J => J.card ≤ d).image (add E ⟨k,h⟩)
  else ∅

theorem extend (peak : RangeTree.Peak H a lo hi) (z : Fin n) (hz : z.val = 0)
    (k : ℕ) (hk : k < n) :
    PrefixTree.slice H (k+1) ∈ nextRows z a k (PrefixTree.slice H k) := by
  classical
  let E := PrefixTree.slice H k
  let d := Strong.bound z a k E
  let i : Fin n := ⟨k,hk⟩
  let J := (univ \ late n k).filter (H i)
  have cap (x : Fin n) : deg H x ≤ d := Strong.le_bound peak z hz k x
  have get (x : Fin n) : x ∈ J ↔ x.val < k ∧ H i x := by simp [J,late]
  unfold nextRows
  rw [dif_pos hk]
  refine mem_image.mpr ⟨J,mem_filter.mpr ⟨mem_filter.mpr ⟨mem_powerset.mpr ?_,?_⟩,?_⟩,?_⟩
  · intro j hj
    obtain ⟨early,e⟩ := (get j).mp hj
    refine mem_filter.mpr ⟨(mem_filter.mp hj).1,?_,?_⟩
    · apply Bool.eq_false_iff.mpr
      intro h
      exact freeze peak k j h i (mem_filter.mpr ⟨mem_univ _,le_rfl⟩) (peak.1.sym _ _ e)
    · apply lt_of_lt_of_le _ (cap j)
      unfold seen deg
      apply card_lt_card
      constructor
      · intro x hx
        exact mem_filter.mpr ⟨mem_univ _,((RangeTree.atSlice peak.1 k j x).mp (mem_filter.mp hx).2).2.2⟩
      · intro back
        have hi := back (show i ∈ univ.filter (H j) from mem_filter.mpr ⟨mem_univ _,peak.1.sym _ _ e⟩)
        exact (Nat.lt_irrefl k) ((RangeTree.atSlice peak.1 k j i).mp (mem_filter.mp hi).2).2.1
  · intro x hx y hy bad
    have edge := ((RangeTree.atSlice peak.1 k x y).mp (Or.inl bad)).2.2
    exact peak.1.tri i x y ((get x).mp hx).2 ((get y).mp hy).2 edge
  · refine le_trans (card_le_card ?_) (cap i)
    exact fun x hx => mem_filter.mpr ⟨mem_univ _,((get x).mp hx).2⟩
  · ext t
    obtain ⟨x,y⟩ := t
    simp only [add,mem_union,mem_image,get,Prod.mk.injEq,PrefixTree.slice,mem_filter,mem_univ,true_and]
    constructor
    · rintro (⟨lt,xy,e⟩|⟨j,⟨lt,e⟩,rfl,rfl⟩)
      · exact ⟨by omega,xy,e⟩
      · exact ⟨Nat.lt_succ_self _,lt,e⟩
    · rintro ⟨lt,xy,e⟩
      by_cases h : x.val < k
      · exact Or.inl ⟨h,xy,e⟩
      have same : x = i := Fin.ext (by change x.val = k; omega)
      subst x
      exact Or.inr ⟨y,⟨xy,e⟩,rfl,rfl⟩
end Eligible
