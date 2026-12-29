import Std

/- Arithmetic part of the degree-eight residual exclusion at order 26.
   The graph-to-inequality arguments are in README.md. -/
namespace SparseColumns

structure Col where
  x : Nat  -- number of residual degree-one vertices in this column
  y : Nat  -- degree two
  z : Nat  -- degree three
  a : Nat  -- degree four
  b : Nat  -- degree five

def Col.size (c : Col) := c.x + c.y + c.z + c.a + c.b
def Col.mass (c : Col) := c.x + 2*c.y + 3*c.z + 4*c.a + 5*c.b

/-- Necessary column bounds at 35 edges after excluding residual isolates. -/
def Good (X Y Z : Nat) (c : Col) : Prop :=
  c.x ≤ X ∧ c.y ≤ Y ∧ c.z ≤ Z ∧ c.size ≤ 7 ∧
  (c.size ≤ 4 → c.mass ≤ 4*c.size) ∧
  (c.size = 5 → c.mass ≤ 19) ∧ (c.size = 6 → c.mass ≤ 22) ∧
  (c.size = 7 → c.mass ≤ 26 ∧ (0 < c.x → c.mass ≤ 24) ∧ (0 < c.y → c.mass ≤ 25))

theorem regular34 (sizes : List Nat) (n : sizes.length = 8)
    (lower : 41 ≤ sizes.sum)
    (capacity : ∀ s ∈ sizes, s ≤ 7 ∧ (6 ≤ s → 14 ≤ 34 - 24 + 1 + (s - 6))) : False := by
  have bound : ∀ xs : List Nat, (∀ s ∈ xs, s ≤ 7 ∧
      (6 ≤ s → 14 ≤ 34 - 24 + 1 + (s - 6))) → xs.sum ≤ 5 * xs.length := by
    intro xs
    induction xs with
    | nil => simp
    | cons s xs ih =>
      simp only [List.forall_mem_cons, List.sum_cons, List.length_cons]
      intro h
      have ht := ih h.2
      have hs := h.1
      omega
  have := bound sizes capacity
  omega

def total (f : Col → Nat) (cs : List Col) := (cs.map f).sum

theorem sumCharge (X Y Z u v w p q r : Nat) (cs : List Col)
    (good : ∀ c ∈ cs, Good X Y Z c)
    (bound : ∀ c, Good X Y Z c →
      u*c.a + v*c.b ≤ w + p*c.x + q*c.y + r*c.z) :
    u * total Col.a cs + v * total Col.b cs ≤
      w * cs.length + p * total Col.x cs + q * total Col.y cs + r * total Col.z cs := by
  induction cs with
  | nil => simp [total]
  | cons c cs ih =>
    simp only [List.forall_mem_cons] at good
    have ht := ih good.2
    have hc := bound c good.1
    simp only [total, List.map_cons, List.sum_cons, List.length_cons, Nat.mul_add,
      Nat.mul_one] at ht ⊢
    omega

theorem residual35 (X Y Z H : Nat) (cs : List Col)
    (n : cs.length = 8) (degreeSum : H = 2 + 3*X + 2*Y + Z) (maxHigh : H ≤ 6)
    (good : ∀ c ∈ cs, Good X Y Z c)
    (lowCap : total Col.x cs ≤ 7*X ∧ total Col.y cs ≤ 6*Y ∧ total Col.z cs ≤ 5*Z)
    (cover : 41 ≤ total Col.a cs + total Col.b cs + 3*(X+Y+Z))
    (high : H ≤ total Col.b cs ∧ (H = 5 → 8 ≤ total Col.b cs) ∧
      (H = 6 → 10 ≤ total Col.b cs))
    (leaf : X = 1 → (H = 5 → 9 ≤ total Col.b cs) ∧ (H = 6 → 12 ≤ total Col.b cs)) :
    False := by
  by_cases hx : X = 1
  · have hz : Z ≤ 1 := by omega
    have bound := sumCharge X Y Z 1 2 4 2 0 0 cs good (by
      intro c h
      simp only [Good, Col.size, Col.mass] at h
      omega)
    omega
  have hx0 : X = 0 := by omega
  by_cases hy : Y = 0
  · have bound := sumCharge X Y Z 2 5 8 0 0 1 cs good (by
      intro c h
      simp only [Good, Col.size, Col.mass] at h
      omega)
    omega
  by_cases hy1 : Y = 1
  · have bound := sumCharge X Y Z 1 2 5 0 0 0 cs good (by
      intro c h
      simp only [Good, Col.size, Col.mass] at h
      omega)
    omega
  have hz : Z = 0 := by omega
  have bound := sumCharge X Y Z 1 2 4 0 1 0 cs good (by
    intro c h
    simp only [Good, Col.size, Col.mass] at h
    omega)
  omega

#print axioms regular34
#print axioms residual35
end SparseColumns
