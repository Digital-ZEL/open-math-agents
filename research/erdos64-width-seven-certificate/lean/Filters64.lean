import Hit64
namespace Filters64
open Hit64 Trace64 Targets
variable {V : Type} (E : V → V → Prop)

-- A set bit in shortReach. Ignore restrictions that only suppress hits.
inductive Short : (V → Prop) → V → V → Nat → Prop
| direct {A a b d} : (d = 1 ∨ d = 9 ∨ d = 13) → E a b → A b → Short A a b d
| step {A a b x d} : E a x → A x →
    Short (fun z => A z ∧ z ≠ x) x b d → Short A a b (d+1)

theorem shortHit {A : V → Prop} {a b : V} {d : Nat} (h : Short E A a b d) :
    A b ∧ ∃ k, Hit E (fun z => A z ∧ z ≠ b) a b k ∧
      (k = d ∨ k+8 = d ∨ k+12 = d) := by
  induction h with
  | direct r e hb => exact ⟨hb,1,.one e,by omega⟩
  | @step A a b x d e hx _ ih =>
    obtain ⟨⟨hb,ne⟩,k,t,r⟩ := ih
    exact ⟨hb,k+1,.left e ⟨hx,Ne.symm ne⟩
      (fun _ h => ⟨⟨h.1.1,h.2⟩,h.1.2⟩) t,by omega⟩

variable (sym : ∀ {x y}, E x y → E y x)
include sym
theorem flip {A : V → Prop} {a b : V} {k : Nat} (h : Hit E A a b k) :
    Hit E A b a k := by
  induction h with
  | one e => exact .one (sym e)
  | left e p sub _ ih => exact .right e p sub ih
  | right e p sub _ ih => exact .left e p sub ih

-- The swapped branch of exact recurses from x toward the original a.
inductive Exact : (V → Prop) → V → V → Nat → Prop
| one {A a b} : E a b → Exact A a b 1
| two {A a b x} : E a x → E b x → A x → Exact A a b 2
| peel {A B a b x k} : E a x → A x → (∀ z, B z → A z ∧ z ≠ x) →
    Exact B x b k → Exact A a b (k+1)
| swap {A B a b x k} : E b x → A x → (∀ z, B z → A z ∧ z ≠ x) →
    Exact B x a k → Exact A a b (k+1)

theorem exactHit {A : V → Prop} {a b : V} {k : Nat} (h : Exact E A a b k) :
    Hit E A a b k := by
  induction h with
  | one e => exact .one e
  | two e f p => exact .left (Q := fun _ => False) e p (fun _ h => h.elim) (.one (sym f))
  | peel e p sub _ ih => exact .left e p sub ih
  | swap e p sub _ ih => exact .right e p sub (flip E sym ih)

omit sym in
def Reject (a b : V) (off : Nat) (avoid : V → Prop) :=
  (∃ A, ¬ A a ∧ (∀ z, avoid z → ¬ A z) ∧ Short E A a b (16-off)) ∨
  (∃ A, ¬ A a ∧ ¬ A b ∧ (∀ z, avoid z → ¬ A z) ∧
    (Exact E A a b (32-off) ∨ Exact E A b a (32-off)))

theorem witness {a b : V} {off : Nat} {avoid : V → Prop} (ab : a ≠ b)
    (small : off = 1 ∨ off = 2) (h : Reject E a b off avoid) :
    ∃ L, (∀ z ∈ L, ¬ avoid z) ∧ (a :: L ++ [b]).Nodup ∧
      path E (a :: L ++ [b]) b ∧ forbidden ((L ++ [b]).length + off) := by
  have hit : ∃ A k, ¬ A a ∧ ¬ A b ∧ (∀ z, avoid z → ¬ A z) ∧
      Hit E A a b k ∧ forbidden (k+off) := by
    rcases h with ⟨A,ha,no,t⟩|⟨A,ha,hb,no,t⟩
    · obtain ⟨_,k,r,len⟩ := shortHit E t
      exact ⟨_,k,fun h => ha h.1,fun h => h.2 rfl,fun z hz e => no z hz e.1,r,
        by unfold forbidden; omega⟩
    · refine ⟨A,32-off,ha,hb,no,?_,by unfold forbidden; omega⟩
      exact t.elim (exactHit E sym) (fun r => flip E sym (exactHit E sym r))
  obtain ⟨A,k,ha,hb,no,t,len⟩ := hit
  obtain ⟨L,l,p,nd,r⟩ := Hit64.verified E sym t ha hb ab
  exact ⟨L,fun z hz v => no z v (p z hz),nd,r,by simpa [l] using len⟩

omit sym in
theorem verified (G : Policy.Graph E) (P : V → Prop) (v : V) (ok : tests E P v) :
    (∀ u, target E P v u → ¬ Reject (old E P) v u 1 (fun _ => False)) ∧
    (∀ u t, target E P v u → target E P v t → u ≠ t →
      ¬ Reject (old E P) u t 2 (fun z => z = v)) := by
  have s : ∀ {x y}, old E P x y → old E P y x :=
    fun h => ⟨G.sym h.1,h.2.symm⟩
  have ne : ∀ u, target E P v u → v ≠ u :=
    fun u h e => G.ir v (e.symm ▸ h.1)
  constructor
  · intro u hu r
    obtain ⟨L,_,nd,p,k⟩ := witness _ s (ne u hu) (.inl rfl) r
    exact ok.2.1 u _ hu nd p k
  · intro u t hu ht ut r
    obtain ⟨L,no,nd,p,k⟩ := witness _ s ut (.inr rfl) r
    have miss : v ∉ L := fun h => no v h rfl
    exact ok.2.2 u t _ hu ht (by simp [miss,ne u hu,ne t ht]) nd p k
end Filters64
