import IndexedRows
/-! Check disjoint classes of next neighborhoods in separate proof terms.
The partition is on the neighborhood itself, not on a claimed canonical representative. -/
namespace SplitRows
open BaseCut PrefixTree Finset OpenSetBound IndexedRows NarrowRows
variable {n a lo hi : ℕ}

def code (J : Finset (Fin n)) : ℕ := ∑ j ∈ J, 2^j.val

def part (z : Fin n) (a lo hi : Nat) (moves : Index) (d k : Nat) (E : Edges n)
    (pick : Nat → Bool) : Bool :=
  if h : k < n then
    let r : Fin n := ⟨k,h⟩
    let cap := Strong.bound z a k E
    allRows (available E k cap).powerset fun J =>
      if !pick (code J) then true else
      if ¬ J.card ≤ cap then true else
      if ¬ (∀ i ∈ J, ∀ j ∈ J, (i,j) ∉ E) then true else
      let F := Eligible.add E r J
      let t := code J + 1
      match moves.find t with
      | some L => PivotRows.beat (k+1) F L
      | none => (J.card == 0 && DeepRows.vacant r lo E F) ||
          IndexedRows.check z a lo hi moves d (k+1) t F
  else false

def Clear (a lo hi k : Nat) (E : Edges n) (pick : Nat → Bool) : Prop :=
  ∀ (H : Matrix n), RangeTree.Peak H a lo hi → PrefixTree.slice H k = E →
    ∀ (hk : k < n) (J : Finset (Fin n)),
      Eligible.add E ⟨k,hk⟩ J = PrefixTree.slice H (k+1) →
      J ∈ (choices E k (Strong.bound (⟨0,by omega⟩ : Fin n) a k E)).filter
        (fun J => J.card ≤ Strong.bound (⟨0,by omega⟩ : Fin n) a k E) →
      pick (code J) = false

theorem verify (z : Fin n) (hz : z.val = 0) (moves : Index) (d k : Nat)
    (E : Edges n) (pick : Nat → Bool) (ok : part z a lo hi moves d k E pick = true) :
    Clear a lo hi k E pick := by
  rintro H h rfl hk J eq hJ
  have ze : (⟨0,by omega⟩ : Fin n) = z := Fin.ext hz.symm
  rw [ze] at hJ
  obtain ⟨choice,cap⟩ := mem_filter.mp hJ
  obtain ⟨pool,indep⟩ := mem_filter.mp choice
  rw [part,dif_pos hk] at ok
  have test := (allRows_iff _ _).mp ok J pool
  dsimp only at test
  apply Bool.eq_false_iff.mpr
  intro taken
  rw [taken,if_neg (by decide),if_neg (not_not.mpr cap),if_neg (not_not.mpr indep),eq] at test
  split at test
  · rw [PivotRows.safe h] at test
    contradiction
  · have empty := DeepRows.occupied h (⟨k,hk⟩ : Fin n)
    change DeepRows.vacant _ lo (PrefixTree.slice H k) (PrefixTree.slice H (k+1)) = false at empty
    simp [empty, IndexedRows.safe h z hz] at test

theorem combine (z : Fin n) (hz : z.val = 0) (k : Nat) (hk : k < n)
    (E : Edges n) (all : ∀ x : ℕ, ∃ p, Clear a lo hi k E p ∧ p x = true) :
    ¬ ∃ H : Matrix n, RangeTree.Peak H a lo hi ∧ PrefixTree.slice H k = E := by
  rintro ⟨H,h,rfl⟩
  have mem := Eligible.extend h z hz k hk
  rw [Eligible.nextRows, dif_pos hk] at mem
  obtain ⟨J,hJ,eq⟩ := mem_image.mp mem
  obtain ⟨p,proof,yes⟩ := all (code J)
  have ze : z = (⟨0,by omega⟩ : Fin n) := Fin.ext hz
  rw [ze] at hJ
  exact Bool.false_ne_true ((proof H h rfl hk J eq hJ).symm.trans yes)
end SplitRows
