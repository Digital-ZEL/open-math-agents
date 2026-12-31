namespace CutPorts

-- x,y are two-link and four-link hub cycles, z a four-link rectangle.
def good (p x y z d : Nat) : Prop :=
    (d=2 ∨ d=4) → p%2=0 → x%2=0 → y%2=0 → (z+2*x)%6=(2*y)%6 →
    x%6=p%6 ∨ (x+d)%6=p%6 ∨ y%6=(2*p)%6 ∨
    (y+d)%6=(2*p)%6 ∨ z%6=(2*p)%6

instance (p x y z d : Nat) : Decidable (good p x y z d) := by unfold good; infer_instance

theorem alternatives : ∀ p x y z : Fin 6, good p.val x.val y.val z.val 2 ∧ good p.val x.val y.val z.val 4 := by
  decide +kernel

theorem certificate :
    (∀ p x y z : Fin 6, good p.val x.val y.val z.val 2 ∧ good p.val x.val y.val z.val 4) ∧
    (∀ e a b h : Nat, a%2=0 → b%2=0 →
     (4*e+2*a+2*b)%4=0 ∧ (2*h+2*e+b)%2=0 ∧
     (2*h+4*e+2*b+a)%2=0 ∧
     (4*e+2*a+2*b)+2*(2*h+2*e+b)=2*(2*h+4*e+2*b+a)) ∧
    (∀ e a b : Nat, a%2=0 → b%2=0 → (8*e+4*a+4*b)%8=0) ∧
    (∀ b u f s : Nat, 100*f ≤ b → 2*u ≤ 3*(s+2*f) →
      3*(b-u-f) ≤ s → u+f ≤ b → 10*(s+2*u+2*f) ≥ 21*b) ∧
    (∀ p x q : Nat, x ≤ p → p ≤ x+q → x%8=p%8 →
      ∃ i : Nat, i ≤ q ∧ x+8*i=p) ∧
    (∀ p x q : Nat, x ≤ p → p ≤ x+q → x%6=p%6 →
      ∃ i : Nat, i ≤ q ∧ x+6*i=p) ∧
    (∀ p x q : Nat, x ≤ p → p ≤ x+q → x%4=p%4 →
      ∃ i : Nat, i ≤ q ∧ x+4*i=p) ∧
    (∀ p x q : Nat, x ≤ p → p ≤ x+q → x%2=p%2 →
      ∃ i : Nat, i ≤ q ∧ x+2*i=p) := by
  refine ⟨alternatives, by intros; omega, by intros; omega, by intros; omega, ?_, ?_, ?_, ?_⟩
  · intro p x q l u r; exact ⟨(p-x)/8, by omega⟩
  · intro p x q l u r; exact ⟨(p-x)/6, by omega⟩
  · intro p x q l u r; exact ⟨(p-x)/4, by omega⟩
  · intro p x q l u r; exact ⟨(p-x)/2, by omega⟩
end CutPorts
#print axioms CutPorts.certificate
