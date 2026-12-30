namespace Capacity

theorem count (p s q e r k z b c : Nat)
    (groups : p ≤ k+r+9*e)
    (slots : 4*k+6*r ≤ 3*(b+z))
    (base : k ≤ b)
    (privateSlots : z ≤ c+e)
    (capacity : s ≤ 2*c+e)
    (disjoint : b+c ≤ q) :
    6*p+s ≤ 5*q+58*e := by omega

theorem transfer (p s q e n u x mass lost : Nat)
    (ports : 6*p+s ≤ 5*q+58*e)
    (order : u+x+2*p+3*s+q ≤ n)
    (degree : mass ≤ p+s+lost) :
    5*(u+x)+16*mass ≤ 5*n+58*e+16*lost := by omega

theorem scale (mass n u x e lost v : Nat)
    (bound : 5*(u+x)+16*mass ≤ 5*n+58*e+16*lost)
    (bad : e ≤ 5*v) (discard : lost ≤ 2*(u+x)+2*v)
    (small : 4*u ≤ v) (smallX : 4*x ≤ v) :
    16*mass ≤ 5*n+352*v := by omega

theorem certificate :
  (∀ p s q e r k z b c : Nat, p ≤ k+r+9*e → 4*k+6*r ≤ 3*(b+z) →
    k ≤ b → z ≤ c+e → s ≤ 2*c+e → b+c ≤ q → 6*p+s ≤ 5*q+58*e) ∧
  (∀ p s q e n u x mass lost : Nat, 6*p+s ≤ 5*q+58*e →
    u+x+2*p+3*s+q ≤ n → mass ≤ p+s+lost →
    5*(u+x)+16*mass ≤ 5*n+58*e+16*lost) ∧
  (∀ mass n u x e lost v : Nat, 5*(u+x)+16*mass ≤ 5*n+58*e+16*lost →
    e ≤ 5*v → lost ≤ 2*(u+x)+2*v → 4*u ≤ v → 4*x ≤ v → 16*mass ≤ 5*n+352*v) :=
  ⟨count,transfer,scale⟩
end Capacity
#print axioms Capacity.certificate
