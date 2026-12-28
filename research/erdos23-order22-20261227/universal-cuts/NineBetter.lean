import GraphLift14
/-! Nine bases have enough strict slack to save one further edge. -/
namespace Core14.Universal.Nine
open Finset SimpleGraph Quick14
open scoped Classical
variable {V : Type} [LinearOrder V]
set_option maxHeartbeats 80000000
set_option maxRecDepth 60000

def cert (r : Row) : Bool :=
  decide (0 < wt r) && covers r &&
  r.maxes.all fun m => decide ((r.cuts.map fun c =>
    c.2 * (base r.g c.1 + 14 * fee m c.1)).sum < 34 * wt r)

def good (r : Row) : Bool :=
  decide (0 < wt r) && covered r &&
  r.maxes.all fun m => decide ((r.cuts.map fun c =>
    c.2 * (inner r.g c.1 + 14 * price m c.1)).sum < 34 * wt r)
lemma justify (r : Row) (ok : good r = true) : cert r = true := by
  obtain ⟨left,hit⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨positive,cv⟩ := Bool.and_eq_true_iff.mp left
  refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨positive,justifyCover r cv⟩,?_⟩
  refine List.all_eq_true.mpr fun m hm => decide_eq_true ?_
  have less := of_decide_eq_true (List.all_eq_true.mp hit m hm)
  simp only [inner_eq,price,pop_eq] at less
  exact less
lemma forOne (r : Row) (ok : cert r = true) (j : ℕ) (hj : j < 16384)
    (ind : ∀ x y, bit j x → bit j y → edge r.g x y = false) :
    (r.cuts.map fun c => c.2 * (base r.g c.1 + 14 * fee j c.1)).sum < 34 * wt r := by
  obtain ⟨hc,he⟩ := Bool.and_eq_true_iff.mp ok
  have cov : covers r = true := (Bool.and_eq_true_iff.mp hc).2
  have sub := List.all_eq_true.mp cov j (List.mem_range.mpr hj)
  rw [noEdge _ _ hj ind, Bool.false_or] at sub
  obtain ⟨m,hm,h⟩ := List.any_eq_true.mp sub
  have hit := of_decide_eq_true (List.all_eq_true.mp he m hm)
  refine lt_of_le_of_lt (List.sum_le_sum ?_) hit
  intro c _
  have eq := eq_of_beq h
  exact Nat.mul_le_mul_left _ (Nat.add_le_add_left
    (Nat.mul_le_mul_left _ (min_le_min (cntMonotone eq _)
      (Nat.add_le_add_left (cntMonotone eq _) _))) _)

lemma average {α : Type} (N : Finset α) (n : N.card = 7) (r : Row) (ok : cert r = true)
    (m : α → ℕ) (bound : ∀ i ∈ N, m i < 16384)
    (ind : ∀ i ∈ N, ∀ x y, bit (m i) x → bit (m i) y → edge r.g x y = false) :
    ∃ s : ℕ, base r.g s + 2 * ∑ i ∈ N, fee (m i) s < 34 := by
  have strict := sum_lt_sum_of_nonempty (show N.Nonempty from card_pos.mp (by omega))
    (fun i hi => forOne r ok (m i) (bound i hi) (ind i hi))
  rw [sum_const, smul_eq_mul, n] at strict
  let f (i : α) (c : ℕ × ℕ) := c.2 * (base r.g c.1 + 14 * fee (m i) c.1)
  change (∑ i ∈ N, (r.cuts.map (f i)).sum) < _ at strict
  rw [swapSums N r.cuts f] at strict
  by_contra! bad
  have lower : (r.cuts.map fun c => 7 * 34 * c.2).sum ≤
      (r.cuts.map fun c => ∑ i ∈ N, f i c).sum := by
    apply List.sum_le_sum
    intro c _
    unfold f
    rw [← mul_sum, sum_add_distrib, sum_const, smul_eq_mul, n, ← mul_sum]
    calc
      _ ≤ 7 * (base r.g c.1 + 2 * ∑ i ∈ N, fee (m i) c.1) * c.2 :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (bad c.1))
      _ = _ := by ring
  rw [List.sum_map_mul_left, mul_assoc] at lower
  exact (not_lt_of_ge lower) strict
theorem fromRow (G : SimpleGraph V) (T : Finset V) {α : Type} (N : Finset α) (A : α → Finset V)
    (n : N.card = 7) (fr : ∀ i ∈ N, A i ⊆ T ∧ GraphCost.Free G (A i))
    (r : Row) (ok : good r = true) (e : I ≃ ↥(T : Set V))
    (relabel : ∀ x y, G.Adj (e x).val (e y).val ↔ edge r.g x y = true) :
    ∃ S ⊆ T, GraphCost.loss G T S + ∑ i ∈ N, GraphCost.fee (A i) S ≤ 16 := by
  choose m bound inc using fun i : α => code (fun x => decide ((e x).val ∈ A i))
  have ind : ∀ i ∈ N, ∀ x y, bit (m i) x → bit (m i) y → edge r.g x y = false := by
    intro i hi x y a b
    apply Bool.eq_false_iff.mpr
    intro xy
    unfold bit at a b
    rw [inc] at a b
    exact (fr i hi).2 _ (of_decide_eq_true a) _ (of_decide_eq_true b) ((relabel x y).mpr xy)
  obtain ⟨s,hs⟩ := average N n r (justify r ok) m (fun i _ => bound i) ind
  let S := (univ.filter (fun x => bit s x = true)).image (fun x => (e x).val)
  have mem (x : I) : (e x).val ∈ S ↔ bit s x = true := by
    constructor
    · intro hx
      obtain ⟨y,hy,eq⟩ := mem_image.mp hx
      have yx := e.injective (Subtype.ext eq)
      exact yx ▸ (mem_filter.mp hy).2
    · intro h
      exact mem_image.mpr ⟨x,mem_filter.mpr ⟨mem_univ _,h⟩,rfl⟩
  have sub : S ⊆ T := by
    intro i hi
    obtain ⟨x,_,rfl⟩ := mem_image.mp hi
    exact (e x).property
  have internal : GraphCost.inside G T S = base r.g s := by
    unfold GraphCost.inside base
    rw [transfer T e]
    congr 1
    apply List.map_congr_left
    intro i _
    rw [transfer T e]
    apply congrArg List.sum
    apply List.map_congr_left
    intro j _
    simp only [mem,relabel,Bool.and_eq_true,beq_iff_eq]
    cases bit s i <;> cases bit s j <;> simp
  have cost : (∑ i ∈ N, GraphCost.fee (A i) S) = ∑ i ∈ N, fee (m i) s :=
    sum_congr rfl fun i hi => fee_eq T S (A i) e (fr i hi).1 (m i) s (inc i) mem
  refine ⟨S,sub,?_⟩
  have eq := GraphCost.twice G T S
  omega
def table : List Row := [
⟨7362314737386843627885337011495621324845591966768995250496, [(1969, 43), (247, 30), (5584, 65), (3623, 70), (10758, 86), (3713, 13), (16128, 98)], [63, 126, 189, 252, 504, 551, 1201, 1456, 1569, 1824, 2063, 2567, 3585, 3840, 4568, 5520, 7424, 8270, 10254, 10758, 11008, 12616, 14600]⟩,
⟨6467200405828947235582554502737819207796691617127971437120, [(8609, 20), (5383, 26), (1055, 17), (3737, 12), (15296, 17), (15872, 22)], [63, 126, 185, 295, 358, 417, 760, 1055, 2140, 2776, 3100, 3608, 4422, 5126, 6212, 7172, 7680, 9184, 10944, 13120, 14912]⟩,
⟨12744302332591801954680241369543817152771738678005872997952, [(3737, 27), (6407, 48), (2079, 13), (14272, 40), (15872, 21)], [63, 126, 185, 295, 358, 417, 760, 1752, 2079, 3608, 4422, 6150, 7680, 9184, 10176, 14144]⟩,
⟨2292624930033120633482332391043186646022605750669169136448, [(15489, 187), (3351, 260), (8329, 64), (4964, 130), (126, 253), (16000, 71), (251, 88), (12992, 78), (16128, 193)], [63, 126, 185, 248, 374, 620, 744, 868, 1047, 1302, 3093, 3217, 3348, 3844, 4832, 4960, 7936, 8329, 8840, 11393, 16000]⟩,
⟨1134417853925321392506618557828713010711163246769338327872, [(9062, 36), (15365, 6), (16128, 5), (12160, 30), (992, 22), (251, 36), (7313, 38), (4127, 23)], [63, 126, 185, 248, 870, 992, 3217, 3968, 4127, 7189, 9030, 12036, 12294, 15364]⟩,
⟨14724252513949718987809939160020739694512063204428900994240, [(6435, 15), (7104, 3), (9757, 3), (13825, 8), (127, 4), (8255, 9), (2402, 5), (16000, 6)], [63, 126, 252, 291, 1244, 1752, 2402, 2528, 3008, 3776, 4385, 4865, 6560, 7040, 7808, 8221, 8729, 9372, 9880, 12801, 13952]⟩,
⟨6614320357103414931301551845421798946248491803152634357952, [(3506, 11), (1079, 18), (10488, 60), (15360, 56), (8906, 23), (13248, 70), (5639, 66), (1087, 68), (5893, 18), (8843, 37), (8834, 47), (14784, 15)], [63, 124, 186, 372, 527, 588, 650, 1079, 1333, 2296, 2544, 3376, 4869, 4932, 5381, 7424, 8904, 9152, 10440, 10688, 13120, 14656]⟩,
⟨6847869523487904134172244267350380097168539923705549039904, [(7268, 12), (1817, 1), (1117, 24), (12326, 13), (7237, 35), (12032, 58), (14436, 10), (2009, 27), (1567, 29), (12291, 44), (14752, 24), (667, 3)], [31, 62, 124, 186, 217, 504, 667, 920, 1117, 1368, 1561, 1816, 2528, 3140, 3392, 3840, 4103, 4134, 4165, 4227, 4289, 6244, 6368, 8834, 10656, 11136, 12450, 14496]⟩,
⟨6081052305985494004678796902074053882324095704705813971552, [(492, 44), (9247, 27), (11527, 92), (3040, 57), (4344, 40), (15361, 14), (8128, 52), (12441, 21), (8254, 34)], [62, 124, 248, 294, 356, 562, 752, 802, 992, 1287, 1348, 2433, 3008, 3331, 3842, 3904, 4249, 4312, 4816, 6273, 6848, 7744, 8223, 9223, 11267, 12313, 15361]⟩]
theorem count : table.length = 9 := by decide +kernel
theorem table_ok : table.all good = true := by decide +kernel
theorem cut {V α : Type} [LinearOrder V] (G : SimpleGraph V) (T : Finset V)
    (N : Finset α) (A : α → Finset V) (n : N.card = 7)
    (fr : ∀ i ∈ N, A i ⊆ T ∧ GraphCost.Free G (A i))
    (listed : ∃ r ∈ table, ∃ e : I ≃ ↥(T : Set V),
      ∀ x y, G.Adj (e x).val (e y).val ↔ edge r.g x y = true) :
    ∃ S ⊆ T, GraphCost.loss G T S + ∑ i ∈ N, GraphCost.fee (A i) S ≤ 16 := by
  obtain ⟨r,hr,e,h⟩ := listed
  exact fromRow G T N A n fr r (List.all_eq_true.mp table_ok r hr) e h
end Core14.Universal.Nine
