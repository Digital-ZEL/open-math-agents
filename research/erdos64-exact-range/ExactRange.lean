namespace ExactRange

theorem fill (p d l x y w : Nat)
    (target : 2*l+20*d=p) (even : p%2=0)
    (a : l ≤ x) (b : x ≤ l+7*d)
    (c : l ≤ y) (e : y ≤ l+7*d)
    (trees : w ≤ 4*d) (ok : (x+y+w)%2=0) :
    ∃ i : Nat, i ≤ 10*d ∧ x+y+w+2*i=p := by
  refine ⟨(p-(x+y+w))/2, ?_⟩
  omega

theorem certificate :
  (∀ x y z : Nat, (x+y+z)%2=0 → x%2=0 ∨ y%2=0 ∨ z%2=0) ∧
  (∀ p d l x y w : Nat, 2*l+20*d=p → p%2=0 → l ≤ x → x ≤ l+7*d →
    l ≤ y → y ≤ l+7*d → w ≤ 4*d → (x+y+w)%2=0 →
    ∃ i : Nat, i ≤ 10*d ∧ x+y+w+2*i=p) ∧
  (∀ m d : Nat, 1 < d → d < m →
    d+(m-d+1) = (m-d)+(d-1)+2) ∧
  (∀ p q r s : Nat, (p+1+s)+(q+1+r)=(p+r)+(q+s)+2) :=
  ⟨by intros; omega, fill, by intros; omega, by intros; omega⟩
end ExactRange
#print axioms ExactRange.certificate
