import Codec64
namespace Packed64
open Codec64
variable {V W : Type} {G : Graph V} {H : Graph W} {n m : Nat}
structure Order (G : Graph V) (n : Nat) where
  bound : n ≤ 126
  p : Fin n → V
  q : V → Fin n
  left : ∀ i, q (p i) = i
  right : ∀ v, p (q v) = v
  sym : ∀ R, R = G.edge ∨ R = G.ban → ∀ x y, R x y → R y x
  ir : ∀ R, R = G.edge ∨ R = G.ban → ∀ x, ¬R x x

noncomputable section
open scoped Classical
variable (a : Order G n)
def prev (R : V → V → Prop) (j : Fin n) : List Index :=
  ((List.finRange n).filter (fun i => decide (i < j ∧ R (a.p i) (a.p j)))).map
    (fun i => ⟨i.val,Nat.lt_of_lt_of_le i.isLt a.bound⟩)
def row (j : Fin n) : Row :=
  ⟨G.active (a.p j),prev a G.edge j,prev a G.ban j⟩

theorem mem (R : V → V → Prop) (i j : Fin n) :
    (⟨i.val,Nat.lt_of_lt_of_le i.isLt a.bound⟩ : Index) ∈ prev a R j ↔
    i.val < j.val ∧ R (a.p i) (a.p j) := by
  simp only [prev,List.mem_map,List.mem_filter,List.mem_finRange,true_and,decide_eq_true_eq]
  constructor
  · rintro ⟨k,h,e⟩
    have : k = i := Fin.ext (congrArg (fun x : Index => x.val) e)
    subst k
    exact h
  · exact fun h => ⟨i,h,rfl⟩

theorem recover (R : V → V → Prop) (r : R = G.edge ∨ R = G.ban) (i j : Fin n) :
    R (a.p i) (a.p j) ↔
    (i.val < j.val ∧ ⟨i.val,Nat.lt_of_lt_of_le i.isLt a.bound⟩ ∈ prev a R j) ∨
    (j.val < i.val ∧ ⟨j.val,Nat.lt_of_lt_of_le j.isLt a.bound⟩ ∈ prev a R i) := by
  rw [mem,mem]
  constructor
  · intro h
    rcases Nat.lt_trichotomy i.val j.val with l|e|l
    · exact .inl ⟨l,l,h⟩
    · have : i = j := Fin.ext e
      subst j
      exact (a.ir R r _ h).elim
    · exact .inr ⟨l,l,a.sym R r _ _ h⟩
  · rintro (⟨_,_,h⟩|⟨_,_,h⟩)
    · exact h
    · exact a.sym R r _ _ h

def layout : Layout G := by
  have L : (List.ofFn (row a)).length = n := List.length_ofFn
  let castIdx := fun i : Fin (List.ofFn (row a)).length => Fin.cast L i
  have get (i : Fin (List.ofFn (row a)).length) :
      (List.ofFn (row a)).get i = row a (castIdx i) := by
    simp [List.get_eq_getElem,castIdx]
    rfl
  refine ⟨List.ofFn (row a), Nat.le_trans (Nat.le_of_eq L) a.bound, fun i => a.p (castIdx i),
    fun v => Fin.cast L.symm (a.q v),?_,?_,?_,?_,?_⟩
  · intro i; simp [a.left,castIdx]
  · intro v; simp [castIdx,a.right]
  · intro i; rw [get]; rfl
  · intro i j; rw [get,get]; exact recover a G.edge (.inl rfl) (castIdx i) (castIdx j)
  · intro i j; rw [get,get]; exact recover a G.ban (.inr rfl) (castIdx i) (castIdx j)

theorem verified (b : Order H m)
    (h : encode (List.ofFn (row a)) = encode (List.ofFn (row b))) :
    isomorphic G H := Codec64.verified (layout a) (layout b) h
end
end Packed64
