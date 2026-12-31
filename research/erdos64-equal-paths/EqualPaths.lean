namespace EqualPaths

-- m links in pairs, m=1,2,4,8. Use residue of P minus link-pair cost.
def hit (u c : Nat) : Prop :=
  u%5=c%5 ∨ (2*u)%5=c%5 ∨ (4*u)%5=c%5 ∨ (8*u)%5=c%5

instance (u c : Nat) : Decidable (hit u c) := by unfold hit; infer_instance

def choice : Prop := ∀ u c d : Fin 5, d.val ≠ 0 →
    u.val=0 ∨ hit u.val c.val ∨ hit u.val (c.val+d.val)

theorem residues : choice := by unfold choice; decide +kernel

theorem certificate : choice ∧
    (∀ b u f s : Nat, 100*f ≤ b → 2*u ≤ 4*(s+2*f) →
      3*(b-u-f) ≤ s → u+f ≤ b → 10*(s+2*u+2*f) ≥ 21*b) ∧
    (∀ x z w kw kz : Nat, w ≤ 9*z → x ≤ w+kw → kw ≤ 36*kz → z ≤ kz →
      x ≤ 45*kz) ∧
    (∀ p x q : Nat, p%2=0 → x%2=0 → p%5=x%5 →
      x ≤ p → p ≤ x+q → ∃ i : Nat, i ≤ q ∧ x+10*i=p) := by
  refine ⟨residues, by intros; omega, by intros; omega, ?_⟩
  intro p x q a b c l r
  exact ⟨(p-x)/10, by omega⟩
end EqualPaths
#print axioms EqualPaths.certificate
