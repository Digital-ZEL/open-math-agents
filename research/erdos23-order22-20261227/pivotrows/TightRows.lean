import MixedRows
/-! Include the maximum-degree test before estimating independence. -/
namespace TightRows
open PivotRows BaseCut PrefixTree Orderly WalkLeaves
variable {n a lo hi : ℕ}
def viable (z : Fin n) (a lo hi k : Nat) (E : Edges n) :=
  Star.valid z lo hi k E && MixedRows.viable z a lo k E

def check (z r : Fin n) (a lo hi : Nat) (E : Edges n) (table : Table) : Bool :=
  decide (2 * volume E + (late n r.val).card^2 < 2 * lo) &&
  every (Eligible.nextRows z a r.val E) fun F =>
    match table.lookup (code r F) with
    | some L => beat (r.val+1) F L
    | none => decide (∀ j : Fin n, j < r → (r,j) ∉ F) || !(viable z a lo hi (r.val+1) F)

theorem exclude (z r : Fin n) (hz : z.val = 0) (E : Edges n) (table : Table)
    (pass : check z r a lo hi E table = true) :
    ¬ ∃ H : Matrix n, RangeTree.Peak H a lo hi ∧ PrefixTree.slice H r.val = E := by
  classical
  rintro ⟨H,h,rfl⟩
  obtain ⟨budget,rows⟩ := Bool.and_eq_true_iff.mp pass
  have test := (every_iff _ _).mp rows _ (Eligible.extend h z hz r.val r.isLt)
  split at test
  · rename_i L _
    exact Bool.false_ne_true ((PivotRows.safe h _ L).symm.trans test)
  · have ok (k : Nat) : viable z a lo hi k (PrefixTree.slice H k) = true :=
      Bool.and_eq_true_iff.mpr ⟨(Bool.and_eq_true_iff.mp (Star.safe h z hz (fun _ _ => []) k)).2,
      Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
        ⟨OpenSetBound.safe h z hz k,Fork.safe h z hz k⟩,
        decide_eq_true (Joint.capacity h k _ (Strong.le_bound h z hz k))⟩⟩
    have missing := of_decide_eq_true ((Bool.or_eq_true_iff.mp test).resolve_right (by rw [ok]; decide))
    apply (Nat.not_le_of_lt (of_decide_eq_true budget))
    apply TailBound.capacity h r
    intro j lt e
    exact missing j lt (Finset.mem_filter.mpr ⟨Finset.mem_univ _,Nat.lt_succ_self _,lt,e⟩)
end TightRows
