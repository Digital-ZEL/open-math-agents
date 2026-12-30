import Std

/- Numerical steps of the pivot-completion proof. The graph lemmas establishing
   the hypotheses and exhaustiveness of the search are outside Lean. -/
namespace PivotWeights

/-- Low weights are sorted by the caller. These are the lower bounds for
    the smallest three or four weights, including the other short cases. -/
def ShortBounds : List Nat → Prop
  | [] => True
  | [a] => 1 ≤ a
  | [a,b] => 1 ≤ a ∧ 1 ≤ b
  | [a,b,c] => 6 ≤ a+b+c
  | a::b::c::d::xs => 10 ≤ a+b+c+d ∧ a ≤ d ∧ b ≤ d ∧ c ≤ d ∧
                        ∀ x ∈ xs, d ≤ x

theorem tailBound (d : Nat) (xs : List Nat) (h : ∀ x ∈ xs, d ≤ x) :
    d * xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.forall_mem_cons] at h
    have := ih h.2
    simp only [List.length_cons, List.sum_cons, Nat.mul_add, Nat.mul_one]
    omega

/-- A bound on the actual sum after each large weight is truncated to four. -/
theorem truncated (low : List Nat) (others : Nat)
    (n : low.length + others = 16) (ramsey : low.length ≤ 6)
    (h : ShortBounds low) : 56 ≤ low.sum + 4 * others := by
  match low with
  | [] => simp at n; omega
  | [a] => simp [ShortBounds] at *; omega
  | [a,b] => simp [ShortBounds] at *; omega
  | [a,b,c] => simp [ShortBounds] at *; omega
  | a::b::c::d::xs =>
    simp only [ShortBounds] at h
    have hd : 3 ≤ d := by omega
    have bound := tailBound 3 xs (by
      intro x hx
      exact Nat.le_trans hd (h.2.2.2.2 x hx))
    simp only [List.sum_cons, List.length_cons] at *
    omega

/-- An upper bound after appending any list of remaining columns, even if
    some future hits land on already full rows. -/
theorem prune (w : List Nat) (future : List (List Nat)) (s : Nat)
    (width : ∀ c ∈ future, c.length = w.length)
    (budget : ∀ c ∈ future, c.sum ≤ s)
    (short : (w.map (min 4)).sum + future.length * s < 56) :
    ((future.foldl (List.zipWith (· + ·)) w).map (min 4)).sum < 56 := by
  have one (xs ys : List Nat) (len : ys.length = xs.length) :
      ((List.zipWith (· + ·) xs ys).map (min 4)).sum ≤ (xs.map (min 4)).sum + ys.sum := by
    induction xs generalizing ys with
    | nil => simp
    | cons x xs ih =>
      cases ys with
      | nil => simp at len
      | cons y ys =>
        simp only [List.length_cons, Nat.succ.injEq] at len
        have := ih ys len
        simp only [List.zipWith_cons_cons, List.map_cons, List.sum_cons]
        omega
  induction future generalizing w with
  | nil => simpa using short
  | cons c rest ih =>
    simp only [List.forall_mem_cons] at width budget
    simp only [List.foldl_cons]
    apply ih
    · intro y hy
      simp [List.length_zipWith, width.1, width.2 y hy]
    · exact budget.2
    · have inc := one w c width.1
      simp only [List.length_cons, Nat.add_mul, Nat.one_mul] at short
      omega

#print axioms truncated
#print axioms prune
end PivotWeights
