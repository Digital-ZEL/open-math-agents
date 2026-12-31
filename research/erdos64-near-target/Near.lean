namespace Near

-- The three pair cycles use each path twice, and each tree edge
-- either twice or zero times. Test parity after adding tree lengths.
theorem parity (x y z : Nat) (total : (x+y+z)%2=0) :
    x%2=0 ∨ y%2=0 ∨ z%2=0 := by omega

theorem interval (p d l x y w : Nat)
    (target : 2*l+20*d=p)
    (a : l ≤ x) (b : x ≤ l+7*d)
    (c : l ≤ y) (e : y ≤ l+7*d)
    (trees : w ≤ 4*d) :
    p ≤ x+y+w+20*d ∧ x+y+w+2*d ≤ p := by omega

-- Removing a vertices, adding u to the pruning set. All inequalities
-- are scaled by k, so A = k*a and Z = k times external boundary.
theorem prune (A u Z n : Nat) (small : 100*A ≤ n)
    (external : u ≤ Z) (lost : 4*Z ≤ 4*A+u) :
    u ≤ 2*A ∧ 8*u ≤ n := by omega

theorem certificate :
  (∀ x y z : Nat, (x+y+z)%2=0 → x%2=0 ∨ y%2=0 ∨ z%2=0) ∧
  (∀ p d l x y w : Nat, 2*l+20*d=p → l ≤ x → x ≤ l+7*d →
    l ≤ y → y ≤ l+7*d → w ≤ 4*d →
    p ≤ x+y+w+20*d ∧ x+y+w+2*d ≤ p) ∧
  (∀ A u Z n : Nat, 100*A ≤ n → u ≤ Z → 4*Z ≤ 4*A+u →
    u ≤ 2*A ∧ 8*u ≤ n) :=
  ⟨parity,interval,prune⟩
end Near
#print axioms Near.certificate
