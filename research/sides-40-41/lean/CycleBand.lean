import SixNine
import ThreeGap

namespace NumberCube.SixNine

/-- The two label lists describe singleton and adjacent sums. Reflection of
    labels is used only at remainder two. The hypotheses are incidences of
    the supplied array, not assumptions that its sums cover an interval. -/
def Realizes (P : ℤ → Prop) (T m r : ℤ) : Prop :=
  let gap := decide (r ≠ 0)
  (∀ x, occurs id gap m x → P (T + if r = 2 then 6*m+8-x else x)) ∧
  (∀ x, occurs edges gap m x → P (2*T + if r = 2 then 2*(6*m+8)-x else x))

theorem minimum {n s : ℕ} {a m k r : ℤ} (hn : 3 ≤ n) (hm : 0 ≤ m)
    (hc : 6*m+9 = 15*(n:ℤ)^2 - 9*s) (hl : 2*(6*m+9) ≤ 3*(n:ℤ)^2)
    (hk : 0 ≤ k) (hr : 0 ≤ r ∧ r ≤ 2) (he : 3*k+r ≤ 13) (ha : 0 < endStart n a)
    (ht : 2*(endStart n a + 3*k+r)+3*(6*m+9) = 6*(n:ℤ)^2+1)
    (X : Free.Array3 ℤ n) (hs : Free.support X = s)
    (cy : Realizes (fun x => ∃ l, Free.line X l = x) (endStart n a) m r)
    (fr : ThreeGap.Frame (fun x => ∃ l, Free.line X l = x)
      (endStart n a) (3*(n:ℤ)^2) (6*m+9) (2*m+3) k r) :
    IsLeast (fixedSupport n a) s := by
  refine ThreeGap.minimum hn hc (by ring) (by omega) hl hk hr he ha ht X hs ?_ fr
  obtain ⟨single, edge⟩ := cy
  constructor
  · intro x hx hy
    let u := if r = 2 then 6*m+8-x else x
    have hv : occurs id (decide (r ≠ 0)) m u := by
      obtain ⟨h,h',_⟩ := label_sets m u hm
      cases decide (r ≠ 0)
      · apply h.mpr
        unfold u
        split <;> omega
      · apply h'.mpr
        unfold u
        split <;> omega
    obtain ⟨l,hl⟩ := single u hv
    refine ⟨l,hl.trans ?_⟩
    unfold u
    split_ifs <;> omega
  · intro y hy
    let v := y+(3*m+4)
    have hv : occurs edges (decide (r ≠ 0)) m v := by
      obtain ⟨_,_,h,h'⟩ := label_sets m v hm
      by_cases hz : r = 0
      · rw [if_pos hz] at hy
        simp only [hz, ne_eq, not_true_eq_false, decide_false]
        apply h.mpr
        unfold v
        omega
      · rw [if_neg hz] at hy
        rw [decide_eq_true hz]
        apply h'.mpr
        unfold v
        omega
    obtain ⟨l,hl⟩ := edge v hv
    refine ⟨l,hl.trans ?_⟩
    unfold v
    split_ifs <;> omega

end NumberCube.SixNine
