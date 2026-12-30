namespace Collective
-- k blocks of grouped ports, r ungrouped ports, t singleton leads.
theorem localCount (n u x p s q k r t e lost mass : Nat)
    (vertices : u+x+2*p+3*s+q ≤ n)
    (charge : k+(2*r-t)+t ≤ q+e)
    (groups : p ≤ k+r+9*e)
    (marks : mass ≤ p+s+lost) :
    u+x+3*mass+r ≤ n+10*e+3*lost := by omega

theorem aggregate (n u x mass r e lost v : Nat)
    (localBound : u+x+3*mass+r ≤ n+10*e+3*lost)
    (exception : e ≤ 5*v)
    (discard : lost ≤ 2*(u+x)+2*v)
    (_small : x ≤ 22*u)
    (degree : 4*x ≤ v)
    (scale : 4*u ≤ v) :
    3*mass+r ≤ n+60*v := by omega

theorem certificate :
    (∀ n u x p s q k r t e lost mass : Nat,
       u+x+2*p+3*s+q ≤ n → k+(2*r-t)+t ≤ q+e → p ≤ k+r+9*e →
       mass ≤ p+s+lost → u+x+3*mass+r ≤ n+10*e+3*lost) ∧
    (∀ n u x mass r e lost v : Nat, u+x+3*mass+r ≤ n+10*e+3*lost →
       e ≤ 5*v → lost ≤ 2*(u+x)+2*v → x ≤ 22*u → 4*x ≤ v →
       4*u ≤ v → 3*mass+r ≤ n+60*v) :=
  ⟨localCount,aggregate⟩
end Collective
#print axioms Collective.certificate
