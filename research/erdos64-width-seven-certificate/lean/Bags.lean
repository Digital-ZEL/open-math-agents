import Exchange7
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.EquivFin
namespace Bags
open Exchange7
variable {V : Type} [Fintype V] {E : V → V → Prop} {w : Nat}

theorem fit (S : Finset V) (A : V → Prop)
    (h : ∀ x, A x → x ∈ S) (bound : S.card ≤ w) : slots A w := by
  classical
  have le : Fintype.card ↥S ≤ w := by simpa using bound
  let e := Fintype.equivFin ↥S
  let f := fun x => if hx : x ∈ S then some (Fin.castLE le (e ⟨x,hx⟩)) else none
  refine ⟨f, ?_, ?_⟩
  · intro x hx
    simp [f, h x hx]
  · intro x y hx hy eq
    simp only [f, dif_pos (h x hx), dif_pos (h y hy), Option.some.injEq] at eq
    have a : e ⟨x,h x hx⟩ = e ⟨y,h y hy⟩ := Fin.ext (congrArg (fun z : Fin w => z.val) eq)
    exact congrArg Subtype.val (e.injective a)

structure Decomp (E : V → V → Prop) (w : Nat) (n : Nat) (B : Fin n → Finset V) : Prop where
  cover : ∀ x, ∃ i, x ∈ B i
  edge : ∀ x y, E x y → ∃ i, x ∈ B i ∧ y ∈ B i
  interval : ∀ x i j k, i ≤ j → j ≤ k → x ∈ B i → x ∈ B k → x ∈ B j
  width : ∀ i, (B i).card ≤ w + 1

theorem verified {n : Nat} (B : Fin n → Finset V) (d : Decomp E w n B) :
    ∃ L, route E w (fun _ => False) L := by
  classical
  have last : ∀ x, ∃ k, x ∈ B k ∧ ∀ i, x ∈ B i → i ≤ k := by
    intro x
    obtain ⟨i,hi⟩ := d.cover x
    let T := Finset.univ.filter (fun j => x ∈ B j)
    have hn : T.Nonempty := ⟨i,by simp [T,hi]⟩
    obtain ⟨k,hk,hmax⟩ := T.exists_max_image id hn
    exact ⟨k,(Finset.mem_filter.mp hk).2,fun j hj => hmax j (by simp [T,hj])⟩
  choose t ht endAt using last
  have aux (m : Nat) (R : Finset V) (P : V → Prop)
      (sz : R.card ≤ m) (rest : ∀ x, x ∈ R ↔ ¬ P x)
      (ord : ∀ x y, P x → y ∈ R → t x ≤ t y)
      (safe : slots (live E P) w) : ∃ L, route E w P L := by
    induction m generalizing R P with
    | zero =>
      refine ⟨[],safe,?_⟩
      intro x
      by_contra h
      have pos := Finset.card_pos.mpr (show R.Nonempty from ⟨x,(rest x).mpr h⟩)
      omega
    | succ m ih =>
      by_cases non : R.Nonempty
      · obtain ⟨v,hv,hmin⟩ := R.exists_min_image t non
        have hn := (rest v).mp hv
        have newOrd : ∀ x y, add P v x → y ∈ R.erase v → t x ≤ t y := by
          intro x y hx hy
          rcases hx with h | rfl
          · exact ord x y h (Finset.mem_erase.mp hy).2
          · exact hmin y (Finset.mem_erase.mp hy).2
        have rem (x : V) : x ∈ R.erase v ↔ ¬ add P v x := by
          simp only [Finset.mem_erase,rest,add,not_or]
          exact and_comm
        have next : slots (live E (add P v)) w := by
          apply fit ((B (t v)).erase v)
          · rintro y ⟨out,x,hx,he⟩
            obtain ⟨i,hi,hj⟩ := d.edge x y he
            have before : t x ≤ t v := by
              rcases hx with h | rfl
              · exact ord x v h hv
              · exact le_rfl
            have after := hmin y (Finset.mem_erase.mp ((rem y).mpr out)).2
            exact Finset.mem_erase.mpr ⟨fun h => out (.inr h),
              d.interval y i (t v) (t y) ((endAt x i hi).trans before) after hj (ht y)⟩
          · rw [Finset.card_erase_of_mem (ht v)]
            have := d.width (t v)
            omega
        have smaller : (R.erase v).card ≤ m := by
          rw [Finset.card_erase_of_mem hv]
          omega
        obtain ⟨L,hL⟩ := ih (R.erase v) (add P v) smaller rem newOrd next
        exact ⟨v::L,safe,hn,hL⟩
      · refine ⟨[],safe,?_⟩
        intro x
        by_contra h
        exact non ⟨x,(rest x).mpr h⟩
  apply aux (Fintype.card V) Finset.univ
  · simp
  · simp
  · simp
  · apply fit ∅
    · rintro x ⟨_,y,h,_⟩
      exact h.elim
    · simp
end Bags
