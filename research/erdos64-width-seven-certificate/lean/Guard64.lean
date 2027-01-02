import Stored64
namespace Guard64
open Policy Link64 Stored64

def pairCheck (r : Read64.Rows) (pivot : Nat) (targets : BitVec 128)
    (i j : Idx r) (xs : List (Idx r)) :=
  targets.getLsbD i.val && targets.getLsbD j.val &&
  (i::xs).all (fun k => k.val != pivot) && check r i j xs 2

variable {V : Type} {E : Rel V} {P : V → Prop} {B : Rel V}
variable (a : Codec64.Layout (visible E P B))
theorem verified (v : V) (A : V → Prop) (pivot : Nat) (targets : BitVec 128)
    (pv : ∀ k, vertex a k = v → k.val = pivot)
    (hit : ∀ k, targets.getLsbD (Fin.val k) = true → A (vertex a k))
    (i j : Idx a.rows) (xs : List (Idx a.rows))
    (ok : pairCheck a.rows pivot targets i j xs = true) :
    Omit64.obstruction E P v A := by
  simp only [pairCheck,Bool.and_eq_true,List.all_eq_true] at ok
  apply Stored64.verified a v A
  refine ⟨i,j,xs,.inr ⟨hit i ok.1.1.1,hit j ok.1.1.2,?_,ok.2⟩⟩
  intro k hk eq
  have h := ok.1.2 k hk
  simp [pv k eq] at h

example : pairCheck star 4 6 ⟨1,by decide⟩ ⟨2,by decide⟩
    [⟨3,by decide⟩,⟨2,by decide⟩] = true := by decide
example : pairCheck star 3 6 ⟨1,by decide⟩ ⟨2,by decide⟩
    [⟨3,by decide⟩,⟨2,by decide⟩] = false := by decide
example : pairCheck star 4 2 ⟨1,by decide⟩ ⟨2,by decide⟩
    [⟨3,by decide⟩,⟨2,by decide⟩] = false := by decide
end Guard64
