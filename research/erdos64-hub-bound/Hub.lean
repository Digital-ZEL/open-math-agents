namespace Hub
theorem certificate (n p s q d : Nat)
    (marks : d=p+s) (count : 1+d+p+2*s+q ≤ n)
    (charge : 2*p ≤ 2*s+2*q) :
    5*d+2 ≤ 2*n ∧ 3*p+2*s+1 ≤ n := by omega
end Hub
#print axioms Hub.certificate
