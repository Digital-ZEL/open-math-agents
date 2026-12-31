namespace ChainSpectrum

-- At most thirteen consecutive ordinary degree-two vertices between breaks.
theorem density (b u f s : Nat) (a : 100*f ≤ b)
    (c : 2*u ≤ 13*(s+2*f)) (d : 3*(b-u-f) ≤ s) (e : u+f ≤ b) :
    100*(s+2*u+2*f) ≥ 203*b := by omega

-- Four terminal lengths: prefixes p,q, suffixes r,z and connecting edge w.
-- The first change also equals the discrepancy of the two access origins.
theorem localPaths (p q r z w : Int) :
    (p+w+z)+(q+w+r)=(p+r)+(q+z)+2*w ∧
    (q+w+r)-(p+r)=q+w-p := by omega

-- Normalizing two access constants by half a tree distance.
theorem closure (m e a b x y : Int) :
    x+y+m*(2*e)+m*b+(m-1)*(2*a) =
      m*(2*e+2*a+b)+(x-a)+(y-a) := by
  simp only [Int.mul_add, Int.sub_mul, Int.one_mul]
  omega

theorem certificate :
    (∀ b u f s : Nat, 100*f ≤ b → 2*u ≤ 13*(s+2*f) →
      3*(b-u-f) ≤ s → u+f ≤ b → 100*(s+2*u+2*f) ≥ 203*b) ∧
    (∀ p q r z w : Int, (p+w+z)+(q+w+r)=(p+r)+(q+z)+2*w ∧
      (q+w+r)-(p+r)=q+w-p) ∧
    (∀ m e a b x y : Int, x+y+m*(2*e)+m*b+(m-1)*(2*a) =
      m*(2*e+2*a+b)+(x-a)+(y-a)) ∧
    (∀ n x z : Nat, x ≤ z+108*n → z ≤ 27*n → x ≤ 135*n) :=
  ⟨density,localPaths,closure,by intros; omega⟩
end ChainSpectrum
#print axioms ChainSpectrum.certificate
