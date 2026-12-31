namespace ThreadGains

theorem pair (l j w : Nat) (a : w < j) (_b : j < l) :
    j+(l-j+w) = (l-j)+(j-w)+2*w := by omega

theorem deficit (p h l x y t : Nat) (target : 2*l+20*h=p)
    (even : p%2=0) (a : l ≤ x) (b : x ≤ l+7*h)
    (c : l ≤ y) (d : y ≤ l+7*h) (trees : t ≤ 4*h)
    (ok : (x+y+t)%2=0) :
    ∃ i : Nat, h ≤ i ∧ i ≤ 10*h ∧ x+y+t+2*i=p := by
  exact ⟨(p-(x+y+t))/2, by omega⟩

-- The first pair of long weights beyond the previous cutoff.
theorem mix (i : Nat) (lo : 576 ≤ i) :
    ∃ x y : Nat, x ≤ i ∧ y ≤ i ∧ 48*x + 50*y = 2*i := by
  exact ⟨i/24-i%24, i%24, by omega⟩

theorem certificate :
    (∀ l j w : Nat, w < j → j < l → j+(l-j+w) = (l-j)+(j-w)+2*w) ∧
    (∀ p h l x y t : Nat, 2*l+20*h=p → p%2=0 →
      l ≤ x → x ≤ l+7*h → l ≤ y → y ≤ l+7*h → t ≤ 4*h →
      (x+y+t)%2=0 → ∃ i : Nat, h ≤ i ∧ i ≤ 10*h ∧ x+y+t+2*i=p) ∧
    (∀ i : Nat, 576 ≤ i → ∃ x y : Nat, x ≤ i ∧ y ≤ i ∧ 48*x + 50*y = 2*i) :=
  ⟨pair,deficit,mix⟩
end ThreadGains
#print axioms ThreadGains.certificate
