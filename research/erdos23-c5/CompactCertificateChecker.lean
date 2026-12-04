import Mathlib

/-!
# Compact averaging certificates for the dense Erdős 23 residual

This file contains the trusted arithmetic core for records with integer-scaled
cut weights. It does not assert graph-corpus completeness or the upstream
mixed-coloring reduction.
-/

namespace Erdos23Compact

abbrev Edge := Nat × Nat

/-- The ten labeled vertices are represented by bits `0` through `9`. -/
def vertices : List Nat := List.range 10

/-- Number of represented vertices in a bit mask. -/
def maskCard (S : Nat) : Nat :=
  (vertices.filter fun vertex => S.testBit vertex).length

/-- Number of edges whose endpoints lie on the same side of the cut. -/
def uncutEdges (edges : List Edge) (S : Nat) : Nat :=
  (edges.filter fun edge => S.testBit edge.1 == S.testBit edge.2).length

/-- The independent-set multiplicity term used by the residual averaging proof. -/
def q (J S : Nat) : Nat :=
  min (maskCard (J &&& S)) (1 + maskCard (J &&& (1023 - S)))

/-- `J` is independent in the explicitly listed edge set. -/
def independent (edges : List Edge) (J : Nat) : Bool :=
  edges.all fun edge => !(J.testBit edge.1 && J.testBit edge.2)

/-- Kernel-scale cost for one cut and one independent set. -/
def cost (edges : List Edge) (J S : Nat) : Nat :=
  uncutEdges edges S + 11 * q J S

/-- One finite certificate record. Weights are stored over a common denominator. -/
structure Certificate where
  edges : List Edge
  cuts : List (Nat × Nat)
  denominator : Nat
  deriving Repr

def weightTotal (record : Certificate) : Nat :=
  (record.cuts.map Prod.snd).sum

/-- Numerator of the expected `u + 11q` cost at one independent set. -/
def scaledCost (record : Certificate) (J : Nat) : Nat :=
  (record.cuts.map fun cut => cut.2 * cost record.edges J cut.1).sum

/-- Exhaustive kernel-scale certificate test on all 1024 masks. -/
def check (record : Certificate) : Bool :=
  decide (0 < record.denominator) &&
  (weightTotal record == record.denominator) &&
  record.cuts.all (fun cut => decide (cut.1 < 1024)) &&
  record.edges.all (fun edge =>
    decide (edge.1 < 10 ∧ edge.2 < 10 ∧ edge.1 ≠ edge.2)) &&
  (List.range 1024).all fun J =>
    !(independent record.edges J) || decide (scaledCost record J ≤ 17 * record.denominator)

/-- The rational expectation encoded by a certificate. -/
def expectedCost (record : Certificate) (J : Nat) : ℚ :=
  (scaledCost record J : ℚ) / record.denominator

/-- The cut weights in the record form a probability distribution. -/
theorem check_weight_sum (record : Certificate) (hcheck : check record = true) :
    (record.cuts.map fun cut => (cut.2 : ℚ) / record.denominator).sum = 1 := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    List.mem_range, Bool.or_eq_true] at hcheck
  rcases hcheck with ⟨⟨⟨⟨hdenominator, htotal⟩, _⟩, _⟩, _⟩
  have hdenominator_ne : (record.denominator : ℚ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hdenominator)
  have htotal_eq : weightTotal record = record.denominator := by
    simpa using htotal
  have htotal_rat : ((weightTotal record : Nat) : ℚ) = (record.denominator : ℚ) :=
    congrArg (fun value : Nat => (value : ℚ)) htotal_eq
  have hsum_cast :
      (record.cuts.map fun cut => (cut.2 : ℚ)).sum = (weightTotal record : ℚ) := by
    simp only [weightTotal]
    induction record.cuts with
    | nil => simp
    | cons cut cuts ih =>
        simp only [List.map_cons, List.sum_cons] at ih ⊢
        push_cast
        simp [ih]
  have hfactor :
      (record.cuts.map fun cut => (cut.2 : ℚ) / record.denominator).sum =
        ((record.cuts.map fun cut => (cut.2 : ℚ)).sum) / record.denominator := by
    induction record.cuts with
    | nil => simp
    | cons cut cuts ih =>
        simp only [List.map_cons, List.sum_cons] at ih ⊢
        rw [ih, add_div]
  rw [hfactor, hsum_cast, htotal_rat]
  exact div_self hdenominator_ne

/-- A passing record gives the claimed rational bound for every independent set. -/
theorem check_sound (record : Certificate) (hcheck : check record = true)
    {J : Nat} (hJ : J < 1024)
    (hindependent : independent record.edges J = true) :
    expectedCost record J ≤ 17 := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    List.mem_range, Bool.or_eq_true] at hcheck
  rcases hcheck with ⟨⟨⟨⟨hdenominator, _⟩, _⟩, _⟩, hall⟩
  have hbound := hall J hJ
  simp [hindependent] at hbound
  unfold expectedCost
  rw [div_le_iff₀]
  · exact_mod_cast hbound
  · exact_mod_cast hdenominator


end Erdos23Compact
