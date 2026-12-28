import Outside87
/-! A concrete order-13 prefix determines its last row on any peak path. -/
namespace Saturated
open BaseCut Finset TwoTrees
open scoped Classical
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000
def m : Nat := 47853302990573353035
def neighbors (x : Fin 13) :=
  univ.filter fun y : Fin 13 => Aligned.graph m x y = true

theorem four : ∀ x : Fin 13, x.val < 12 → (neighbors x).card = 4 := by decide +kernel
theorem last : ∀ x y : Fin 13, Aligned.graph m x y = true → x.val < 12 ∧ y.val < 12 := by decide +kernel

theorem forced {H : Matrix 13} (peak : RangeTree.Peak H 8 36 54)
    (visible : ∀ x y : Fin 13, x.val < 12 → y.val < 12 → (H x y ↔ Aligned.graph m x y = true)) :
    Row13 H := by
  have cap (x : Fin 13) : deg H x ≤ 4 := by
    by_contra! big
    have e := Star.forced peak (0 : Fin 13) x rfl (5 : Fin 13) (by decide) big
    exact (by decide : Aligned.graph m 5 0 ≠ true)
      ((visible 5 0 (by decide) (by decide)).mp e)
  have same (x : Fin 13) (hx : x.val < 12) : neighbors x = univ.filter (H x) := by
    apply eq_of_subset_of_card_le
    · intro y hy
      have g := (mem_filter.mp hy).2
      exact mem_filter.mpr ⟨mem_univ _, (visible x y hx (last x y g).2).mpr g⟩
    rw [four x hx]
    exact cap x
  have only (x y : Fin 13) (e : H x y) : y.val < 12 := by
    by_cases hx : x.val < 12
    · have mem : y ∈ neighbors x := by rw [same x hx]; exact mem_filter.mpr ⟨mem_univ _,e⟩
      exact (last x y (mem_filter.mp mem).2).2
    by_contra hy
    have eq : x = y := Fin.ext (by omega)
    subst y
    exact peak.1.ir x e
  let t := Aligned.rows[43]'(by decide)
  have ok : Aligned.valid t = true :=
    List.all_eq_true.mp Aligned.verified.2.2 t (List.getElem_mem _)
  have id : t.1 = m := by decide +kernel
  obtain ⟨good,key⟩ := Bool.and_eq_true_iff.mp ok
  refine ⟨t.2,good,fun x y => ?_⟩
  rw [← of_decide_eq_true key x y,id]
  constructor
  · exact fun e => (visible x y (only y x (peak.1.sym _ _ e)) (only x y e)).mp e
  exact fun e => (visible x y (last x y e).1 (last x y e).2).mpr e
end Saturated
