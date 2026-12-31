namespace DyadicLinks

-- If a set modulo m omits a residue, translation by a generator
-- gives a new residue. The orbit argument is expressed on integers.
theorem escape (A : Int → Prop) (u : Int)
    (zero : A 0) (gap : ∃ j : Nat, ¬ A (j*u)) :
    ∃ x : Int, A x ∧ ¬ A (x+u) := by
  apply Classical.byContradiction
  intro h
  obtain ⟨j, hj⟩ := gap
  apply hj
  clear hj
  induction j with
  | zero => simpa using zero
  | succ j ih =>
    rw [Int.natCast_succ, Int.add_mul, Int.one_mul]
    exact Classical.byContradiction (fun hn => h ⟨_, ih, hn⟩)

theorem fill (target base d r low high : Nat) (hd : 0 < d)
    (h : base+2*d*r=target) (lo : 2*d*low ≤ target-base)
    (hi : target-base ≤ 2*d*high) : low ≤ r ∧ r ≤ high := by
  have e : target-base = 2*d*r := by omega
  rw [e] at lo hi
  exact ⟨Nat.le_of_mul_le_mul_left lo (by omega), Nat.le_of_mul_le_mul_left hi (by omega)⟩

theorem certificate :
    (∀ (A : Int → Prop) (u : Int), A 0 → (∃ j : Nat, ¬ A (j*u)) →
      ∃ x : Int, A x ∧ ¬ A (x+u)) ∧
    (∀ target base d r low high : Nat, 0 < d → base+2*d*r=target →
      2*d*low ≤ target-base → target-base ≤ 2*d*high →
      low ≤ r ∧ r ≤ high) := ⟨escape,fill⟩
end DyadicLinks
#print axioms DyadicLinks.certificate
