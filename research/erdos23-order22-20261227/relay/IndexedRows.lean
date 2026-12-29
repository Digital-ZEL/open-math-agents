import NarrowRows
import Direct
/-! Balanced lookup of candidate relabelings by a path of neighborhoods.
The checker never compares two completed edge sets for equality. -/
namespace IndexedRows
open Finset BaseCut PrefixTree Orderly WalkLeaves OpenSetBound
variable {n a lo hi : ℕ}

open NarrowRows
/- A key collision can only give a wrong suggestion. The check still tests the
actual permutation on the computed graph before accepting a branch. -/
inductive Index where
  | empty
  | node (key : Nat) (value : PivotRows.Moves) (left right : Index)

def Index.find (x : Nat) : Index → Option PivotRows.Moves
  | .empty => none
  | .node key moves left right =>
    if x < key then left.find x else if x = key then some moves else right.find x

def check (z : Fin n) (a lo hi : Nat) (moves : Index) :
    Nat → Nat → Nat → Edges n → Bool
  | 0, k, _, E => !(RangeTree.room lo hi a k E)
  | d+1, k, path, E =>
    if h : k < n then
      let r : Fin n := ⟨k,h⟩
      let cap := Strong.bound z a k E
      allRows (available E k cap).powerset fun J =>
        if k+1 = n ∧ 2*(E.card + J.card) < lo then true else
        if ¬ J.card ≤ cap then true else
        if ¬ (∀ i ∈ J, ∀ j ∈ J, (i,j) ∉ E) then true else
        let F := Eligible.add E r J
        let t := 16384*path + (∑ j ∈ J, 2^j.val : Nat) + 1
        match moves.find t with
        | some L => PivotRows.beat (k+1) F L
        | none => (J.card == 0 && DeepRows.vacant r lo E F) ||
            check z a lo hi moves d (k+1) t F
    else false

theorem safe {H : Matrix n} (h : RangeTree.Peak H a lo hi)
    (z : Fin n) (hz : z.val = 0) (moves : Index) (d k : Nat) (path : Nat) :
    check z a lo hi moves d k path (PrefixTree.slice H k) = false := by
  induction d generalizing k path with
  | zero => simp [check, RangeTree.room_safe h.1]
  | succ d ih =>
    rw [check]
    split
    · rename_i hk
      apply Bool.eq_false_iff.mpr
      intro pass
      have mem := Eligible.extend h z hz k hk
      rw [Eligible.nextRows, dif_pos hk] at mem
      obtain ⟨J,hJ,eq⟩ := Finset.mem_image.mp mem
      obtain ⟨choice,cap⟩ := Finset.mem_filter.mp hJ
      obtain ⟨pool,indep⟩ := Finset.mem_filter.mp choice
      have test := (allRows_iff _ _).mp pass J pool
      dsimp only at test
      have nok : ¬ (k+1 = n ∧ 2*((PrefixTree.slice H k).card + J.card) < lo) :=
        fun hh => Nat.not_lt_of_ge (Mass.last h k _ J eq hh.1) hh.2
      rw [if_neg nok,if_neg (not_not.mpr cap),if_neg (not_not.mpr indep),eq] at test
      split at test
      · rename_i L _
        rw [PivotRows.safe h] at test
        contradiction
      · have empty := DeepRows.occupied h (⟨k,hk⟩ : Fin n)
        change DeepRows.vacant _ lo (PrefixTree.slice H k) (PrefixTree.slice H (k+1)) = false at empty
        simp [empty, ih] at test
    · rfl

theorem exclude (z : Fin n) (hz : z.val = 0) (moves : Index) (d k : Nat) (E : Edges n)
    (pass : check z a lo hi moves d k 0 E = true) :
    ¬ ∃ H : Matrix n, RangeTree.Peak H a lo hi ∧ PrefixTree.slice H k = E := by
  rintro ⟨H,h,rfl⟩
  rw [safe h z hz] at pass
  contradiction
end IndexedRows
