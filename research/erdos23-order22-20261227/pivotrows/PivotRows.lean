import Eligible
import OpenScreen
import WalkLeaves
/-! An improving permutation or a failed capacity test excludes each possible next row. -/
namespace PivotRows
open BaseCut PrefixTree Orderly WalkLeaves
variable {n a lo hi : ℕ}
abbrev Moves := List (Nat × Nat)
def perm (n : Nat) (L : Moves) : Equiv.Perm (Fin n) :=
  L.foldl (fun p xy =>
    if h : xy.1 < n ∧ xy.2 < n then
      (Equiv.swap (⟨xy.1,h.1⟩ : Fin n) ⟨xy.2,h.2⟩).trans p
    else p) (Equiv.refl _)

def beat (k : Nat) (E : Edges n) (L : Moves) : Bool :=
  let p := perm n L
  decide (∀ i : Fin n, i.val < k → (p i).val < k) &&
    decide (readRows E (Equiv.refl _) k < readRows E p k)

theorem safe {H : Matrix n} (h : RangeTree.Peak H a lo hi) (k : Nat) (L : Moves) :
    beat k (PrefixTree.slice H k) L = false := by
  apply Bool.eq_false_iff.mpr
  intro yes
  obtain ⟨st,lt⟩ := Bool.and_eq_true_iff.mp yes
  have bad := of_decide_eq_true lt
  have ok := of_decide_eq_true st
  rw [RangeTree.read_eq h.1 k _ (fun _ t => t), RangeTree.read_eq h.1 k _ ok] at bad
  exact (not_lt_of_ge (prefixBound H h.2 (perm n L) k)) bad

abbrev Table := List (Nat × Moves)
def code (r : Fin n) (E : Edges n) : Nat :=
  ((List.finRange n).filter (fun j => decide ((r,j) ∈ E))).foldl (fun x j => x + 2^j.val) 0

def check (z r : Fin n) (a lo : Nat) (E : Edges n) (table : Table) : Bool :=
  decide (2 * volume E + (late n r.val).card^2 < 2 * lo) &&
  every (Eligible.nextRows z a r.val E) fun F =>
    match table.lookup (code r F) with
    | some L => beat (r.val+1) F L
    | none => decide (∀ j : Fin n, j < r → (r,j) ∉ F)

theorem exclude (z r : Fin n) (hz : z.val = 0) (E : Edges n) (table : Table)
    (pass : check z r a lo E table = true) :
    ¬ ∃ H : Matrix n, RangeTree.Peak H a lo hi ∧ PrefixTree.slice H r.val = E := by
  classical
  rintro ⟨H,h,rfl⟩
  obtain ⟨budget,rows⟩ := Bool.and_eq_true_iff.mp pass
  have test := (every_iff _ _).mp rows _ (Eligible.extend h z hz r.val r.isLt)
  split at test
  · rename_i L _
    exact Bool.false_ne_true ((safe h _ L).symm.trans test)
  · have missing := of_decide_eq_true test
    apply (Nat.not_le_of_lt (of_decide_eq_true budget))
    apply TailBound.capacity h r
    intro j lt e
    exact missing j lt (Finset.mem_filter.mpr ⟨Finset.mem_univ _,Nat.lt_succ_self _,lt,e⟩)
end PivotRows
