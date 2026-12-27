import Distinct

/- Equality in the support bound forces every nonzero cell to be the
only nonzero on one of its lines. Its value then distinguishes the cell.
This applies at exact equality 4s+2=6n², without an interval hypothesis. -/
namespace NumberCube.Free.Rigid
open Finset
variable {n : ℕ} {A : Type*} [AddCommMonoid A] [DecidableEq A]

abbrev Point (n : ℕ) := Fin n × Fin n × Fin n
def atCell (C : Array3 A n) (p : Point n) := C p.1 p.2.1 p.2.2

def onLine (l : Line n) (t : Fin n) : Point n :=
  if l.1=0 then (t,l.2.1,l.2.2)
  else if l.1=1 then (l.2.1,t,l.2.2) else (l.2.1,l.2.2,t)

def cost (C : Array3 A n) (l : Line n) :=
  ∑ t : Fin n, pay (line C l) (atCell C (onLine l t))

def give (C : Array3 A n) (x y z : Fin n) :=
  pay (line C (0,y,z)) (C x y z) + pay (line C (1,x,z)) (C x y z) +
  pay (line C (2,x,y)) (C x y z)

lemma rewrite_cost (C : Array3 A n) :
    ∑ l, cost C l = ∑ x, ∑ y, ∑ z, give C x y z := by
  simp only [Line,Fintype.sum_prod_type,Fin.sum_univ_three,give,sum_add_distrib]
  congr 1
  · congr 1
    · rw [sum_comm (f := fun x y => ∑ z, pay (line C (0,y,z)) (C x y z))]
      apply sum_congr rfl
      intro y _
      rw [sum_comm (f := fun x z => pay (line C (0,y,z)) (C x y z))]
      rfl
    · apply sum_congr rfl
      intro x _
      rw [sum_comm (f := fun y z => pay (line C (1,x,z)) (C x y z))]
      rfl

lemma each (C : Array3 A n) (l : Line n) : 2 * live (line C l) ≤ cost C l := by
  rcases l with ⟨a,b,c⟩
  fin_cases a
  · exact funded (fun t => C t b c)
  · exact funded (fun t => C b t c)
  · exact funded (C b c)

lemma tight (C : Array3 A n) (he : Distinct C) (h : 4*support C+2 = 6*n^2) :
    (∀ l, cost C l = 2*live (line C l)) ∧
    ∀ x y z, give C x y z = 4*live (C x y z) := by
  have lo := income he
  have mid := sum_le_sum (s := univ) (fun l _ => each C l)
  have up : (∑ l, cost C l) ≤ 4*support C := by
    rw [rewrite_cost]
    simp only [support,mul_sum]
    exact sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ => budget he x y z
  constructor
  · have eq : (∑ l, 2*live (line C l)) = ∑ l, cost C l := by omega
    exact fun l => ((sum_eq_sum_iff_of_le (fun l _ => each C l)).mp eq l (mem_univ _)).symm
  · have eq : (∑ l, cost C l) = 4*support C := by omega
    rw [rewrite_cost] at eq
    simp only [support,mul_sum] at eq
    intro x y z
    have ex := (sum_eq_sum_iff_of_le (fun a _ => sum_le_sum fun b _ =>
      sum_le_sum fun c _ => budget he a b c)).mp eq x (mem_univ _)
    have ey := (sum_eq_sum_iff_of_le (fun b _ =>
      sum_le_sum fun c _ => budget he x b c)).mp ex y (mem_univ _)
    exact (sum_eq_sum_iff_of_le (fun c _ => budget he x y c)).mp ey z (mem_univ _)

lemma hit (C : Array3 A n) (he : Distinct C) (h : 4*support C+2 = 6*n^2)
    (p : Point n) (hp : atCell C p ≠ 0) :
    ∃ l t, onLine l t = p ∧ line C l = atCell C p := by
  rcases p with ⟨x,y,z⟩
  change C x y z ≠ 0 at hp
  by_cases hx : C x y z = line C (0,y,z)
  · exact ⟨(0,y,z),x,rfl,hx.symm⟩
  by_cases hy : C x y z = line C (1,x,z)
  · exact ⟨(1,x,z),y,rfl,hy.symm⟩
  by_cases hz : C x y z = line C (2,x,y)
  · exact ⟨(2,x,y),z,rfl,hz.symm⟩
  have e := (tight C he h).2 x y z
  simp [give,pay,hp,hx,hy,hz,live] at e

lemma alone (C : Array3 A n) (he : Distinct C) (h : 4*support C+2 = 6*n^2)
    (l : Line n) (t : Fin n) (hp : atCell C (onLine l t) ≠ 0)
    (eq : line C l = atCell C (onLine l t)) :
    ∀ j, j ≠ t → atCell C (onLine l j) = 0 := by
  intro j hj
  by_contra hj'
  let w := fun i => pay (line C l) (atCell C (onLine l i))
  have b : (∑ i ∈ ({t,j} : Finset (Fin n)), w i) ≤ cost C l :=
    sum_le_sum_of_subset (subset_univ _)
  rw [sum_pair (Ne.symm hj), (tight C he h).1 l] at b
  have hw : w t = 2 := by simp [w,pay,hp,eq]
  have hv : 1 ≤ w j := by unfold w pay; split_ifs <;> omega
  rw [eq,live,if_neg hp] at b
  omega

theorem rigidity (C : Array3 A n) (he : Distinct C) (h : 4*support C+2 = 6*n^2) :
    (∀ p : Point n, atCell C p ≠ 0 → ∃ l t, onLine l t = p ∧ line C l = atCell C p ∧
      ∀ j, j ≠ t → atCell C (onLine l j) = 0) ∧
    (∀ p q : Point n, atCell C p ≠ 0 → atCell C p = atCell C q → p=q) := by
  constructor
  · intro p hp
    obtain ⟨l,t,rfl,e⟩ := hit C he h p hp
    exact ⟨l,t,rfl,e,alone C he h l t hp e⟩
  · intro p q hp eq
    have hq : atCell C q ≠ 0 := by rwa [← eq]
    obtain ⟨l,t,rfl,e⟩ := hit C he h p hp
    obtain ⟨r,u,rfl,g⟩ := hit C he h q hq
    have er := he (e.trans (eq.trans g.symm))
    subst r
    by_cases ht : u=t
    · rw [ht]
    exact False.elim (hq (alone C he h l t hp e u ht))

theorem nonnegative (C : Array3 ℤ n) (he : Distinct C) (h : 4*support C+2 = 6*n^2)
    (hs : ∀ l, 0 ≤ line C l) (x y z : Fin n) : 0 ≤ C x y z := by
  by_cases e : C x y z = 0
  · exact le_of_eq e.symm
  obtain ⟨l,t,_,eq⟩ := hit C he h (x,y,z) e
  exact (hs l).trans_eq eq

end NumberCube.Free.Rigid
