import LiveBranch
/-! Use the proven volume test only when neither a terminal nor a permutation is supplied. -/
namespace BandStep
open PrefixTree BaseCut WalkLeaves LiveBranch
def check (r : Fin 13) (m : Nat) (keys : List Nat) (moves : PivotRows.Table) : Bool :=
  every (Eligible.nextRows 0 8 r.val (unpack m)) fun F =>
    let u := PivotRows.code r F
    let v := m + (u <<< (r.val * (r.val-1)/2))
    if keys.contains v then decide (F = unpack v) else
      match moves.lookup u with
      | some L => PivotRows.beat (r.val+1) F L
      | none => !(RangeTree.room 36 54 8 (r.val+1) F)

theorem step {H : Matrix 13} (peak : RangeTree.Peak H 8 36 54)
    (r : Fin 13) (m : Nat) (keys : List Nat) (moves : PivotRows.Table)
    (eq : PrefixTree.slice H r.val = unpack m)
    (pass : check r m keys moves = true) :
    ∃ v ∈ keys, PrefixTree.slice H (r.val+1) = unpack v := by
  have mem := Eligible.extend peak 0 rfl r.val r.isLt
  rw [eq] at mem
  have test := (every_iff _ _).mp pass _ mem
  dsimp only at test
  split at test
  · rename_i h
    exact ⟨_,List.contains_iff_mem.mp h,of_decide_eq_true test⟩
  · split at test
    · rename_i L _
      exact (Bool.false_ne_true ((PivotRows.safe peak _ L).symm.trans test)).elim
    · rw [RangeTree.room_safe peak.1] at test
      contradiction

end BandStep
