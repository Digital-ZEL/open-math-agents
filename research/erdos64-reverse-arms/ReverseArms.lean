namespace ReverseArms

-- Each exposure is scaled by a common denominator.
theorem cheap (cost : List Nat) (d scale : Nat)
    (count : cost.length = 100*d) (pos : 0 < d)
    (budget : cost.sum ≤ 3*d*scale) :
    ∃ x ∈ cost, 20*x ≤ scale := by
  apply Classical.byContradiction
  intro h
  have small : ∀ x ∈ cost, scale < 20*x := by
    intro x hx
    apply Classical.byContradiction
    intro hn
    exact h ⟨x, hx, by omega⟩
  have bound : ∀ l : List Nat, (∀ x ∈ l, scale < 20*x) →
      l.length*(scale+1) ≤ 20*l.sum := by
    intro l
    induction l with
    | nil => simp
    | cons x xs ih =>
      intro all
      have a := all x (by simp)
      have b := ih (fun y hy => all y (by simp [hy]))
      simp only [List.length_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
      omega
  have b := bound cost small
  rw [count, Nat.mul_add, Nat.mul_one, Nat.mul_assoc 100 d scale] at b
  rw [Nat.mul_assoc 3 d scale] at budget
  omega

theorem certificate :
    (∀ cost : List Nat, ∀ d scale : Nat, cost.length = 100*d → 0 < d →
      cost.sum ≤ 3*d*scale → ∃ x ∈ cost, 20*x ≤ scale) ∧
    (∀ mass loss kept n : Nat, n ≤ 8*mass → 20*loss ≤ 5*mass →
      mass ≤ kept+loss → n ≤ 16*kept) ∧
    (∀ p d l x y w : Nat, 2*l+20*d=p → p%2=0 → l ≤ x → x ≤ l+7*d →
      l ≤ y → y ≤ l+7*d → w ≤ 4*d → (x+y+w)%2=0 →
      ∃ i : Nat, i ≤ 10*d ∧ x+y+w+2*i=p) := by
  refine ⟨cheap, by intros; omega, ?_⟩
  intro p d l x y w target even a b c e trees ok
  refine ⟨(p-(x+y+w))/2, ?_⟩
  omega
end ReverseArms
#print axioms ReverseArms.certificate
