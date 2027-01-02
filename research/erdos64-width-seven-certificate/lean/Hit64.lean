import Trace64
namespace Hit64
open Trace64
variable {V : Type} (E : V → V → Prop)

/-- Relax the branching heuristic. A successful recursion may peel either end
and delete arbitrary extra pool vertices before the recursive call. -/
inductive Hit : (V → Prop) → V → V → Nat → Prop
| one {P a b} : E a b → Hit P a b 1
| left {P Q a b x k} : E a x → P x → (∀ z, Q z → P z ∧ z ≠ x) →
    Hit Q x b k → Hit P a b (k+1)
| right {P Q a b x k} : E b x → P x → (∀ z, Q z → P z ∧ z ≠ x) →
    Hit Q a x k → Hit P a b (k+1)

theorem extend {a b : V} (L : List V) (h : path E L a) (e : E a b) :
    path E (L ++ [b]) b := by
  induction L with
  | nil => exact False.elim h
  | cons v vs ih =>
    cases vs with
    | nil =>
      have va : v = a := h
      exact ⟨va.symm ▸ e,rfl⟩
    | cons w ws => exact ⟨h.1,ih h.2⟩

theorem verified (sym : ∀ {x y}, E x y → E y x)
    {P : V → Prop} {a b : V} {k : Nat} (hit : Hit E P a b k)
    (ha : ¬ P a) (hb : ¬ P b) (ab : a ≠ b) :
    ∃ L, L.length + 1 = k ∧ (∀ z ∈ L, P z) ∧
      (a :: L ++ [b]).Nodup ∧ path E (a :: L ++ [b]) b := by
  induction hit with
  | @one P a b e =>
    exact ⟨[],rfl,by simp,by simp [ab],e,rfl⟩
  | @left P Q a b x k e hx sub _ ih =>
    obtain ⟨L,len,inside,nd,p⟩ := ih (fun h => (sub _ h).2 rfl)
      (fun h => hb (sub _ h).1) (fun h => hb (h ▸ hx))
    refine ⟨x::L,by simp [len],?_,?_,?_⟩
    · intro z hz
      rcases List.mem_cons.mp hz with rfl|h
      · exact hx
      · exact (sub _ (inside _ h)).1
    · apply List.nodup_cons.mpr
      refine ⟨?_,nd⟩
      have ax : a ≠ x := fun h => ha (h.symm ▸ hx)
      have miss : a ∉ L := fun h => ha (sub _ (inside _ h)).1
      simp [ax,miss,ab]
    · exact ⟨e,p⟩
  | @right P Q a b x k e hx sub _ ih =>
    obtain ⟨L,len,inside,nd,p⟩ := ih (fun h => ha (sub _ h).1)
      (fun h => (sub _ h).2 rfl) (fun h => ha (h.symm ▸ hx))
    refine ⟨L ++ [x],by simp [len],?_,?_,?_⟩
    · intro z hz
      rcases List.mem_append.mp hz with h|h
      · exact (sub _ (inside _ h)).1
      · simpa [List.mem_singleton.mp h] using hx
    · have bx : b ≠ x := fun h => hb (h.symm ▸ hx)
      have miss : b ∉ L := fun h => hb (sub _ (inside _ h)).1
      have fresh : b ∉ (a :: L ++ [x]) := by simp [ab.symm,miss,bx]
      simpa [List.append_assoc] using (List.nodup_append_comm.mpr (List.nodup_cons.mpr ⟨fresh,nd⟩) :
        ((a :: L ++ [x]) ++ [b]).Nodup)
    · simpa [List.append_assoc] using extend E _ p (sym e)
end Hit64
