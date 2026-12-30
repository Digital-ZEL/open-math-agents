namespace Gap

-- Adjacent cycle lengths, measured at the lower and upper lift limits.
theorem change (m p l u l' : Nat) (large : 96*m < p)
    (ratio : 4*l ≤ 3*u) (prior : u < p) (flip : l' ≤ l+24*m) : l' ≤ p := by
  omega

theorem length (m u p r : Nat) (cap : p ≤ 96*m)
    (next : u < 2*p) (lift : 2*r ≤ u) : r ≤ 96*m := by omega

theorem potential (m h v joints a b c d : Nat)
    (s1 : a ≤ 96*m) (s2 : b ≤ 96*m) (s3 : c ≤ 96*m) (s4 : d ≤ 96*m)
    (cover : h+v+joints ≤ a+b+c+d+4*m) :
    h+v+2*joints ≤ 776*m := by omega

theorem decay (m old new : Nat) (drop : new+m ≤ old) (upper : old ≤ 776*m) :
    776*new ≤ 775*old := by omega

-- Integral version of the separator induction. Slack is floor of a root.
theorem combine (n x y dx dy d B s t u cut : Nat)
    (split : x+y=n) (deficit : dx+dy=d+cut)
    (left : x+4*t*B ≤ dx*B) (right : y+4*u*B ≤ dy*B)
    (slack : 4*s+cut ≤ 4*t+4*u) : n+4*s*B ≤ d*B := by
  have h := Nat.mul_le_mul_right B slack
  rw [Nat.add_mul,Nat.add_mul] at h
  have e := congrArg (fun a => a * B) deficit
  simp only [Nat.add_mul] at e
  omega

theorem fraction (B p h d n delta : Nat)
    (order : n = 3*h+d) (count : 2*h ≤ 2*p+5*d)
    (gap : p ≤ B*delta) (bound : delta ≤ 10*d) :
    (3*(20*B+5)+2)*h ≤ (20*B+5)*n := by
  have b := Nat.mul_le_mul_left B bound
  rw [order, Nat.add_mul _ 2 h, Nat.mul_add (20*B+5) (3*h) d,
      Nat.mul_assoc 3 (20*B+5) h, Nat.mul_left_comm (20*B+5) 3 h,
      Nat.add_mul (20*B) 5 d, Nat.mul_assoc 20 B d]
  rw [Nat.mul_left_comm B 10] at b
  omega

theorem certificate :
    (∀ m p l u l' : Nat, 96*m < p → 4*l ≤ 3*u → u < p → l' ≤ l+24*m → l' ≤ p) ∧
    (∀ m u p r : Nat, p ≤ 96*m → u < 2*p → 2*r ≤ u → r ≤ 96*m) ∧
    (∀ m h v z a b c d : Nat, a ≤ 96*m → b ≤ 96*m → c ≤ 96*m → d ≤ 96*m →
      h+v+z ≤ a+b+c+d+4*m → h+v+2*z ≤ 776*m) ∧
    (∀ m x y : Nat, y+m ≤ x → x ≤ 776*m → 776*y ≤ 775*x) ∧
    (∀ n x y dx dy d B s t u cut : Nat, x+y=n → dx+dy=d+cut →
      x+4*t*B ≤ dx*B → y+4*u*B ≤ dy*B → 4*s+cut ≤ 4*t+4*u → n+4*s*B ≤ d*B) ∧
    (∀ B p h d n a : Nat, n=3*h+d → 2*h ≤ 2*p+5*d → p ≤ B*a → a ≤ 10*d →
      (3*(20*B+5)+2)*h ≤ (20*B+5)*n) :=
  ⟨change, length, potential, decay, combine, fraction⟩
end Gap
#print axioms Gap.certificate
