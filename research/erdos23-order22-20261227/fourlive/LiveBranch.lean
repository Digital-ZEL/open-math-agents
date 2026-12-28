import PivotRows
import Compact64
/-! Certify all continuations of a nonempty prefix. Each next row must
improve under a permutation or equal a listed graph, including all edges. -/
namespace LiveBranch
open PrefixTree BaseCut WalkLeaves
set_option maxHeartbeats 8000000
set_option maxRecDepth 32000

def unpack (m : Nat) : Edges 13 :=
  Finset.univ.filter fun e => e.2 < e.1 ∧ Aligned.graph m e.1 e.2 = true

def check (r : Fin 13) (m : Nat) (keys : List Nat) (moves : PivotRows.Table) : Bool :=
  every (Eligible.nextRows 0 8 r.val (unpack m)) fun F =>
    let u := PivotRows.code r F
    let v := m + (u <<< (r.val * (r.val-1)/2))
    if keys.contains v then decide (F = unpack v) else
      match moves.lookup u with
      | some L => PivotRows.beat (r.val+1) F L
      | none => false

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
    · contradiction

def Valid (H : Matrix 13) := ∃ r : Core13.Row, Quick13.good r = true ∧
  ∀ x y, H x y ↔ Core13.edge r.g x y = true

theorem decode (m : Nat) (x y : Fin 13) : adj (unpack m) x y ↔ Aligned.graph m x y = true := by
  have symm : Aligned.graph m y x = Aligned.graph m x y := by
    simp [Aligned.graph,max_comm,min_comm]
  rcases lt_trichotomy x y with h|h|h
  · simp [adj,unpack,h,not_lt_of_ge h.le,symm]
  · subst y; simp [adj,unpack,Aligned.graph]
  · simp [adj,unpack,h,not_lt_of_ge h.le,symm]

theorem finish {H : Matrix 13} (peak : RangeTree.Peak H 8 36 54)
    (rows : List (Nat × Core13.Row)) (ok : rows.all Aligned.valid = true)
    (hit : ∃ v ∈ rows.map Prod.fst, PrefixTree.slice H 13 = unpack v) :
    Valid H := by
  obtain ⟨v,h,eq⟩ := hit
  obtain ⟨t,ht,rfl⟩ := List.mem_map.mp h
  obtain ⟨good,key⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok t ht)
  refine ⟨t.2,good,?_⟩
  intro x y
  have same := RangeTree.full peak.1
  rw [eq] at same
  rw [← same,← of_decide_eq_true key x y]
  exact decode _ _ _
end LiveBranch
