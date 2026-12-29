import PivotRows
/-! Close a subtree by replaying relabelings, empty rows and the edge band at any depth.
The path only selects hints. Every rejection is checked on the actual edge set. -/
namespace DeepRows
open BaseCut PrefixTree Orderly WalkLeaves
variable {n a lo hi : ℕ}
abbrev Table := List (List Nat × PivotRows.Moves)

def vacant (r : Fin n) (lo : Nat) (E F : Edges n) : Bool :=
  decide (2 * volume E + (late n r.val).card ^ 2 < 2 * lo) &&
  decide (∀ j : Fin n, j < r → (r,j) ∉ F)

theorem occupied {H : Matrix n} (h : RangeTree.Peak H a lo hi) (r : Fin n) :
    vacant r lo (PrefixTree.slice H r.val) (PrefixTree.slice H (r.val+1)) = false := by
  apply Bool.eq_false_iff.mpr
  classical
  intro yes
  obtain ⟨limit,missing⟩ := Bool.and_eq_true_iff.mp yes
  apply (Nat.not_le_of_lt (of_decide_eq_true limit))
  apply TailBound.capacity h r
  intro j lt e
  exact of_decide_eq_true missing j lt (Finset.mem_filter.mpr ⟨Finset.mem_univ _,Nat.lt_succ_self _,lt,e⟩)

def check (z : Fin n) (a lo hi : Nat) (moves : Table) :
    Nat → Nat → List Nat → Edges n → Bool
  | 0, k, _, E => !(RangeTree.room lo hi a k E)
  | d+1, k, path, E =>
    if h : k < n then
      let r : Fin n := ⟨k,h⟩
      every (Eligible.nextRows z a k E) fun F =>
        let u := PivotRows.code r F
        let t := u :: path
        match moves.lookup t with
        | some L => PivotRows.beat (k+1) F L
        | none => (u == 0 && vacant r lo E F) || check z a lo hi moves d (k+1) t F
    else false

theorem safe {H : Matrix n} (h : RangeTree.Peak H a lo hi)
    (z : Fin n) (hz : z.val = 0) (moves : Table) (d k : Nat) (path : List Nat) :
    check z a lo hi moves d k path (PrefixTree.slice H k) = false := by
  induction d generalizing k path with
  | zero => simp [check, RangeTree.room_safe h.1]
  | succ d ih =>
    rw [check]
    split
    · rename_i hk
      apply Bool.eq_false_iff.mpr
      intro pass
      have t := (every_iff _ _).mp pass _ (Eligible.extend h z hz k hk)
      dsimp only at t
      split at t
      · rw [PivotRows.safe h] at t
        contradiction
      · have empty := occupied h (⟨k,hk⟩ : Fin n)
        change vacant _ lo (PrefixTree.slice H k) (PrefixTree.slice H (k+1)) = false at empty
        simp [empty, ih] at t
    · rfl

theorem exclude (z : Fin n) (hz : z.val = 0) (moves : Table) (d k : Nat) (E : Edges n)
    (pass : check z a lo hi moves d k [] E = true) :
    ¬ ∃ H : Matrix n, RangeTree.Peak H a lo hi ∧ PrefixTree.slice H k = E := by
  rintro ⟨H,h,rfl⟩
  exact Bool.false_ne_true ((safe h z hz moves d k []).symm.trans pass)
end DeepRows
