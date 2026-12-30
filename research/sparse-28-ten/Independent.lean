import Std

/- Numeric and list arguments for the independent-set construction.
   A row stores (weight, deficit), a column stores (size, deficit sum).
   The hypotheses connect those lists to the external graph argument. -/
namespace Independent

def firstSum (xs : List (Nat × Nat)) := (xs.map Prod.fst).sum
def secondSum (xs : List (Nat × Nat)) := (xs.map Prod.snd).sum
def credit (xs : List (Nat × Nat)) := (xs.map (fun x => x.1 * x.2)).sum

theorem oneSide (p a x y : Nat) (h : x + y ≤ a) (upper : a ≤ 2*p+1) :
    x ≤ p ∨ y ≤ p := by omega

theorem paidRows (p r s w delta : Nat) (target : s ≤ r) (big : 2*r ≤ p+3)
    (weight : w+delta=p) (kept : delta+1 < r) : s-1 ≤ w := by omega

theorem slots (a p l s : Nat) (h : a ≤ 2*p+1) (low : 2*s+1 ≤ l)
    (large : s ≤ p) : a*s ≤ p*l := by
  calc
    a*s ≤ (2*p+1)*s := Nat.mul_le_mul_right s h
    _ = p*(2*s)+s := by rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm 2 p, Nat.mul_assoc]
    _ ≤ p*(2*s)+p := Nat.add_le_add_left large _
    _ = p*(2*s+1) := by rw [Nat.mul_add, Nat.mul_one]
    _ ≤ p*l := Nat.mul_le_mul_left p low

theorem weightCharge (xs : List (Nat × Nat)) (q : Nat)
    (ok : ∀ x ∈ xs, q ≤ x.1) : q * secondSum xs ≤ credit xs := by
  induction xs with
  | nil => simp [secondSum, credit]
  | cons x rest ih =>
    have l := Nat.mul_le_mul_right x.2 (ok x (by simp))
    have r := ih (fun t ht => ok t (by simp [ht]))
    simpa [secondSum, credit, Nat.mul_add] using Nat.add_le_add l r

theorem columnChoice (cols : List (Nat × Nat)) (q s : Nat)
    (pos : 0 < cols.length)
    (cover : q*(cols.length*s) ≤ secondSum cols + q*firstSum cols) :
    ∃ c ∈ cols, q*(s-c.1) ≤ c.2 := by
  induction cols with
  | nil => simp at pos
  | cons c rest ih =>
    by_cases h : q*(s-c.1) ≤ c.2
    · exact ⟨c, by simp, h⟩
    have bad : c.2 + q*c.1 < q*s := by
      rw [Nat.mul_sub] at h
      omega
    simp only [List.length_cons, Nat.add_mul, Nat.one_mul, secondSum, firstSum,
      List.map_cons, List.sum_cons, Nat.mul_add] at cover
    have strict : q*(rest.length*s) < secondSum rest + q*firstSum rest := by
      unfold secondSum firstSum
      omega
    cases rest with
    | nil => simp [firstSum, secondSum] at strict
    | cons v tail =>
      obtain ⟨x, hx, hx'⟩ := ih (by simp) (Nat.le_of_lt strict)
      exact ⟨x, List.mem_cons_of_mem _ hx, hx'⟩

theorem owner (rows cols : List (Nat × Nat)) (p s : Nat)
    (nonempty : 0 < cols.length)
    (width : cols.length ≤ 2*p+1)
    (many : 2*s+1 ≤ rows.length)
    (size : s ≤ p)
    (paid : ∀ x ∈ rows, s-1 ≤ x.1)
    (incidence : firstSum cols + secondSum rows = p*rows.length)
    (counted : secondSum cols = credit rows) :
    ∃ c ∈ cols, (s-1)*(s-c.1) ≤ c.2 := by
  apply columnChoice cols (s-1) s nonempty
  have h := slots _ _ _ _ width many size
  rw [← incidence, Nat.add_comm] at h
  have z := Nat.mul_le_mul_left (s-1) h
  rw [Nat.mul_add] at z
  rw [counted]
  exact Nat.le_trans z (Nat.add_le_add (weightCharge rows _ paid) (Nat.le_refl _))

theorem eightResidue (t : Nat) :
    50*((t+1)*(2*t+1)) ≤ (10*t+8)*(10*t+8) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one, Nat.mul_assoc,
    Nat.mul_left_comm t 2, Nat.mul_left_comm t 10]
  omega

#print axioms oneSide
#print axioms paidRows
#print axioms slots
#print axioms weightCharge
#print axioms columnChoice
#print axioms owner
#print axioms eightResidue
end Independent
