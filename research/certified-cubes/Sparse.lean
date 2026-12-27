import Density

/- Sparse certificates for consecutive line sums. A line need only name
two contributing marks. A checked inverse and the total weight turn these
lower bounds into equalities, without enumerating the empty cells. -/
namespace NumberCube.Sparse
open Finset

structure Mark (n : ℕ) where
  x : Fin n
  y : Fin n
  z : Fin n
  w : ℕ

variable {n s : ℕ}

def dot (p : Mark n) (v : ℕ) : Box n := fun x y z =>
  if x = p.x then (if y = p.y then (if z = p.z then v else 0) else 0) else 0

def build (p : Fin s → Mark n) : Box n := fun x y z => ∑ i, dot (p i) (p i).w x y z

lemma mass (p : Mark n) (v : ℕ) : (∑ x, ∑ y, ∑ z, dot p v x y z) = v := by
  simp [dot]

lemma size (p : Fin s → Mark n) : support (build p) ≤ s := by
  have ub (x y z : Fin n) : live (build p x y z) ≤ ∑ i, dot (p i) 1 x y z := by
    by_cases hz : (∑ i, dot (p i) 1 x y z) = 0
    · have h := sum_eq_zero_iff_of_nonneg (s := univ)
        (f := fun i => dot (p i) 1 x y z) (fun _ _ => Nat.zero_le _)
      have he : build p x y z = 0 := by
        apply sum_eq_zero
        intro i hi
        have ht := h.mp hz i hi
        unfold dot at *
        split_ifs at * <;> simp_all
      simp [he,live]
    · unfold live
      split <;> omega
  apply le_trans (sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ => ub x y z)
  have hz (x y : Fin n) : (∑ z, ∑ i, dot (p i) 1 x y z) = ∑ i, ∑ z, dot (p i) 1 x y z :=
    sum_comm
  have hy (x : Fin n) : (∑ y, ∑ i, ∑ z, dot (p i) 1 x y z) =
      ∑ i, ∑ y, ∑ z, dot (p i) 1 x y z := sum_comm
  simp_rw [hz,hy]
  rw [sum_comm]
  simp [mass]

def pair (a b : Fin n) (v : ℕ) (l : Line n) : ℕ :=
  if l.2.1.val = a.val then (if l.2.2.val = b.val then v else 0) else 0

def hit (p : Mark n) (l : Line n) : ℕ :=
  if l.1.val = 0 then pair p.y p.z p.w l
  else if l.1.val = 1 then pair p.x p.z p.w l
  else pair p.x p.y p.w l

lemma read (p : Fin s → Mark n) (l : Line n) :
    line (build p) l = ∑ i, hit (p i) l := by
  unfold line build
  split_ifs with ha hb <;> rw [sum_comm] <;> apply sum_congr rfl <;> intro i _
  · simp [hit,ha,pair,dot,← Fin.ext_iff]
  · simp [hit,hb,pair,dot,← Fin.ext_iff]
  · have h0 : l.1.val ≠ 0 := fun h => ha (Fin.ext h)
    have h1 : l.1.val ≠ 1 := fun h => hb (Fin.ext h)
    simp [hit,h0,h1,pair,dot,← Fin.ext_iff]

lemma weight (p : Mark n) : (∑ l, hit p l) = 3*p.w := by
  simp [Line,Fintype.sum_prod_type,hit,pair,← Fin.ext_iff]

lemma total (p : Fin s → Mark n) : (∑ l, line (build p) l) = 3*∑ i, (p i).w := by
  simp_rw [read]
  rw [sum_comm,mul_sum]
  exact sum_congr rfl fun i _ => weight (p i)

def sample (p : Fin s → Mark n) (l : Line n) (i j : Fin s) : ℕ :=
  hit (p i) l + if i.val = j.val then 0 else hit (p j) l

lemma sample_le (p : Fin s → Mark n) (l : Line n) (i j : Fin s) :
    sample p l i j ≤ line (build p) l := by
  rw [read,sample]
  by_cases h : i = j
  · rw [if_pos (congrArg Fin.val h), add_zero]
    exact single_le_sum (f := fun a => hit (p a) l) (fun _ _ => Nat.zero_le _) (mem_univ i)
  · rw [if_neg (fun hh => h (Fin.ext hh)), ← sum_pair (f := fun a => hit (p a) l) h]
    exact sum_le_sum_of_subset (subset_univ _)

theorem exact_of_samples (p : Fin s → Mark n) (L : ℕ → Line n) (rank : Line n → ℕ)
    (a b : ℕ → Fin s)
    (hs : ∀ k : Fin (3*n^2), rank (L k) = k.val ∧ k.val ≤ sample p (L k) (a k) (b k))
    (ht : 3*(∑ i, (p i).w) = ∑ k : Fin (3*n^2), k.val) :
    Exact (build p) ∧ support (build p) ≤ s := by
  have hi : Function.Injective (fun k : Fin (3*n^2) => L k.val) := by
    intro x y h
    exact Fin.ext (((hs x).1.symm.trans (congrArg rank h)).trans (hs y).1)
  have hb : Function.Bijective (fun k : Fin (3*n^2) => L k.val) := by
    rw [Fintype.bijective_iff_injective_and_card]
    exact ⟨hi, by simp [Line,pow_two]⟩
  let e := Equiv.ofBijective _ hb
  have hle (k : Fin (3*n^2)) (_ : k ∈ univ) : k.val ≤ line (build p) (e k) :=
    (hs k).2.trans (sample_le p _ _ _)
  have he : (∑ k : Fin (3*n^2), k.val) = ∑ k, line (build p) (e k) := by
    rw [Equiv.sum_comp e (line (build p)),total,ht]
  exact ⟨⟨e,fun k => ((sum_eq_sum_iff_of_le hle).mp he k (mem_univ _)).symm⟩,size p⟩

end NumberCube.Sparse
