import Policy
import Mathlib.Data.Fintype.Option
namespace Targets
open Policy Exchange7
open scoped Classical
variable {V : Type} [Fintype V]

noncomputable def num (A : V → Prop) := (Finset.univ.filter A).card

theorem split (A C : V → Prop) :
    num (fun x => A x ∧ C x) + num (fun x => A x ∧ ¬ C x) = num A := by
  unfold num
  have hh :=
    (Finset.card_filter_add_card_filter_not (s := Finset.univ.filter A) C)
  rw [← hh]
  congr 2 <;> ext x <;> simp

theorem zero (A : V → Prop) (h : ∀ x, ¬ A x) : num A = 0 := by
  unfold num
  simp [h]
theorem one (A : V → Prop) (h : ∀ x y, A x → A y → x = y) : num A ≤ 1 :=
  Finset.card_le_one.mpr fun x hx y hy => h x y (Finset.mem_filter.mp hx).2 (Finset.mem_filter.mp hy).2
theorem pos (A : V → Prop) (x : V) (h : A x) : 0 < num A :=
  Finset.card_pos.mpr ⟨x,Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩⟩

theorem within {A : V → Prop} {w : Nat} (s : slots A w) : num A ≤ w := by
  obtain ⟨f,h,i⟩ := s
  let T := (Finset.univ : Finset (Option (Fin w))).erase none
  have bound : num A ≤ T.card := by
    apply Finset.card_le_card_of_injOn f
    · intro x hx
      exact Finset.mem_erase.mpr ⟨h x (Finset.mem_filter.mp hx).2, Finset.mem_univ _⟩
    · intro x hx y hy e
      exact i x y (Finset.mem_filter.mp hx).2 (Finset.mem_filter.mp hy).2 e
  simpa [T,Finset.card_erase_of_mem] using bound

variable (E : Rel V) (P : V → Prop) (v : V)
def seen (x : V) := E v x ∧ P x
def target (x : V) := E v x ∧ live E P x
def born (x : V) := E v x ∧ ¬ known E P x
def survivor (x : V) := live E P x ∧ x ≠ v

def counts (w : Nat) :=
  num (seen E P v) + num (target E P v) + num (born E P v) = 3 ∧
  num (survivor E P v) + num (born E P v) ≤ w ∧
  ((forced E P v ∧ 2 ≤ num (seen E P v) ∧ num (born E P v) ≤ 1) ∨
   (linked E P v ∧ num (seen E P v) = 1 ∧ num (born E P v) ≤ 1) ∨
   (live E P v ∧ num (seen E P v) = 1 ∧ num (target E P v) = 0 ∧ num (born E P v) = 2) ∨
   (¬ known E P v ∧ num (seen E P v) = 0 ∧ num (born E P v) ≤ 3))

theorem verified (G : Graph E) (degree : num (E v) = 3)
    {B : Rel V} {r : V → Nat} {skip : V → Prop} {w : Nat}
    (a : step E P B r v skip) (s : slots (live E (add P v)) w) : counts E P v w := by
  have eq1 := split (E v) P
  have eq2 := split (fun x => E v x ∧ ¬ P x) (live E P)
  have A : (fun x => (E v x ∧ ¬ P x) ∧ live E P x) = target E P v := by
    funext x
    exact propext ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,h.2.1⟩,h.2⟩⟩
  have C : (fun x => (E v x ∧ ¬ P x) ∧ ¬ live E P x) = born E P v := by
    funext x
    simp only [born,known,not_or,and_assoc]
  rw [A,C] at eq2
  have total : num (seen E P v) + num (target E P v) + num (born E P v) = 3 := by
    unfold seen
    rw [Nat.add_assoc,eq2,eq1,degree]
  have width := split (live E (add P v)) (live E P)
  have D : (fun x => live E (add P v) x ∧ live E P x) = survivor E P v := by
    funext x
    exact propext ⟨fun h => ⟨h.2,fun e => h.1.1 (.inr e)⟩,
      fun h => ⟨(a.2.2.2.2 x).mpr (.inl h),h.1⟩⟩
  have F : (fun x => live E (add P v) x ∧ ¬ live E P x) = born E P v := by
    funext x
    apply propext
    constructor
    · rintro ⟨hx,no⟩
      rcases (a.2.2.2.2 x).mp hx with t|t
      · exact (no t.1).elim
      · exact ⟨t.2,t.1⟩
    · exact fun h => ⟨(a.2.2.2.2 x).mpr (.inr ⟨h.2,h.1⟩),fun l => h.2 (.inr l)⟩
  rw [D,F] at width
  refine ⟨total,width.trans_le (within s),?_⟩
  have small (q : atMostOne E P v) : num (born E P v) ≤ 1 :=
    one _ fun x y hx hy => q x y hx.2 hy.2 hx.1 hy.1
  rcases a.2.1 with ⟨f,q,_⟩|⟨nf,k⟩
  · refine .inl ⟨f.1,?_,small q⟩
    obtain ⟨x,y,px,py,ne,ex,ey⟩ := f.1.2
    exact Finset.one_lt_card.mpr ⟨x,Finset.mem_filter.mpr ⟨Finset.mem_univ _,ex,px⟩,
      y,Finset.mem_filter.mpr ⟨Finset.mem_univ _,ey,py⟩,ne⟩
  right
  have unit (h : live E P v) : num (seen E P v) = 1 := by
    have atmost : num (seen E P v) ≤ 1 := by
      apply one
      intro x y hx hy
      by_contra ne
      exact nf ⟨v,h,x,y,hx.2,hy.2,ne,hx.1,hy.1⟩
    obtain ⟨x,px,ex⟩ := h.2
    exact Nat.le_antisymm atmost (pos _ x ⟨G.sym ex,px⟩)
  rcases k with ⟨f,q,_⟩|⟨nl,_⟩
  · exact .inl ⟨f.1,unit f.1.1,small q⟩
  right
  by_cases h : live E P v
  · have z := zero (target E P v) (fun y hy => nl ⟨v,h,y,hy.2,hy.1⟩)
    have u := unit h
    exact .inl ⟨h,u,z,by omega⟩
  · have z := zero (seen E P v) (fun y hy => h ⟨a.1,y,hy.2,G.sym hy.1⟩)
    exact .inr ⟨fun t => t.elim a.1 h,z,by omega⟩
end Targets
