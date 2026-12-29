import HalfCube

namespace NumberCube.Half

/-- Alternate two permutations of the residues on every six-cycle. -/
private def shift (h i : ℤ) := if i ≤ h then i+h else i-h-1

private def stretch (w h i : ℤ) (v : Row) : Row :=
  ⟨w*v.a+i, w*v.b+shift h i, w*v.c+i, w*v.d+shift h i, w*v.e+i, w*v.f+shift h i⟩

private lemma offsets (h y : ℤ) (hh : 0 ≤ h) (hy : 0 ≤ y) (hu : y < 2*h+1) :
    (∃ i : ℤ, (0 ≤ i ∧ i < 2*h+1) ∧ shift h i = y) ∧
    (∃ i : ℤ, (0 ≤ i ∧ i < 2*h+1) ∧ i+shift h i-h = y) := by
  constructor
  · by_cases a : h ≤ y
    · exact ⟨y-h, by omega, by unfold shift; split <;> omega⟩
    · exact ⟨y+h+1, by omega, by unfold shift; split <;> omega⟩
  · by_cases a : y%2 = 0
    · exact ⟨y/2, by omega, by unfold shift; split <;> omega⟩
    · exact ⟨(y+2*h+1)/2, by omega, by unfold shift; split <;> omega⟩

private lemma copies (v : Row) (T w h z y : ℤ) (hw : w = 2*h+1)
    (hh : 0 ≤ h) (hz : z ∈ marks T v) (hy : 0 ≤ y) (hu : y < w) :
    ∃ i : ℤ, (0 ≤ i ∧ i < w) ∧ w*z+y ∈ marks (w*T-h) (stretch w h i v) := by
  obtain ⟨⟨j,hj,ej⟩,⟨k,hk,ek⟩⟩ := offsets h y hh hy (by omega)
  simp only [marks,List.mem_cons,List.not_mem_nil,or_false] at hz
  rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨y, ⟨hy,hu⟩, by simp [marks,stretch]⟩
  · exact ⟨j, by omega, by simp [marks,stretch,ej]⟩
  · exact ⟨y, ⟨hy,hu⟩, by simp [marks,stretch]⟩
  · exact ⟨j, by omega, by simp [marks,stretch,ej]⟩
  · exact ⟨y, ⟨hy,hu⟩, by simp [marks,stretch]⟩
  · exact ⟨j, by omega, by simp [marks,stretch,ej]⟩
  all_goals
    refine ⟨k, by omega, ?_⟩
    rw [← ek]
    simp only [marks, stretch, List.mem_cons, List.not_mem_nil, or_false]
    ring_nf
    simp

/-- The odd factor multiplies the number of cycles. It need not be a square. -/
theorem multiply (q h : ℕ) (T : ℤ) (hc : Covers q T) :
    Covers (q*(2*h+1)) ((2*(h:ℤ)+1)*T-h) := by
  obtain ⟨R,hr⟩ := hc
  let w : ℤ := 2*(h:ℤ)+1
  have hw : 0 < w := by unfold w; omega
  let f : Fin (q*(2*h+1)) ≃ Fin q × Fin (2*h+1) := finProdFinEquiv.symm
  refine ⟨fun j => stretch w h (f j).2.val (R (f j).1), ?_⟩
  intro x hx hu
  have he : x < 12*(q:ℤ)*w := by
    unfold w
    push_cast at hu
    rw [mul_assoc]
    exact hu
  obtain ⟨j,hj⟩ := hr (x/w) (Int.ediv_nonneg hx (by omega)) ((Int.ediv_lt_iff_lt_mul hw).mpr he)
  obtain ⟨i,⟨hi,hb⟩,hm⟩ := copies _ _ w h _ (x%w) rfl (by omega) hj
    (Int.emod_nonneg _ (by omega)) (Int.emod_lt_of_pos _ hw)
  have eq : w*(x/w)+x%w = x := by rw [add_comm,Int.emod_add_mul_ediv]
  rw [eq] at hm
  have hw' : w = ((2*h+1:ℕ):ℤ) := by unfold w; push_cast; rfl
  refine ⟨f.symm (j,⟨i.toNat,by omega⟩),?_⟩
  simp only [Equiv.apply_symm_apply, Int.toNat_of_nonneg hi]
  exact hm

/-- At side 2k one may use any odd divisor of k² leaving at least four rows. -/
theorem scaled_minimum (k q h : ℕ) (a T : ℤ) (hq : 4 ≤ q)
    (size : k*k = q*(2*h+1)) (lo : 3*(q:ℤ)-9 ≤ T) (hi : T ≤ 3*(q:ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*T-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  exact multiply _ _ _ (labelings q T hq lo hi)

end NumberCube.Half
