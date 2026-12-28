import TailBound
/-! An initial run of zeros in a canonical row closes those earlier columns
to all future vertices. -/
namespace FixedColumns
open Orderly BaseCut PrefixTree Finset
open scoped Classical
variable {n a lo hi : ℕ} {H : Matrix n}

theorem fixed (top : Top H) (r j : Fin n) (jr : j < r)
    (gap : ∀ t ≤ j, ¬ H r t) (x : Fin n) (rx : r ≤ x) : ¬ H x j := by
  intro e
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
  let S := univ.filter (H x)
  have mem : j ∈ S := mem_filter.mpr ⟨mem_univ _,e⟩
  have has : S.Nonempty := ⟨j,mem⟩
  let m := S.min' has
  have mj : m ≤ j := S.min'_le _ mem
  have mr := lt_of_le_of_lt mj jr
  have pr : p r = x := by simp [p]
  refine List.lt_iff_exists.mpr (.inr ⟨m.val,by simp,by simp,?_,?_⟩)
  · intro k hk
    let t : Fin n := ⟨k,by omega⟩
    have tm : t < m := hk
    have tr := lt_trans tm mr
    have bad : ¬ H x t := fun u =>
      not_le_of_gt tm (S.min'_le _ (mem_filter.mpr ⟨mem_univ _,u⟩))
    simp only [List.getElem_ofFn]
    exact if_congr (show t < r ∧ H r t ↔ t < r ∧ act H p r t by
      simp [act,pr,fix _ tr,gap t (le_trans tm.le mj),bad]) rfl rfl
  · simp only [List.getElem_ofFn]
    change (if m < r ∧ H r m then 1 else 0) < (if m < r ∧ act H p r m then 1 else 0)
    have yes : H x m := (mem_filter.mp (S.min'_mem has)).2
    simp [act,pr,fix _ mr,mr,yes,gap m mj]

def closed (E : Edges n) (k : ℕ) (j : Fin n) : Bool :=
  (List.finRange n).any fun r => decide (j < r ∧ r.val < k ∧ ∀ t : Fin n, t ≤ j → (r,t) ∉ E)

lemma freeze (peak : RangeTree.Peak H a lo hi) (k : ℕ) (j : Fin n)
    (test : closed (PrefixTree.slice H k) k j = true) :
    ∀ x ∈ late n k, ¬ H j x := by
  obtain ⟨r,_,ok⟩ := List.any_eq_true.mp test
  obtain ⟨jr,rk,gap⟩ := of_decide_eq_true ok
  intro x hx e
  have kx := (mem_filter.mp hx).2
  apply fixed peak.2 r j jr _ x (by omega) (peak.1.sym _ _ e)
  intro t tj edge
  exact gap t tj (mem_filter.mpr ⟨mem_univ _,rk,lt_of_le_of_lt tj jr,edge⟩)
end FixedColumns
