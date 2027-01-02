import Successor64
namespace Expand64
open Successor64

def expand {k : Nat} (labels : Fin k → Nat) (bits : BitVec 8) : BitVec 128 :=
  (BitVec.ofBoolListLE (List.ofFn (fun i : Fin 128 =>
    (List.finRange k).any (fun j => labels j == i.val && bits.getLsbD j.val)))).cast List.length_ofFn

theorem verified {V : Type} {k : Nat} (ordered : Fin k → V)
    (idx : V → Nat) (A : V → Prop) (bits : BitVec 8)
    (cover : ∀ v, A v → ∃ j, ordered j = v)
    (matchesBit : ∀ j, bits.getLsbD j.val = true ↔ A (ordered j)) :
    expand (fun j => idx (ordered j)) bits = mask idx A := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  apply Bool.eq_iff_iff.mpr
  rw [code idx A i hi]
  unfold expand
  rw [BitVec.getLsbD_cast,BitVec.getLsbD_ofBoolListLE,List.getD_eq_getElem?_getD,List.getElem?_ofFn,dif_pos hi]
  change (List.finRange k).any _ = true ↔ _
  simp only [List.any_eq_true,Bool.and_eq_true,beq_iff_eq,matchesBit]
  constructor
  · rintro ⟨j,_,eq,h⟩
    exact ⟨ordered j,eq,h⟩
  · rintro ⟨v,eq,h⟩
    obtain ⟨j,rfl⟩ := cover v h
    exact ⟨j,by simp,eq,h⟩

set_option maxRecDepth 8192
example : expand (k:=2) (fun j => 2+j.val*3) 2 = 32 := by decide
example : expand (k:=2) (fun j => 2+j.val*3) 2 ≠ 2 := by decide
end Expand64
