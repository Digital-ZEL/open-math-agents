import TightRows
/-! For large domains test the neighborhoods before forming their image. -/
namespace WideRow
open PrefixTree BaseCut Finset PivotRows
variable {n a lo hi : ℕ}
def all (s : Finset (Finset (Fin n))) (ok : Finset (Fin n) → Bool) : Bool :=
  (s.filter fun J => ok J = false).card == 0

theorem all_iff (s : Finset (Finset (Fin n))) (ok : Finset (Fin n) → Bool) :
    all s ok = true ↔ ∀ J ∈ s, ok J = true := by
  simp [all,filter_eq_empty_iff]

def check (z r : Fin n) (a lo hi : Nat) (E : Edges n) (table : Table) : Bool :=
  let d := Strong.bound z a r.val E
  decide (2 * volume E + (late n r.val).card^2 < 2 * lo) &&
  all ((OpenSetBound.choices E r.val d).filter fun J => J.card ≤ d) fun J =>
    let F := Eligible.add E r J
    match table.lookup (code r F) with
    | some L => beat (r.val+1) F L
    | none => decide (∀ j : Fin n, j < r → (r,j) ∉ F) || !(TightRows.viable z a lo hi (r.val+1) F)

theorem exclude (z r : Fin n) (hz : z.val = 0) (E : Edges n) (table : Table)
    (pass : check z r a lo hi E table = true) :
    ¬ ∃ H : Matrix n, RangeTree.Peak H a lo hi ∧ PrefixTree.slice H r.val = E := by
  apply TightRows.exclude z r hz E table
  obtain ⟨budget,rows⟩ := Bool.and_eq_true_iff.mp pass
  refine Bool.and_eq_true_iff.mpr ⟨budget,(WalkLeaves.every_iff _ _).mpr ?_⟩
  intro F hf
  unfold Eligible.nextRows at hf
  rw [dif_pos r.isLt] at hf
  obtain ⟨J,hj,rfl⟩ := mem_image.mp hf
  exact (all_iff _ _).mp rows J hj
end WideRow
