namespace HubRoutes

-- x,y are two-link and four-link hub cycles, z a four-link rectangle.
def good (p x y z : Nat) : Prop :=
    p%2=0 → x%2=0 → y%2=0 → (z+2*x)%6=(2*y)%6 →
    x%6=p%6 ∨ (x+2)%6=p%6 ∨ y%6=(2*p)%6 ∨
    (y+2)%6=(2*p)%6 ∨ z%6=(2*p)%6

instance (p x y z : Nat) : Decidable (good p x y z) := by unfold good; infer_instance

theorem alternatives : ∀ p x y z : Fin 6, good p.val x.val y.val z.val := by
  decide +kernel

theorem certificate :
    (∀ p x y z : Fin 6, good p.val x.val y.val z.val) ∧
    (∀ e a b h : Nat, a%2=0 → b%2=0 →
     (4*e+2*a+2*b)%4=0 ∧ (2*h+2*e+b)%2=0 ∧
     (2*h+4*e+2*b+a)%2=0 ∧
     (4*e+2*a+2*b)+2*(2*h+2*e+b)=2*(2*h+4*e+2*b+a)) ∧
    (∀ p x q : Nat, x ≤ p → p ≤ x+q → x%6=p%6 →
      ∃ i : Nat, i ≤ q ∧ x+6*i=p) ∧
    (∀ p x q : Nat, x ≤ p → p ≤ x+q → x%4=p%4 →
      ∃ i : Nat, i ≤ q ∧ x+4*i=p) ∧
    (∀ p x q : Nat, x ≤ p → p ≤ x+q → x%2=p%2 →
      ∃ i : Nat, i ≤ q ∧ x+2*i=p) := by
  refine ⟨alternatives, by intros; omega, ?_, ?_, ?_⟩
  · intro p x q l u r; exact ⟨(p-x)/6, by omega⟩
  · intro p x q l u r; exact ⟨(p-x)/4, by omega⟩
  · intro p x q l u r; exact ⟨(p-x)/2, by omega⟩
end HubRoutes
#print axioms HubRoutes.certificate
