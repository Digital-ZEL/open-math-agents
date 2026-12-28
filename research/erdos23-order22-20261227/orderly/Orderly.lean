import BaseCut
/-! A unique representative per admissible orbit. The key reads the lower triangle
one row at a time. Every prefix must already be lexicographically maximal. -/
namespace Orderly
open Finset BaseCut
open scoped Classical
variable {n a : ℕ} (H : Matrix n)

def act (p : Equiv.Perm (Fin n)) : Matrix n := fun x y => H (p x) (p y)
noncomputable def row (i : Fin n) : List ℕ :=
  List.ofFn fun j : Fin n => if j < i ∧ H i j then 1 else 0
noncomputable def key := List.ofFn (row H)
def Top : Prop := ∀ p, key (act H p) ≤ key H
def Domain (a : ℕ) : Prop := Input H a ∧ Top H

lemma relabel (h : Input H a) (p : Equiv.Perm (Fin n)) : Input (act H p) a := by
  have d (x : Fin n) : deg (act H p) x = deg H (p x) := by
    simp only [deg,card_filter]
    exact Fintype.sum_equiv p _ _ (fun _ => rfl)
  have mass := Fintype.sum_equiv p _ _ d
  exact ⟨fun x y => h.sym _ _,fun x => h.ir _,fun x y z => h.tri _ _ _,
    fun x => (d x).trans_lt (h.cap _),by rw [mass]; exact h.edges⟩

theorem covers (h : Input H a) : ∃ p, Domain (act H p) a := by
  obtain ⟨p,_,best⟩ := exists_max_image univ (fun p => key (act H p)) univ_nonempty
  exact ⟨p,relabel H h p,fun q => best (q.trans p) (mem_univ _)⟩

lemma faithful {K : Matrix n} (h : Input H a) (g : Input K a)
    (same : key H = key K) : H = K := by
  have r := List.ofFn_inj.mp same
  have lower (x y : Fin n) (lt : y < x) : H x y ↔ K x y := by
    have eq := congrFun (List.ofFn_inj.mp (congrFun r x)) y
    by_cases u : H x y <;> by_cases v : K x y <;> simp [lt,u,v] at eq ⊢
  funext x y
  apply propext
  rcases lt_trichotomy y x with l|e|l
  · exact lower x y l
  · subst y
    simp [h.ir,g.ir]
  · exact ⟨fun t => g.sym _ _ ((lower y x l).mp (h.sym _ _ t)),
      fun t => h.sym _ _ ((lower y x l).mpr (g.sym _ _ t))⟩

theorem unique (h : Domain H a) (p : Equiv.Perm (Fin n)) (t : Top (act H p)) :
    act H p = H := by
  apply faithful _ (relabel H h.1 p) h.1
  have b := t p.symm
  have e : act (act H p) p.symm = H := by funext x y; simp [act]
  rw [e] at b
  exact le_antisymm (h.2 p) b

lemma take_le {α : Type} [LinearOrder α] {x y : List α} (h : x ≤ y) (k : ℕ) :
    x.take k ≤ y.take k := by
  rcases h with h|h
  · exact le_of_eq (congrArg (List.take k) h)
  · induction h generalizing k with
    | nil => cases k <;> first | exact le_rfl | exact le_of_lt List.Lex.nil
    | rel h => cases k <;> first | exact le_rfl | exact le_of_lt (List.Lex.rel h)
    | cons h ih =>
      cases k with
      | zero => exact le_rfl
      | succ k =>
        rw [List.take_succ_cons,List.take_succ_cons]
        rcases ih k with eq|lt
        · rw [eq]
        · exact le_of_lt (List.Lex.cons lt)

theorem prefixBound (t : Top H) (p : Equiv.Perm (Fin n)) (k : ℕ) :
    (key (act H p)).take k ≤ (key H).take k := take_le (t p) k
end Orderly
