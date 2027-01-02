import Omit64
namespace Stored64
open Policy Trace64 Link64 Read64
abbrev Idx (r : Rows) := Fin r.length

def walk (r : Rows) (b : Idx r) : List (Idx r) → Bool
 | [] => false
 | [i] => decide (i = b)
 | i::j::xs => pair Codec64.Row.edges r i j && walk r b (j::xs)

def check (r : Rows) (i j : Idx r) (xs : List (Idx r)) (off : Nat) :=
  decide (i::xs).Nodup && walk r j (i::xs) &&
    decide (xs.length + off = 4 ∨ xs.length + off = 8 ∨
            xs.length + off = 16 ∨ xs.length + off = 32)

variable {V : Type} {E : Rel V} {P : V → Prop} {B : Rel V}
variable (a : Codec64.Layout (visible E P B))
def vertex (i : Idx a.rows) := (a.name i).val

theorem edge (i j : Idx a.rows) (h : pair Codec64.Row.edges a.rows i j = true) :
    old E P (vertex a i) (vertex a j) := by
  rw [pair,Bool.or_eq_true,bit _ _ a.bound,bit _ _ a.bound] at h
  exact (a.adj i j).mpr h

theorem lift (j : Idx a.rows) (xs : List (Idx a.rows)) (h : walk a.rows j xs = true) :
    path (old E P) (xs.map (vertex a)) (vertex a j) := by
  induction xs with
  | nil => simp [walk] at h
  | cons i xs ih =>
    cases xs with
    | nil =>
      simp [walk] at h
      subst i
      rfl
    | cons t ts =>
      rw [walk,Bool.and_eq_true] at h
      exact ⟨edge a i t h.1,ih h.2⟩

theorem sound {i j : Idx a.rows} {xs : List (Idx a.rows)} {off : Nat}
    (ok : check a.rows i j xs off = true) :
    (vertex a i :: xs.map (vertex a)).Nodup ∧
    path (old E P) (vertex a i :: xs.map (vertex a)) (vertex a j) ∧
    forbidden ((xs.map (vertex a)).length + off) := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq] at ok
  have inj : Function.Injective (vertex a) := by
    intro x y e
    have f : a.name x = a.name y := Subtype.ext e
    simpa only [a.left] using congrArg a.index f
  exact ⟨ok.1.1.map inj,lift a j _ ok.1.2,by rw [List.length_map]; exact ok.2⟩

def rejected (v : V) (A : V → Prop) :=
  ∃ i j xs, (vertex a i = v ∧ A (vertex a j) ∧ check a.rows i j xs 1 = true) ∨
    (A (vertex a i) ∧ A (vertex a j) ∧ (∀ z ∈ i::xs, vertex a z ≠ v) ∧
     check a.rows i j xs 2 = true)

theorem verified (v : V) (A : V → Prop) (h : rejected a v A) :
    Omit64.obstruction E P v A := by
  obtain ⟨i,j,xs,h⟩ := h
  rcases h with ⟨rfl,t,c⟩|⟨u,t,miss,c⟩
  · exact .inl ⟨_,_,t,sound a c⟩
  · refine .inr ⟨_,_,_,u,t,?_,sound a c⟩
    intro mem
    obtain ⟨z,hz,eq⟩ := List.mem_map.mp
      (show v ∈ (i::xs).map (vertex a) from mem)
    exact miss z hz eq

def star := (Codec64.parse [1,1,1,0,4,5,6]).rows
theorem good : check star ⟨1,by decide⟩ ⟨2,by decide⟩
    [⟨3,by decide⟩,⟨2,by decide⟩] 2 = true := by decide
theorem bad : check star ⟨1,by decide⟩ ⟨2,by decide⟩
    [⟨1,by decide⟩,⟨2,by decide⟩] 2 = false := by decide
end Stored64
