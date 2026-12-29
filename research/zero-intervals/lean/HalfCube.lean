import HalfLabels

namespace NumberCube.Half
open Finset Affine

/-- Order the six occupied positions as 100, 110, 010, 011, 001, 101. -/
def block (T : ℤ) (v : Row) : Free.Array3 ℤ 2 := fun x y z =>
  if x = 0 then
    if y = 0 then (if z = 0 then 0 else T+v.e)
    else (if z = 0 then T+v.c else T+v.d)
  else
    if y = 0 then (if z = 0 then T+v.a else T+v.f)
    else (if z = 0 then T+v.b else 0)

private lemma mass (T : ℤ) (v : Row) : Free.support (block T v) ≤ 6 := by
  simp [Free.support, Fin.sum_univ_two, block, Free.live]
  split_ifs <;> omega

private lemma local_read (T : ℤ) (v : Row) (x : ℤ) (h : x ∈ marks T v) :
    ∃ l, Free.line (block T v) l = T+x := by
  simp only [marks,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨(0,0,0), by simp [Free.line, block, Fin.sum_univ_two]⟩
  · exact ⟨(2,1,1), by simp [Free.line, block]⟩
  · exact ⟨(1,0,0), by simp [Free.line, block, Fin.sum_univ_two]⟩
  · exact ⟨(0,1,1), by simp [Free.line, block]⟩
  · exact ⟨(2,0,0), by simp [Free.line, block, Fin.sum_univ_two]⟩
  · exact ⟨(1,1,1), by simp [Free.line, block]⟩
  · exact ⟨(1,1,0), by simp [Free.line, block, Fin.sum_univ_two]; ring⟩
  · exact ⟨(0,1,0), by simp [Free.line, block, Fin.sum_univ_two]; ring⟩
  · exact ⟨(2,0,1), by simp [Free.line, block, Fin.sum_univ_two]; ring⟩
  · exact ⟨(1,0,1), by simp [Free.line, block, Fin.sum_univ_two]; ring⟩
  · exact ⟨(0,0,1), by simp [Free.line, block, Fin.sum_univ_two]; ring⟩
  · exact ⟨(2,1,0), by simp [Free.line, block, Fin.sum_univ_two]; ring⟩

variable {m : ℕ}

def board (e : Index m) (W : Fin m → Fin m → Free.Array3 ℤ 2) :
    Free.Array3 ℤ (m*2) := fun x y z =>
  if (e x).1 + (e y).1 = (e z).1 then
    W (e x).1 (e y).1 (e x).2 (e y).2 (e z).2
  else 0

private lemma unrollZ (e : Index m) (g : Fin (m*2) → ℤ) :
    ∑ a, g a = ∑ i : Fin m, ∑ b : Fin 2, g (e.symm (i,b)) := by
  rw [← Equiv.sum_comp e.symm g,Fintype.sum_prod_type]

private lemma global_read (e : Index m) (W : Fin m → Fin m → Free.Array3 ℤ 2)
    (i j : Fin m) (l : Line 2) :
    Free.line (board e W) (expand e i j l) = Free.line (W i j) l := by
  rcases l with ⟨a,b,c⟩
  fin_cases a
  · change (∑ x, board e W x (e.symm (j,b)) (e.symm (i+j,c))) = ∑ x, W i j x b c
    rw [unrollZ e]
    simp [board]
  · change (∑ y, board e W (e.symm (i,b)) y (e.symm (i+j,c))) = ∑ y, W i j b y c
    rw [unrollZ e]
    simp [board]
  · change (∑ z, board e W (e.symm (i,b)) (e.symm (j,c)) z) = ∑ z, W i j b c z
    rw [unrollZ e]
    simp [board]

private lemma budget (e : Index m) (W : Fin m → Fin m → Free.Array3 ℤ 2)
    (hw : ∀ i j, Free.support (W i j) ≤ 6) :
    Free.support (board e W) ≤ 6*m^2 := by
  have hz (i j : Fin m) (a b : Fin 2) :
      (∑ z, Free.live (board e W (e.symm (i,a)) (e.symm (j,b)) z)) =
        ∑ c, Free.live (W i j a b c) := by
    rw [unroll e]
    rw [sum_eq_single_of_mem (i+j) (mem_univ _) ?_]
    · simp [board,Free.live]
    · intro k _ hk
      simp [board,Ne.symm hk,Free.live]
  have hi (i : Fin m) :
      (∑ a : Fin 2, ∑ y, ∑ z, Free.live (board e W (e.symm (i,a)) y z)) ≤ m*6 := by
    simp_rw [unroll e (fun y => ∑ z, Free.live (board e W (e.symm (i,_)) y z))]
    rw [sum_comm]
    simp_rw [hz]
    change (∑ j : Fin m, Free.support (W i j)) ≤ m*6
    simpa using sum_le_sum (s := (univ : Finset (Fin m))) (fun j _ => hw i j)
  unfold Free.support
  rw [unroll e]
  refine le_trans (sum_le_sum (fun i _ => hi i)) ?_
  simp only [sum_const,card_univ,Fintype.card_fin,smul_eq_mul]
  exact le_of_eq (by ring)

/-- A Latin square of pair tiles gives a complete cube from any such labeling. -/
theorem assemble (k : ℕ) (T : ℤ) (h : Covers (k*k) T) :
    IsLeast (fixedSupport (k*2) T) (6*k^2) := by
  obtain ⟨R,hr⟩ := h
  let e : Index k := finProdFinEquiv.symm
  let σ : Tags k := finProdFinEquiv
  let W := fun i j => block T (R (σ (i,j)))
  let X := board e W
  have cover (x : ℤ) (hx : T ≤ x) (hy : x < T+3*((k*2:ℕ):ℤ)^2) :
      ∃ l, Free.line X l = x := by
    have size : 3*((k*2:ℕ):ℤ)^2 = 12*((k*k:ℕ):ℤ) := by push_cast; ring
    obtain ⟨p,hp⟩ := hr (x-T) (by omega) (by omega)
    obtain ⟨⟨i,j⟩,rfl⟩ := σ.surjective p
    obtain ⟨l,hl⟩ := local_read T _ _ hp
    refine ⟨expand e i j l, ?_⟩
    rw [show X = board e W from rfl, global_read]
    simpa [W] using hl
  have card : (Icc T (T+3*((k*2:ℕ):ℤ)^2-1)).card = (univ : Finset (Line (k*2))).card := by
    rw [Int.card_Icc,card_univ]
    simp only [Line, Fintype.card_prod, Fintype.card_fin]
    rw [show T + 3*((k*2:ℕ):ℤ)^2 - 1 + 1 - T = ((3*(k*2)*(k*2):ℕ):ℤ) by push_cast; ring]
    rw [Int.toNat_natCast]
    ring
  have eq : univ.image (Free.line X) = Icc T (T+3*((k*2:ℕ):ℤ)^2-1) := by
    symm
    refine eq_of_subset_of_card_le ?_ (card_image_le.trans_eq card.symm)
    intro x hx
    rw [mem_Icc] at hx
    obtain ⟨l,hl⟩ := cover x hx.1 (by omega)
    exact mem_image.mpr ⟨l, mem_univ _, hl⟩
  have distinct : Free.Distinct X := by
    apply Set.injOn_univ.mp
    rw [← coe_univ, ← card_image_iff, eq]
    exact card
  have lower (C : Free.Array3 ℤ (k*2)) (hc : Free.Distinct C) : 6*k^2 ≤ Free.support C := by
    have hh := Free.lower _ C hc
    rw [show 6*(k*2)^2 = 24*k^2 by ring] at hh
    omega
  refine ⟨⟨X, distinct, eq, le_antisymm (budget e W (fun i j => mass _ _)) (lower _ distinct)⟩, ?_⟩
  rintro s ⟨C,hc,_,rfl⟩
  exact lower C hc

/-- The ten reflected starts up to and including the half-support boundary. -/
theorem minimum (k : ℕ) (a : ℤ) (hk : 2 ≤ k)
    (lo : 3*(k:ℤ)^2-9 ≤ endStart (k*2) a) (hi : endStart (k*2) a ≤ 3*(k:ℤ)^2) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded]
  apply assemble
  have h : 4 ≤ k*k := Nat.mul_le_mul hk hk
  apply labelings _ _ h
  · simpa [pow_two] using lo
  · simpa [pow_two] using hi

end NumberCube.Half
