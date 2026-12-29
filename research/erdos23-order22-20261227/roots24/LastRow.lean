import ExactSlot
/-! Check the last row against low bits and compare permuted masks directly. -/
namespace RowMask
open PrefixTree BaseCut LiveBranch Finset
set_option maxHeartbeats 9000000

def reads (v : Nat) (p : Equiv.Perm (Fin 13)) : List (List Nat) :=
  List.ofFn fun i : Fin 13 => List.ofFn fun j : Fin 13 =>
    if j < i ∧ Aligned.graph v (p i) (p j) = true then 1 else 0

theorem reads_eq (v : Nat) (p : Equiv.Perm (Fin 13)) :
    readRows (unpack v) p 13 = reads v p := by
  have same (x y : Fin 13) : ((x,y) ∈ unpack v ∨ (y,x) ∈ unpack v) ↔
      Aligned.graph v x y = true := LiveBranch.decode v _ _
  simp [readRows,reads,same]

def beat (v : Nat) (L : PivotRows.Moves) :=
  decide (reads v (Equiv.refl _) < reads v (PivotRows.perm 13 L))

theorem noBeat {H : Matrix 13} (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (eq : PrefixTree.slice H 13 = unpack v) (L : PivotRows.Moves) :
    beat v L = false := by
  have safe := PivotRows.safe peak 13 L
  rw [eq] at safe
  have st : ∀ i : Fin 13, i.val < 13 → ((PivotRows.perm 13 L) i).val < 13 :=
    fun _ _ => Fin.isLt _
  simpa [PivotRows.beat,beat,st,reads_eq] using safe

def matchesRow (m v : Nat) (J : Finset (Fin 13)) :=
  (v % 2^66 == m) && decide (∀ j : Fin 13, j < 12 → (j ∈ J ↔ v.testBit (66+j.val) = true))

theorem extend {H : Matrix 13} {m v : Nat} {J : Finset (Fin 13)}
    (old : PrefixTree.slice H 12 = unpack m)
    (eq : Eligible.add (unpack m) 12 J = PrefixTree.slice H 13)
    (ok : matchesRow m v J = true) : PrefixTree.slice H 13 = unpack v := by
  obtain ⟨hm,test⟩ := Bool.and_eq_true_iff.mp ok
  have low := eq_of_beq hm
  have row := of_decide_eq_true test
  rw [← eq, ← old]
  ext ⟨x,y⟩
  by_cases h : y < x
  · by_cases hx : x = 12
    · subst x
      have hy : y.val < 12 := h
      simp [Eligible.add,PrefixTree.slice,unpack,h,Aligned.graph,
        max_eq_left (hy.le),min_eq_right (hy.le),
        ne_of_gt (hy),row y h]
    · have lt : x.val < 12 := by omega
      have bit : x.val * (x.val - 1) / 2 + y.val < 66 :=
        (by decide +kernel : ∀ i j : Fin 13, j < i → i.val < 12 →
          i.val * (i.val - 1) / 2 + j.val < 66) x y h lt
      have hy : y.val < x.val := h
      have e : (v % 73786976294838206464).testBit (x.val * (x.val - 1) / 2 + y.val) = v.testBit (x.val * (x.val - 1) / 2 + y.val) := by
        simpa only [bit,decide_true,Bool.true_and] using Nat.testBit_mod_two_pow v 66 (x.val * (x.val - 1) / 2 + y.val)
      rw [old,← low]
      simp [Eligible.add,unpack,h,Ne.symm hx,Aligned.graph,
        max_eq_left (hy.le),min_eq_right (hy.le),
        e]
  · rw [old,eq]
    simp [PrefixTree.slice,unpack,h]

def choices (m : Nat) :=
  let d := Strong.bound 0 8 12 (unpack m)
  (OpenSetBound.choices (unpack m) 12 d).filter fun J => J.card ≤ d

def accept (v u : Nat) (keys : List Nat) (moves : PivotRows.Table) : Bool :=
  if keys.contains v then true else
    match moves.lookup u with
    | some L => beat v L
    | none => !(RangeTree.room 36 54 8 13 (unpack v))

theorem accept_sound {H : Matrix 13} (peak : RangeTree.Peak H 8 36 54)
    (v u : Nat) (keys : List Nat) (moves : PivotRows.Table)
    (exactRow : PrefixTree.slice H 13 = unpack v) (right : accept v u keys moves = true) :
    ∃ w ∈ keys, PrefixTree.slice H 13 = unpack w := by
  unfold accept at right
  split at right
  · rename_i k
    exact ⟨_,List.contains_iff_mem.mp k,exactRow⟩
  · split at right
    · rename_i L _
      exact (Bool.false_ne_true ((noBeat peak _ exactRow L).symm.trans right)).elim
    · rw [← exactRow,RangeTree.room_safe peak.1] at right
      contradiction

def visit (m : Nat) (keys : List Nat) (moves : PivotRows.Table) (J : Finset (Fin 13)) : Bool :=
  let u := J.sum fun j => 2^j.val
  let v := m + (u <<< 66)
  matchesRow m v J && accept v u keys moves

def check (m : Nat) (keys : List Nat) (moves : PivotRows.Table) : Bool :=
  ((choices m).filter fun J => visit m keys moves J = false).card == 0

theorem memChoice {H : Matrix 13} (peak : RangeTree.Peak H 8 36 54)
    (m : Nat) (old : PrefixTree.slice H 12 = unpack m) :
    ∃ J ∈ choices m, Eligible.add (unpack m) 12 J = PrefixTree.slice H 13 := by
  have mem := Eligible.extend peak 0 rfl 12 (by decide)
  rw [old] at mem
  simp only [Eligible.nextRows,dif_pos (by decide : 12 < 13)] at mem
  exact mem_image.mp mem

theorem step {H : Matrix 13} (peak : RangeTree.Peak H 8 36 54)
    (m : Nat) (keys : List Nat) (moves : PivotRows.Table)
    (old : PrefixTree.slice H 12 = unpack m)
    (pass : check m keys moves = true) :
    ∃ v ∈ keys, PrefixTree.slice H 13 = unpack v := by
  obtain ⟨J,h,eq⟩ := memChoice peak m old
  simp only [check,beq_iff_eq,card_eq_zero,filter_eq_empty_iff] at pass
  have good : visit m keys moves J = true := Bool.eq_true_of_not_eq_false (pass h)
  unfold visit at good
  dsimp only at good
  obtain ⟨row,right⟩ := Bool.and_eq_true_iff.mp good
  exact accept_sound peak _ _ keys moves (extend old eq row) right
end RowMask
