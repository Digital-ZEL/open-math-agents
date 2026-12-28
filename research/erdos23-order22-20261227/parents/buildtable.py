from pathlib import Path
ns=[f'Group{i:02}' for i in range(32)]
Path('Census79.lean').write_text('\n'.join('import '+n for n in ns)+'''
/-! Assemble the checked rows, certifying distinct masks by a linear scan. -/
namespace Census79
set_option maxRecDepth 50000
set_option maxHeartbeats 90000000
def rows : List (Nat × Core13.Row) := [
'''+',\n'.join(n+'.rows' for n in ns)+'''].flatten

def increasing : Nat → List Nat → Bool
  | _, [] => true
  | lo, x::xs => decide (lo ≤ x) && increasing (x+1) xs

theorem ordered {xs : List Nat} {lo : Nat} (h : increasing lo xs = true) :
    (∀ x ∈ xs, lo ≤ x) ∧ xs.Nodup := by
  induction xs generalizing lo with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨le,rest⟩ := Bool.and_eq_true_iff.mp h
    have bound := of_decide_eq_true le
    obtain ⟨lower,nd⟩ := ih rest
    constructor
    · intro y hy
      rcases List.mem_cons.mp hy with rfl|mem
      · exact bound
      exact Nat.le_trans bound (Nat.le_of_succ_le (lower y mem))
    · exact List.nodup_cons.mpr ⟨fun mem => Nat.not_succ_le_self x (lower x mem),nd⟩

theorem verified : rows.length = 3045 ∧ (rows.map Prod.fst).Nodup ∧
    rows.all Aligned.valid = true := by
  refine ⟨?_,(ordered (lo := 0) ?_).2,?_⟩
  · decide +kernel
  · decide +kernel
  · simp only [rows,List.all_flatten,List.all_cons,List.all_nil,
      '''+',\n      '.join(n+'.checked' for n in ns)+''',Bool.true_and]
end Census79
''')
