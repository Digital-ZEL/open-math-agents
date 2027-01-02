import Audit64
namespace Sparse64
open Byte64 Read64

def scatter {α : Type} (label : α → Nat) (onBit : α → Bool) : List α → BitVec 128
  | [] => 0
  | j::js =>
    let rest := scatter label onBit js
    if onBit j then BitVec.twoPow 128 (label j) ||| rest else rest

theorem bit {α : Type} (label : α → Nat) (onBit : α → Bool) (js : List α)
    (i : Nat) (hi : i < 128) :
    (scatter label onBit js).getLsbD i = true ↔
    ∃ j ∈ js, label j = i ∧ onBit j = true := by
  induction js with
  | nil => simp [scatter]
  | cons j js ih =>
    simp only [scatter]
    cases e : onBit j with
    | false => simp [ih,e]
    | true =>
      simp only [if_true,BitVec.getLsbD_or,BitVec.getLsbD_twoPow,Bool.or_eq_true,
        Bool.and_eq_true,decide_eq_true_eq,ih,List.mem_cons]
      constructor
      · rintro (⟨_,eq⟩|⟨k,m,h⟩)
        · exact ⟨j,.inl rfl,eq,e⟩
        · exact ⟨k,.inr m,h⟩
      · rintro ⟨k,rfl|m,eq,h⟩
        · exact .inl ⟨by omega,eq⟩
        · exact .inr ⟨k,m,eq,h⟩

def expand {k : Nat} (label : Fin k → Nat) (b : BitVec 8) :=
  scatter label (fun j => b.getLsbD j.val) (List.finRange k)

theorem verified {k : Nat} (label : Fin k → Nat) (b : BitVec 8) :
    expand label b = Expand64.expand label b := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  apply Bool.eq_iff_iff.mpr
  unfold expand Expand64.expand
  rw [bit _ _ _ _ hi,BitVec.getLsbD_cast,BitVec.getLsbD_ofBoolListLE,
    List.getD_eq_getElem?_getD,List.getElem?_ofFn,dif_pos hi]
  change _ ↔ (List.finRange k).any _ = true
  simp only [List.any_eq_true,Bool.and_eq_true,beq_iff_eq]

theorem support (r : Rows) (b : BitVec 8) (i : Nat) (hi : i < 128)
    (h : (Expand64.expand (labels r) b).getLsbD i = true) : i < r.length := by
  rw [← verified,expand,bit _ _ _ _ hi] at h
  obtain ⟨j,_,eq,_⟩ := h
  rw [← eq]
  exact Fin.isLt _

example : expand (k:=2) (fun j => 2+j.val*3) 2 = 32 := by decide
example : expand (k:=2) (fun j => 2+j.val*3) 2 ≠ 2 := by decide
end Sparse64
