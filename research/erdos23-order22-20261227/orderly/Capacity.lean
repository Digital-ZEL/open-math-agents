import PrefixTree
/-! A partial graph must still be able to reach the target edge interval. -/
namespace PrefixTree
open BaseCut Orderly Finset
variable {n a : ℕ}

def volume (E : Edges n) : ℕ :=
  ∑ i : Fin n, (univ.filter fun j => (i,j) ∈ E ∨ (j,i) ∈ E).card
def late (n k : ℕ) := (univ : Finset (Fin n)).filter fun i => k ≤ i.val
def room (a k : ℕ) (E : Edges n) : Bool :=
  decide (volume E ≤ 54 ∧ 36 ≤ volume E + 2 * ((late n k).card * (a-1)))

lemma room_safe {H : Matrix n} (h : Input H a) (k : ℕ) :
    room a k (slice H k) = true := by
  classical
  let b (x y : Fin n) : ℕ := if H x y then 1 else 0
  let c (x y : Fin n) : ℕ := if k ≤ x.val then b x y else 0
  let u (x y : Fin n) : ℕ := if adj (slice H k) x y then 1 else 0
  have row (x : Fin n) : deg H x = ∑ y, b x y := by rw [deg,card_filter]
  have eq : volume (slice H k) = ∑ x, ∑ y, u x y := by
    unfold volume
    simp only [card_filter,u,adj]
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
    by_cases z : (x,y) ∈ slice H k ∨ (y,x) ∈ slice H k <;> simp [z]
  have bound : (∑ x, ∑ y, c x y) ≤ (late n k).card * (a-1) := by
    calc
      _ = ∑ x ∈ late n k, deg H x := by
        rw [late,sum_filter]
        apply sum_congr rfl
        intro x _
        by_cases z : k ≤ x.val <;> simp [c,z,row]
      _ ≤ ∑ _x ∈ late n k, (a-1) := sum_le_sum fun x _ => Nat.le_sub_one_of_lt (h.cap x)
      _ = _ := by simp
  have below : volume (slice H k) ≤ ∑ x, deg H x := by
    rw [eq]
    simp_rw [row]
    refine sum_le_sum fun x _ => sum_le_sum fun y _ => ?_
    unfold u b
    split
    · rename_i t
      simp [((atSlice h k x y).mp t).2.2]
    · exact Nat.zero_le _
  have all : (∑ x, deg H x) ≤ volume (slice H k) +
      (∑ x, ∑ y, c x y) + ∑ y, ∑ x, c y x := by
    rw [eq]
    conv_rhs =>
      rhs
      rw [sum_comm]
    simp only [row,← sum_add_distrib]
    refine sum_le_sum fun x _ => sum_le_sum fun y _ => ?_
    by_cases t : H x y
    · have s := h.sym _ _ t
      by_cases i : k ≤ x.val <;> by_cases j : k ≤ y.val <;>
        simp [u,c,b,atSlice h,t,s,i,j,show x.val < k ↔ ¬ k ≤ x.val from lt_iff_not_ge,
          show y.val < k ↔ ¬ k ≤ y.val from lt_iff_not_ge]
    · simp [b,t]
  have lo := h.edges.1
  exact decide_eq_true ⟨below.trans h.edges.2,by omega⟩

def screen (a : ℕ) (tests : ℕ → List (Equiv.Perm (Fin n))) (k : ℕ) (E : Edges n) : Bool :=
  keep a tests k E && room a k E

theorem screened {H : Matrix n} (d : Domain H a) (tests : ℕ → List (Equiv.Perm (Fin n))) :
    slice H n ∈ enumerate a (screen a tests) n := by
  apply path d.1 _ _ n le_rfl
  intro k _
  exact Bool.and_eq_true_iff.mpr ⟨safe d tests k,room_safe d.1 k⟩
end PrefixTree
