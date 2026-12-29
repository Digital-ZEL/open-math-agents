import ResidueGap
import SharpFloor

namespace NumberCube.FiveCheck
open Finset OddEdge Sparse NeighborBounds
set_option maxHeartbeats 6000000
set_option maxRecDepth 8000

/-- The specified weight and overlap occur in an optimal 38-cell array. -/
def Realized (a : ℤ) (c : ℕ) (y : ℤ) : Prop :=
  ∃ (C : Free.Array3 ℤ 5) (p r : Point 5),
    Free.Distinct C ∧ univ.image (Free.line C) = Icc a (a+74) ∧ Free.support C = 38 ∧
    p ∈ supp C \ seen (supp C) ∧ r ∈ supp C \ seen (supp C) ∧ p ≠ r ∧
    (near C r ∩ near C p).card = c ∧ w C p = y ∧ IsLeast (fixedSupport 5 a) 38

def position (p : Point 5) := 25*p.1.val + 5*p.2.1.val + p.2.2.val

def cells (m : ℕ) := (univ : Finset (Point 5)).filter (fun p => field 1 m (position p) ≠ 0)

def Layout (m : ℕ) (p r : Point 5) : Prop :=
  (cells m).card = 38 ∧ p ∈ cells m \ seen (cells m) ∧ r ∈ cells m \ seen (cells m) ∧ p ≠ r

def cube (T : ℕ) : Free.Array3 ℤ 5 :=
  fun x y z => (field 8 T (position (x,y,z)) : ℤ) - 32

def entry (T : ℕ) (l : Line 5) (i : Fin 5) : ℕ :=
  let x := l.2.1
  let y := l.2.2
  field 8 T (if l.1 = 0 then position (i,x,y) else if l.1 = 1 then position (x,i,y) else position (x,y,i))

def fast (T : ℕ) (l : Line 5) : ℕ :=
  entry T l 0 + entry T l 1 + entry T l 2 + entry T l 3 + entry T l 4

lemma fast_eq (T : ℕ) (l : Line 5) : Free.line (cube T) l = (fast T l : ℤ)-160 := by
  by_cases hx : l.1 = 0
  · simp [Free.line,cube,fast,entry,hx,Fin.sum_univ_succ]
    ring
  by_cases hy : l.1 = 1
  · simp [Free.line,cube,fast,entry,hy,Fin.sum_univ_succ]
    ring
  simp [Free.line,cube,fast,entry,hx,hy,Fin.sum_univ_succ]
  ring

def around (T : ℕ) (p : Point 5) :=
  (F p).image (fun l => (fast T l : ℤ)-160-w (cube T) p)

lemma near_eq (T : ℕ) (p : Point 5) : near (cube T) p = around T p := by
  simp only [near,around,fast_eq]

def pick (R k : ℕ) : Line 5 :=
  let i := field 8 R k
  (Sparse.wrap 3 (i/25),Sparse.wrap 5 (i/5),Sparse.wrap 5 i)

def good (m : ℕ) (p r : Point 5) (a c : ℕ) (y : ℤ) (T R : ℕ) : Bool :=
  allBelow 7 125 (fun i => (field 8 T i == 32) == (field 1 m i == 0)) &&
  allBelow 7 75 (fun k => fast T (pick R k) == 160+a+k) &&
  decide (w (cube T) p = y) &&
  decide ((around T r ∩ around T p).card = c)

/-- The table only gives weights and a proposed line number for every target.
    Its claimed coverage follows from the decoded sums and equal cardinalities. -/
theorem verify {m : ℕ} {p r : Point 5} {a c : ℕ} {y : ℤ} {T R : ℕ}
    (h : Layout m p r) (hl : 38 ≤ correctedFloor 5 a)
    (ok : good m p r a c y T R = true) : Realized a c y := by
  simp only [good,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨mask,sums⟩,weight⟩,overlap⟩ := ok
  have S : supp (cube T) = cells m := by
    ext v
    have hpos : position v < 125 := by unfold position; omega
    have e := allBelow_ok mask (position v) hpos
    simp only [beq_iff_eq] at e
    unfold supp cells
    rw [mem_filter,mem_filter]
    have eq : (field 8 T (position v) = 32) ↔ (field 1 m (position v) = 0) := by
      apply Iff.of_eq
      simpa only [beq_iff_eq] using congrArg (fun b : Bool => b = true) e
    change (_ ∧ (field 8 T (position v) : ℤ) - 32 ≠ 0) ↔ _
    simp only [mem_univ,true_and,Ne,← eq]
    omega
  have s : Free.support (cube T) = 38 := by rw [← OddEdge.count,S]; exact h.1
  have cover : Icc (a:ℤ) (a+74) ⊆ univ.image (Free.line (cube T)) := by
    intro z hz
    obtain ⟨l,u⟩ := mem_Icc.mp hz
    have e := beq_iff_eq.mp (allBelow_ok sums (z-a).toNat (by omega))
    refine mem_image.mpr ⟨pick R (z-a).toNat,mem_univ _,?_⟩
    rw [fast_eq,e]
    omega
  have ic : (Icc (a:ℤ) (a+74)).card = 75 := by rw [Int.card_Icc]; omega
  have lc : (univ : Finset (Line 5)).card = 75 := by simp [Line]
  have hr : univ.image (Free.line (cube T)) = Icc (a:ℤ) (a+74) :=
    (eq_of_subset_of_card_le cover (card_image_le.trans (by omega))).symm
  have hi : Free.Distinct (cube T) := by
    apply Set.injOn_univ.mp
    rw [← coe_univ,← card_image_iff,hr,ic,lc]
  refine ⟨cube T,p,r,hi,hr,s,by rw [S]; exact h.2.1,by rw [S]; exact h.2.2.1,h.2.2.2,
    by rw [near_eq,near_eq]; exact overlap,weight,⟨cube T,hi,?_,s⟩,
    fun _ e => hl.trans (corrected_floor_lower (by decide : 3 ≤ 5) e)⟩
  rw [hr]
  congr 1
  ring

/-- One index for each nonzero weight in a closed interval that straddles zero. -/
def label (b i : ℕ) : ℤ := if i < b then (i:ℤ)-b else (i:ℤ)-b+1

def row (m : ℕ) (p r : Point 5) (a c b d : ℕ) (T R : ℕ → ℕ) : Bool :=
  allBelow 7 (b+d) (fun i => good m p r a c (label b i) (T i) (R i))

theorem covers {m : ℕ} {p r : Point 5} {a c b d : ℕ} {T R : ℕ → ℕ}
    (h : Layout m p r) (hl : 38 ≤ correctedFloor 5 a)
    (ok : row m p r a c b d T R = true) :
    ∀ y : ℤ, -(b:ℤ) ≤ y → y ≤ d → y ≠ 0 → Realized a c y := by
  intro y hy hy' ne
  let i := if y < 0 then (y+b).toNat else (y+b-1).toNat
  have hi : i < b+d := by unfold i; split <;> omega
  have eq : label b i = y := by unfold label i; split_ifs <;> omega
  rw [← eq]
  exact verify h hl (allBelow_ok ok i hi)

end NumberCube.FiveCheck
