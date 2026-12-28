import Star
/-! Two consecutive empty lower rows terminate a lexicographically maximal graph. -/
namespace Blank
open BaseCut Orderly Finset
open scoped Classical
variable {n : ℕ} {H : Matrix n}
def EmptyRow (H : Matrix n) (i : Fin n) := ∀ j < i, ¬ H i j

lemma move (top : Top H) (i : Fin n) (empty : EmptyRow H i)
    (p : Equiv.Perm (Fin n)) (prev : ∀ j < i, row H j = row (act H p) j) :
    EmptyRow (act H p) i := by
  intro j lt edge
  apply not_lt_of_ge (top p)
  unfold key
  refine List.lt_iff_exists.mpr (.inr ⟨i.val,by simp,by simp,?_,?_⟩)
  · intro k hk
    simp only [List.getElem_ofFn]
    exact prev _ hk
  simp only [List.getElem_ofFn,row]
  let S := univ.filter fun m => m < i ∧ act H p i m
  have has : S.Nonempty := ⟨j,mem_filter.mpr ⟨mem_univ _,lt,edge⟩⟩
  let m := S.min' has
  obtain ⟨_,mi,em⟩ := mem_filter.mp (S.min'_mem has)
  refine List.lt_iff_exists.mpr (.inr ⟨m.val,by simp,by simp,?_,?_⟩)
  · intro k hk
    let t : Fin n := ⟨k,by omega⟩
    have ti : t < i := lt_trans (show t < m from hk) mi
    have bad : ¬ act H p i t := fun e =>
      not_le_of_gt (show t < m from hk) (S.min'_le _ (mem_filter.mpr ⟨mem_univ _,ti,e⟩))
    simp only [List.getElem_ofFn]
    exact if_congr (show t < i ∧ H i t ↔ t < i ∧ act H p i t by simp [empty t ti,bad]) rfl rfl
  · simp only [List.getElem_ofFn]
    change (if m < i ∧ H i m then 1 else 0) < (if m < i ∧ act H p i m then 1 else 0)
    simp [show m < i from mi,show act H p i m from em,empty m mi]

lemma rows (p : Equiv.Perm (Fin n)) (r : Fin n) (fix : ∀ j < r, p j = j)
    (j : Fin n) (hj : j < r) : row H j = row (act H p) j := by
  unfold row
  apply congrArg List.ofFn
  funext t
  by_cases h : t < j
  · simp [act,fix j hj,fix t (lt_trans h hj)]
  simp [h]

theorem terminate (top : Top H) (r s : Fin n) (next : s.val = r.val + 1)
    (hr : EmptyRow H r) (hs : EmptyRow H s) :
    ∀ x y : Fin n, y < x → H x y → x < r := by
  intro x y yx edge
  by_contra! rx
  by_cases yr : y < r
  · let p := Equiv.swap r x
    have fix (j : Fin n) (hj : j < r) : p j = j :=
      Equiv.swap_apply_of_ne_of_ne hj.ne (lt_of_lt_of_le hj rx).ne
    apply move top r hr p (rows p r fix) y yr
    unfold act
    rw [fix y yr]
    simpa [p] using edge
  have rs : r < s := by omega
  let p := (Equiv.swap s x).trans (Equiv.swap r y)
  have fix (j : Fin n) (hj : j < r) : p j = j := by
    rw [show p j = Equiv.swap r y (Equiv.swap s x j) from rfl,
      Equiv.swap_apply_of_ne_of_ne (show j ≠ s by omega) (show j ≠ x by omega),
      Equiv.swap_apply_of_ne_of_ne hj.ne (show j ≠ y by omega)]
  have pre (j : Fin n) (hj : j < s) : row H j = row (act H p) j := by
    by_cases jr : j < r
    · exact rows p r fix j jr
    have eq : j = r := by omega
    subst j
    have ep := move top r hr p (rows p r fix)
    unfold row
    apply congrArg List.ofFn
    funext t
    by_cases tr : t < r
    · simp [hr t tr,ep t tr]
    simp [tr]
  apply move top s hs p pre r rs
  have ps : p s = x := by
    simp [p,Equiv.swap_apply_of_ne_of_ne (show x ≠ r by omega) yx.ne']
  have pr : p r = y := by
    simp [p,Equiv.swap_apply_of_ne_of_ne rs.ne (show r ≠ x by omega)]
  simpa [act,ps,pr] using edge
end Blank
