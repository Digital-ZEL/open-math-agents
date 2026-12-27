import Affine

/- Replace every mark in the cyclic Latin square with one tile. Each global
line reads a single local line. Reindexing the tiles is immaterial. -/
namespace NumberCube.Affine
open Finset
variable {m : ℕ} [NeZero m]

abbrev Index (m : ℕ) := Fin (m*2) ≃ (Fin m × Fin 2)
abbrev Tags (m : ℕ) := (Fin m × Fin m) ≃ Fin (m*m)

def tile (σ : Tags m) (i j : Fin m) := block (m*m-1) (σ (i,j)).val

omit [NeZero m] in
lemma tile_mass (σ : Tags m) (i j : Fin m) : support (tile σ i j) = 6 := by
  have h := (σ (i,j)).isLt
  exact mass _ _ (by omega)

def build (e : Index m) (σ : Tags m) : Box (m*2) := fun x y z =>
  if (e x).1+(e y).1=(e z).1 then
    tile σ (e x).1 (e y).1 (e x).2 (e y).2 (e z).2
  else 0

def expand (e : Index m) (i j : Fin m) (l : Line 2) : Line (m*2) :=
  (l.1, e.symm (if l.1=0 then j else i,l.2.1),
    e.symm (if l.1=2 then j else i+j,l.2.2))

omit [NeZero m] in
lemma unroll (e : Index m) (g : Fin (m*2) → ℕ) :
    ∑ a, g a = ∑ i : Fin m, ∑ b : Fin 2, g (e.symm (i,b)) := by
  rw [← Equiv.sum_comp e.symm g,Fintype.sum_prod_type]

omit [NeZero m] in
lemma read (e : Index m) (σ : Tags m) (i j : Fin m) (l : Line 2) :
    line (build e σ) (expand e i j l) = line (tile σ i j) l := by
  rcases l with ⟨a,b,c⟩
  fin_cases a
  · change (∑ x, build e σ x (e.symm (j,b)) (e.symm (i+j,c))) = ∑ x, tile σ i j x b c
    rw [unroll e]
    simp [build]
  · change (∑ y, build e σ (e.symm (i,b)) y (e.symm (i+j,c))) = ∑ y, tile σ i j b y c
    rw [unroll e]
    simp [build]
  · change (∑ z, build e σ (e.symm (i,b)) (e.symm (j,c)) z) = ∑ z, tile σ i j b c z
    rw [unroll e]
    simp [build]

lemma exact_sums (e : Index m) (σ : Tags m) : Exact (build e σ) := by
  apply of_cover
  intro k
  have hpos : 0 < m*m := Nat.mul_pos (NeZero.pos m) (NeZero.pos m)
  have hk := k.isLt
  have hmul : 3*(m*2)^2 = 12*(m*m) := by ring
  obtain ⟨r,hr,l,hl⟩ := interval (m*m-1) k.val (by omega)
  obtain ⟨⟨i,j⟩,h⟩ := σ.surjective ⟨r,by omega⟩
  refine ⟨expand e i j l, ?_⟩
  rw [read,tile,h]
  exact hl

omit [NeZero m] in
lemma support_size (e : Index m) (σ : Tags m) : support (build e σ) = 6*m^2 := by
  have hz (i j : Fin m) (a b : Fin 2) :
      (∑ z, live (build e σ (e.symm (i,a)) (e.symm (j,b)) z)) =
        ∑ c, live (tile σ i j a b c) := by
    rw [unroll e]
    rw [sum_eq_single_of_mem (i+j) (mem_univ _) ?_]
    · simp [build,live]
    · intro k _ hk
      simp [build,Ne.symm hk,live]
  have hi (i : Fin m) :
      (∑ a : Fin 2, ∑ y, ∑ z, live (build e σ (e.symm (i,a)) y z)) = m*6 := by
    simp_rw [unroll e (fun y => ∑ z, live (build e σ (e.symm (i,_)) y z))]
    rw [sum_comm]
    simp_rw [hz]
    change (∑ j : Fin m, support (tile σ i j)) = m*6
    simp [tile_mass]
  unfold support
  rw [unroll e]
  simp_rw [hi]
  simp only [sum_const,card_univ,Fintype.card_fin,smul_eq_mul]
  ring

/-- Every positive even order attains the lower bound with consecutive line
sums and natural entries. Even arbitrary distinct sums with signed entries
cannot use fewer nonzero cells. -/
theorem optimum (m : ℕ) (hm : 1 ≤ m) :
    (∃ C : Box (m*2), Exact C ∧ support C = 6*m^2) ∧
    (∀ C : Free.Array3 ℤ (m*2), Free.Distinct C → 6*m^2 ≤ Free.support C) := by
  have : NeZero m := ⟨by omega⟩
  let e : Index m := Fintype.equivOfCardEq (by simp)
  let σ : Tags m := Fintype.equivOfCardEq (by simp)
  refine ⟨⟨build e σ, exact_sums e σ, support_size e σ⟩,?_⟩
  intro C h
  have hl := Free.lower _ C h
  rw [show 6*(m*2)^2 = 24*m^2 by ring] at hl
  omega
end NumberCube.Affine
