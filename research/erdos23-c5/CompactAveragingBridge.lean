import CompactCertificateChecker

namespace Erdos23Compact

def mixedCost (edges : List Edge) (multiplicities : List (Nat × Nat))
    (S : Nat) : Nat :=
  uncutEdges edges S + (multiplicities.map fun pair => pair.2 * q pair.1 S).sum

/-- The core weighted arithmetic identity. -/
theorem mix_aux {Index : Type*} (indices : Finset Index)
    (multiplicity base : Index → Nat) (constant : Nat)
    (hsum : ∑ index ∈ indices, multiplicity index = 11) :
    ∑ index ∈ indices,
        multiplicity index * (constant + 11 * base index) =
      11 * (constant + ∑ index ∈ indices, multiplicity index * base index) := by
  calc
    ∑ index ∈ indices, multiplicity index * (constant + 11 * base index)
        = ∑ index ∈ indices,
            (multiplicity index * constant +
              11 * (multiplicity index * base index)) := by
          apply Finset.sum_congr rfl
          intro index _
          ring
    _ = (∑ index ∈ indices, multiplicity index) * constant +
          11 * ∑ index ∈ indices, multiplicity index * base index := by
          rw [Finset.sum_add_distrib, Finset.sum_mul, Finset.mul_sum]
    _ = 11 * (constant + ∑ index ∈ indices, multiplicity index * base index) := by
          rw [hsum, mul_add]

/-- Averaging pure-mask certificate bounds gives the mixed-cost bound. -/
theorem weighted_mixed_le {Cut Index : Type*} (cuts : Finset Cut)
    (indices : Finset Index) (weight base : Cut → Nat)
    (multiplicity : Index → Nat) (qValue : Index → Cut → Nat)
    (denominator : Nat)
    (hsum : ∑ index ∈ indices, multiplicity index = 11)
    (hcert : ∀ index ∈ indices, 0 < multiplicity index →
      ∑ cut ∈ cuts, weight cut * (base cut + 11 * qValue index cut) ≤
        17 * denominator) :
    ∑ cut ∈ cuts,
        weight cut *
          (base cut + ∑ index ∈ indices, multiplicity index * qValue index cut) ≤
      17 * denominator := by
  classical
  have hsplit : ∀ index,
      ∑ cut ∈ cuts, weight cut * (base cut + 11 * qValue index cut) =
        ∑ cut ∈ cuts, weight cut * base cut +
          11 * ∑ cut ∈ cuts, weight cut * qValue index cut := by
    intro index
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun cut _ => by ring
  have hswap :
      ∑ cut ∈ cuts, weight cut * ∑ index ∈ indices,
          multiplicity index * qValue index cut =
        ∑ index ∈ indices, multiplicity index *
          ∑ cut ∈ cuts, weight cut * qValue index cut := by
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun index _ =>
      Finset.sum_congr rfl fun cut _ => by ring
  have hmixed :
      ∑ cut ∈ cuts,
          weight cut *
            (base cut + ∑ index ∈ indices, multiplicity index * qValue index cut) =
        ∑ cut ∈ cuts, weight cut * base cut +
          ∑ index ∈ indices, multiplicity index *
            ∑ cut ∈ cuts, weight cut * qValue index cut := by
    rw [← hswap, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun cut _ => by ring
  have hbound :
      ∑ index ∈ indices,
          multiplicity index *
            ∑ cut ∈ cuts, weight cut * (base cut + 11 * qValue index cut) ≤
        11 * (17 * denominator) := by
    calc
      ∑ index ∈ indices,
          multiplicity index *
            ∑ cut ∈ cuts, weight cut * (base cut + 11 * qValue index cut)
          ≤ ∑ index ∈ indices, multiplicity index * (17 * denominator) := by
            apply Finset.sum_le_sum
            intro index hindex
            rcases Nat.eq_zero_or_pos (multiplicity index) with hzero | hpositive
            · simp [hzero]
            · exact Nat.mul_le_mul_left _ (hcert index hindex hpositive)
      _ = 11 * (17 * denominator) := by
            rw [← Finset.sum_mul, hsum]
  have hexpand :
      ∑ index ∈ indices,
          multiplicity index *
            ∑ cut ∈ cuts, weight cut * (base cut + 11 * qValue index cut) =
        11 * (∑ cut ∈ cuts, weight cut * base cut +
          ∑ index ∈ indices, multiplicity index *
            ∑ cut ∈ cuts, weight cut * qValue index cut) := by
    rw [Finset.sum_congr rfl fun index _ => by rw [hsplit index]]
    exact mix_aux indices multiplicity
      (fun index => ∑ cut ∈ cuts, weight cut * qValue index cut)
      (∑ cut ∈ cuts, weight cut * base cut) hsum
  have hscaled :
      11 * ∑ cut ∈ cuts,
          weight cut *
            (base cut + ∑ index ∈ indices, multiplicity index * qValue index cut) ≤
        11 * (17 * denominator) := by
    rw [hmixed, ← hexpand]
    exact hbound
  omega

/-- A nonnegative weighted average bounded by `bound * denominator` has a
positive-weight point bounded by `bound`. -/
theorem exists_pos_le {Index : Type*} (indices : Finset Index)
    (weight value : Index → Nat) (denominator bound : Nat)
    (hdenominator : 0 < denominator)
    (hweight : ∑ index ∈ indices, weight index = denominator)
    (haverage : ∑ index ∈ indices, weight index * value index ≤
      bound * denominator) :
    ∃ index ∈ indices, 0 < weight index ∧ value index ≤ bound := by
  classical
  by_contra hnone
  push_neg at hnone
  have hpoint : ∀ index ∈ indices,
      weight index * (bound + 1) ≤ weight index * value index := by
    intro index hindex
    rcases Nat.eq_zero_or_pos (weight index) with hzero | hpositive
    · simp [hzero]
    · exact Nat.mul_le_mul_left _ (hnone index hindex hpositive)
  have hlower : denominator * (bound + 1) ≤
      ∑ index ∈ indices, weight index * value index := by
    rw [← hweight, Finset.sum_mul]
    exact Finset.sum_le_sum hpoint
  nlinarith

/-- Convert each natural list to a finite index type without changing its sum. -/
theorem list_sum_map_eq_range {Alpha : Type*} (values : List Alpha)
    (function : Alpha → Nat) (fallback : Alpha) :
    (values.map function).sum =
      ∑ index ∈ Finset.range values.length, function (values.getD index fallback) := by
  induction values with
  | nil => simp
  | cons head tail inductionHypothesis =>
      rw [List.map_cons, List.sum_cons, List.length_cons,
        Finset.sum_range_succ', inductionHypothesis]
      simp only [List.getD_cons_succ, List.getD_cons_zero]
      ring

/-- `List.getD` at an in-range index returns a member of the list. -/
theorem getD_mem {Alpha : Type} : ∀ (values : List Alpha) (fallback : Alpha)
    (index : Nat), index < values.length → values.getD index fallback ∈ values
  | [], _, _, h => by simp at h
  | _ :: _, _, 0, _ => by simp
  | head :: tail, fallback, index + 1, h => by
      simp only [List.getD_cons_succ]
      exact List.mem_cons_of_mem head
        (getD_mem tail fallback index (by simpa using h))

/-- A checked certificate produces a positive-weight cut meeting the mixed
bound for every multiplicity vector whose entries sum to eleven. -/
theorem checked_exists_good_cut (record : Certificate)
    (hcheck : check record = true)
    (multiplicities : List (Nat × Nat))
    (hsum : (multiplicities.map Prod.snd).sum = 11)
    (hrange : ∀ pair ∈ multiplicities, 0 < pair.2 → pair.1 < 1024)
    (hindependent : ∀ pair ∈ multiplicities, 0 < pair.2 →
      independent record.edges pair.1 = true) :
    ∃ cut ∈ record.cuts, 0 < cut.2 ∧
      mixedCost record.edges multiplicities cut.1 ≤ 17 := by
  classical
  have hcheckOriginal := hcheck
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    List.mem_range, Bool.or_eq_true] at hcheck
  rcases hcheck with ⟨⟨⟨⟨hdenominator, hweightBool⟩, _⟩, _⟩, _⟩
  have hweight : weightTotal record = record.denominator := by
    simpa using hweightBool
  let cutAt : Nat → Nat × Nat := fun index => record.cuts.getD index (0, 0)
  let maskAt : Nat → Nat × Nat := fun index => multiplicities.getD index (0, 0)
  have hcutMem : ∀ index ∈ Finset.range record.cuts.length,
      cutAt index ∈ record.cuts := by
    intro index hindex
    exact getD_mem record.cuts (0, 0) index (Finset.mem_range.mp hindex)
  have hmaskMem : ∀ index ∈ Finset.range multiplicities.length,
      maskAt index ∈ multiplicities := by
    intro index hindex
    exact getD_mem multiplicities (0, 0) index (Finset.mem_range.mp hindex)
  have hweightSum :
      ∑ index ∈ Finset.range record.cuts.length, (cutAt index).2 =
        record.denominator := by
    have hlist := list_sum_map_eq_range record.cuts Prod.snd (0, 0)
    change weightTotal record = record.denominator at hweight
    unfold weightTotal at hweight
    rw [hweight] at hlist
    exact hlist.symm
  have hmaskSum :
      ∑ index ∈ Finset.range multiplicities.length, (maskAt index).2 = 11 := by
    have hlist := list_sum_map_eq_range multiplicities Prod.snd (0, 0)
    rw [hsum] at hlist
    exact hlist.symm
  have hmixed : ∀ S, mixedCost record.edges multiplicities S =
      uncutEdges record.edges S +
        ∑ index ∈ Finset.range multiplicities.length,
          (maskAt index).2 * q (maskAt index).1 S := by
    intro S
    unfold mixedCost
    exact congrArg (uncutEdges record.edges S + ·)
      (list_sum_map_eq_range multiplicities
        (fun pair => pair.2 * q pair.1 S) (0, 0))
  have hscaled : ∀ mask, scaledCost record mask =
      ∑ index ∈ Finset.range record.cuts.length,
        (cutAt index).2 *
          (uncutEdges record.edges (cutAt index).1 + 11 * q mask (cutAt index).1) := by
    intro mask
    unfold scaledCost cost
    exact list_sum_map_eq_range record.cuts
      (fun cut => cut.2 *
        (uncutEdges record.edges cut.1 + 11 * q mask cut.1)) (0, 0)
  have hcertificate : ∀ index ∈ Finset.range multiplicities.length,
      0 < (maskAt index).2 →
        ∑ cut ∈ Finset.range record.cuts.length,
          (cutAt cut).2 *
            (uncutEdges record.edges (cutAt cut).1 +
              11 * q (maskAt index).1 (cutAt cut).1) ≤
          17 * record.denominator := by
    intro index hindex hpositive
    have hmask := hmaskMem index hindex
    have hrangeValue := hrange (maskAt index) hmask hpositive
    have hindependentValue := hindependent (maskAt index) hmask hpositive
    have hrational := check_sound record hcheckOriginal hrangeValue hindependentValue
    unfold expectedCost at hrational
    rw [div_le_iff₀] at hrational
    · have hcast : ((scaledCost record (maskAt index).1 : Nat) : ℚ) ≤
          ((17 * record.denominator : Nat) : ℚ) := by
        simpa using hrational
      rw [← hscaled (maskAt index).1]
      exact_mod_cast hcast
    · exact_mod_cast hdenominator
  have hcore := weighted_mixed_le
    (Finset.range record.cuts.length)
    (Finset.range multiplicities.length)
    (fun index => (cutAt index).2)
    (fun index => uncutEdges record.edges (cutAt index).1)
    (fun index => (maskAt index).2)
    (fun mask cut => q (maskAt mask).1 (cutAt cut).1)
    record.denominator hmaskSum hcertificate
  obtain ⟨index, hindex, hpositive, hbound⟩ := exists_pos_le
    (Finset.range record.cuts.length)
    (fun index => (cutAt index).2)
    (fun index => mixedCost record.edges multiplicities (cutAt index).1)
    record.denominator 17 hdenominator hweightSum (by
      simpa only [hmixed] using hcore)
  exact ⟨cutAt index, hcutMem index hindex, hpositive, hbound⟩

end Erdos23Compact
