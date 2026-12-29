import Std

namespace NumberCube.TwoRows

/-- The two fixed cycles occupy positions 0 to 21 and 22 to 36. -/
def fixed (u v : Int) : Nat → Int
  | 0 => 8 + 0*u + 1*v
  | 1 => 63 + 9*u + 10*v
  | 2 => 9 + 0*u + 1*v
  | 3 => 34 + 5*u + 5*v
  | 4 => 16 + 2*u + 3*v
  | 5 => 41 + 5*u + 6*v
  | 6 => 36 + 5*u + 5*v
  | 7 => 40 + 5*u + 6*v
  | 8 => 30 + 4*u + 5*v
  | 9 => 28 + 4*u + 4*v
  | 10 => 26 + 3*u + 4*v
  | 11 => 21 + 3*u + 3*v
  | 12 => 18 + 2*u + 3*v
  | 13 => 62 + 8*u + 10*v
  | 14 => 13 + 2*u + 1*v
  | 15 => 61 + 8*u + 10*v
  | 16 => 17 + 2*u + 3*v
  | 17 => 29 + 4*u + 4*v
  | 18 => 44 + 6*u + 7*v
  | 19 => 20 + 3*u + 3*v
  | 20 => 32 + 4*u + 5*v
  | 21 => 19 + 3*u + 3*v
  | 22 => 14 + 2*u + 3*v
  | 23 => 35 + 5*u + 5*v
  | 24 => 31 + 4*u + 5*v
  | 25 => 22 + 3*u + 3*v
  | 26 => 45 + 6*u + 7*v
  | 27 => 24 + 3*u + 4*v
  | 28 => 55 + 7*u + 9*v
  | 29 => 10 + 2*u + 1*v
  | 30 => 25 + 3*u + 4*v
  | 31 => 56 + 7*u + 9*v
  | 32 => 12 + 2*u + 1*v
  | 33 => 48 + 6*u + 8*v
  | 34 => 11 + 2*u + 1*v
  | 35 => 15 + 2*u + 3*v
  | 36 => 23 + 3*u + 3*v
  | _ => 0

def successor (i : Nat) : Nat := if i = 21 then 0 else if i = 36 then 22 else i+1

def row (a b c d e f x : Int) : Prop :=
  x = a ∨ x = b ∨ x = c ∨ x = d ∨ x = e ∨ x = f ∨
  x = a+b ∨ x = b+c ∨ x = c+d ∨ x = d+e ∨ x = e+f ∨ x = f+a

def rowA (u v i x : Int) : Prop :=
  let d := 8 + 2*u + v - 2*i
  row d (19+2*u+3*v+i) (63+8*u+10*v+i) (d+1) (34+4*u+5*v+i) (49+6*u+8*v+i) x

def rowB (u v i x : Int) : Prop :=
  let d := 12 + 2*u + 3*v - 2*i
  row d (24+3*u+3*v+i) (55+7*u+8*v+i) (d+1) (30+4*u+4*v+i) (48+6*u+7*v+i) x

/-- The inserted cell has value 7+v. It changes precisely two edge marks. -/
def Hit (u v x : Int) : Prop :=
  x = 7+v ∨
  (∃ i : Nat, i < 37 ∧ (x = fixed u v i ∨
    x = fixed u v i + fixed u v (successor i) + (if i = 29 ∨ i = 34 then 7+v else 0))) ∨
  (∃ i : Int, 0 ≤ i ∧ i < u ∧ rowA u v i x) ∨
  (∃ i : Int, 0 ≤ i ∧ i < v ∧ rowB u v i x)

private def Block (u v a b : Int) : Prop := ∀ x : Int, a ≤ x → x < b → Hit u v x

private theorem join {u v a b c : Int} (l : Block u v a b) (r : Block u v b c) :
    Block u v a c := by
  intro x lo hi
  by_cases h : x < b
  · exact l x lo h
  · exact r x (by omega) hi

private theorem step0 (u v : Int) :
    Block u v (7 + 0*u + 1*v) (8 + 0*u + 1*v) := by
  intro x lo hi
  exact Or.inl (by omega)

private theorem step1 (u v : Int) :
    Block u v (8 + 0*u + 1*v) (9 + 0*u + 1*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨0, by decide, Or.inl ?_⟩)
  change x = 8 + 0*u + 1*v
  omega

private theorem step2 (u v : Int) :
    Block u v (9 + 0*u + 1*v) (10 + 0*u + 1*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨2, by decide, Or.inl ?_⟩)
  change x = 9 + 0*u + 1*v
  omega

private theorem step3 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (10 + 0*u + 1*v) (10 + 2*u + 1*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨u - 1 - (x - (10 + 0*u + 1*v)) / 2, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

private theorem step4 (u v : Int) :
    Block u v (10 + 2*u + 1*v) (11 + 2*u + 1*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨29, by decide, Or.inl ?_⟩)
  change x = 10 + 2*u + 1*v
  omega

private theorem step5 (u v : Int) :
    Block u v (11 + 2*u + 1*v) (12 + 2*u + 1*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨34, by decide, Or.inl ?_⟩)
  change x = 11 + 2*u + 1*v
  omega

private theorem step6 (u v : Int) :
    Block u v (12 + 2*u + 1*v) (13 + 2*u + 1*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨32, by decide, Or.inl ?_⟩)
  change x = 12 + 2*u + 1*v
  omega

private theorem step7 (u v : Int) :
    Block u v (13 + 2*u + 1*v) (14 + 2*u + 1*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨14, by decide, Or.inl ?_⟩)
  change x = 13 + 2*u + 1*v
  omega

private theorem step8 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (14 + 2*u + 1*v) (14 + 2*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨v - 1 - (x - (14 + 2*u + 1*v)) / 2, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step9 (u v : Int) :
    Block u v (14 + 2*u + 3*v) (15 + 2*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨22, by decide, Or.inl ?_⟩)
  change x = 14 + 2*u + 3*v
  omega

private theorem step10 (u v : Int) :
    Block u v (15 + 2*u + 3*v) (16 + 2*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨35, by decide, Or.inl ?_⟩)
  change x = 15 + 2*u + 3*v
  omega

private theorem step11 (u v : Int) :
    Block u v (16 + 2*u + 3*v) (17 + 2*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨4, by decide, Or.inl ?_⟩)
  change x = 16 + 2*u + 3*v
  omega

private theorem step12 (u v : Int) :
    Block u v (17 + 2*u + 3*v) (18 + 2*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨16, by decide, Or.inl ?_⟩)
  change x = 17 + 2*u + 3*v
  omega

private theorem step13 (u v : Int) :
    Block u v (18 + 2*u + 3*v) (19 + 2*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨12, by decide, Or.inl ?_⟩)
  change x = 18 + 2*u + 3*v
  omega

private theorem step14 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (19 + 2*u + 3*v) (19 + 3*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨(x - (19 + 2*u + 3*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

private theorem step15 (u v : Int) :
    Block u v (19 + 3*u + 3*v) (20 + 3*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨21, by decide, Or.inl ?_⟩)
  change x = 19 + 3*u + 3*v
  omega

private theorem step16 (u v : Int) :
    Block u v (20 + 3*u + 3*v) (21 + 3*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨19, by decide, Or.inl ?_⟩)
  change x = 20 + 3*u + 3*v
  omega

private theorem step17 (u v : Int) :
    Block u v (21 + 3*u + 3*v) (22 + 3*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨11, by decide, Or.inl ?_⟩)
  change x = 21 + 3*u + 3*v
  omega

private theorem step18 (u v : Int) :
    Block u v (22 + 3*u + 3*v) (23 + 3*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨25, by decide, Or.inl ?_⟩)
  change x = 22 + 3*u + 3*v
  omega

private theorem step19 (u v : Int) :
    Block u v (23 + 3*u + 3*v) (24 + 3*u + 3*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨36, by decide, Or.inl ?_⟩)
  change x = 23 + 3*u + 3*v
  omega

private theorem step20 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (24 + 3*u + 3*v) (24 + 3*u + 4*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨(x - (24 + 3*u + 3*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step21 (u v : Int) :
    Block u v (24 + 3*u + 4*v) (25 + 3*u + 4*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨27, by decide, Or.inl ?_⟩)
  change x = 24 + 3*u + 4*v
  omega

private theorem step22 (u v : Int) :
    Block u v (25 + 3*u + 4*v) (26 + 3*u + 4*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨30, by decide, Or.inl ?_⟩)
  change x = 25 + 3*u + 4*v
  omega

private theorem step23 (u v : Int) :
    Block u v (26 + 3*u + 4*v) (27 + 3*u + 4*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨10, by decide, Or.inl ?_⟩)
  change x = 26 + 3*u + 4*v
  omega

private theorem step24 (u v : Int) :
    Block u v (27 + 3*u + 4*v) (28 + 3*u + 4*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨21, by decide, Or.inr ?_⟩)
  change x = (19 + 3*u + 3*v) + (8 + 0*u + 1*v) + 0
  omega

private theorem step25 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (28 + 3*u + 4*v) (28 + 4*u + 4*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨u - 1 - (x - (28 + 3*u + 4*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

private theorem step26 (u v : Int) :
    Block u v (28 + 4*u + 4*v) (29 + 4*u + 4*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨9, by decide, Or.inl ?_⟩)
  change x = 28 + 4*u + 4*v
  omega

private theorem step27 (u v : Int) :
    Block u v (29 + 4*u + 4*v) (30 + 4*u + 4*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨17, by decide, Or.inl ?_⟩)
  change x = 29 + 4*u + 4*v
  omega

private theorem step28 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (30 + 4*u + 4*v) (30 + 4*u + 5*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨(x - (30 + 4*u + 4*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step29 (u v : Int) :
    Block u v (30 + 4*u + 5*v) (31 + 4*u + 5*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨8, by decide, Or.inl ?_⟩)
  change x = 30 + 4*u + 5*v
  omega

private theorem step30 (u v : Int) :
    Block u v (31 + 4*u + 5*v) (32 + 4*u + 5*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨24, by decide, Or.inl ?_⟩)
  change x = 31 + 4*u + 5*v
  omega

private theorem step31 (u v : Int) :
    Block u v (32 + 4*u + 5*v) (33 + 4*u + 5*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨20, by decide, Or.inl ?_⟩)
  change x = 32 + 4*u + 5*v
  omega

private theorem step32 (u v : Int) :
    Block u v (33 + 4*u + 5*v) (34 + 4*u + 5*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨34, by decide, Or.inr ?_⟩)
  change x = (11 + 2*u + 1*v) + (15 + 2*u + 3*v) + (7+v)
  omega

private theorem step33 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (34 + 4*u + 5*v) (34 + 5*u + 5*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨(x - (34 + 4*u + 5*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

private theorem step34 (u v : Int) :
    Block u v (34 + 5*u + 5*v) (35 + 5*u + 5*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨3, by decide, Or.inl ?_⟩)
  change x = 34 + 5*u + 5*v
  omega

private theorem step35 (u v : Int) :
    Block u v (35 + 5*u + 5*v) (36 + 5*u + 5*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨23, by decide, Or.inl ?_⟩)
  change x = 35 + 5*u + 5*v
  omega

private theorem step36 (u v : Int) :
    Block u v (36 + 5*u + 5*v) (37 + 5*u + 5*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨6, by decide, Or.inl ?_⟩)
  change x = 36 + 5*u + 5*v
  omega

private theorem step37 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (37 + 5*u + 5*v) (37 + 5*u + 6*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨v - 1 - (x - (37 + 5*u + 5*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step38 (u v : Int) :
    Block u v (37 + 5*u + 6*v) (38 + 5*u + 6*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨36, by decide, Or.inr ?_⟩)
  change x = (23 + 3*u + 3*v) + (14 + 2*u + 3*v) + 0
  omega

private theorem step39 (u v : Int) :
    Block u v (38 + 5*u + 6*v) (39 + 5*u + 6*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨35, by decide, Or.inr ?_⟩)
  change x = (15 + 2*u + 3*v) + (23 + 3*u + 3*v) + 0
  omega

private theorem step40 (u v : Int) :
    Block u v (39 + 5*u + 6*v) (40 + 5*u + 6*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨11, by decide, Or.inr ?_⟩)
  change x = (21 + 3*u + 3*v) + (18 + 2*u + 3*v) + 0
  omega

private theorem step41 (u v : Int) :
    Block u v (40 + 5*u + 6*v) (41 + 5*u + 6*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨7, by decide, Or.inl ?_⟩)
  change x = 40 + 5*u + 6*v
  omega

private theorem step42 (u v : Int) :
    Block u v (41 + 5*u + 6*v) (42 + 5*u + 6*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨5, by decide, Or.inl ?_⟩)
  change x = 41 + 5*u + 6*v
  omega

private theorem step43 (u v : Int) :
    Block u v (42 + 5*u + 6*v) (43 + 5*u + 6*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨29, by decide, Or.inr ?_⟩)
  change x = (10 + 2*u + 1*v) + (25 + 3*u + 4*v) + (7+v)
  omega

private theorem step44 (u v : Int) :
    Block u v (43 + 5*u + 6*v) (44 + 5*u + 6*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨2, by decide, Or.inr ?_⟩)
  change x = (9 + 0*u + 1*v) + (34 + 5*u + 5*v) + 0
  omega

private theorem step45 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (44 + 5*u + 6*v) (44 + 6*u + 6*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨u - 1 - (x - (44 + 5*u + 6*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

private theorem step46 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (44 + 6*u + 6*v) (44 + 6*u + 7*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨v - 1 - (x - (44 + 6*u + 6*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step47 (u v : Int) :
    Block u v (44 + 6*u + 7*v) (45 + 6*u + 7*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨18, by decide, Or.inl ?_⟩)
  change x = 44 + 6*u + 7*v
  omega

private theorem step48 (u v : Int) :
    Block u v (45 + 6*u + 7*v) (46 + 6*u + 7*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨26, by decide, Or.inl ?_⟩)
  change x = 45 + 6*u + 7*v
  omega

private theorem step49 (u v : Int) :
    Block u v (46 + 6*u + 7*v) (47 + 6*u + 7*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨16, by decide, Or.inr ?_⟩)
  change x = (17 + 2*u + 3*v) + (29 + 4*u + 4*v) + 0
  omega

private theorem step50 (u v : Int) :
    Block u v (47 + 6*u + 7*v) (48 + 6*u + 7*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨10, by decide, Or.inr ?_⟩)
  change x = (26 + 3*u + 4*v) + (21 + 3*u + 3*v) + 0
  omega

private theorem step51 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (48 + 6*u + 7*v) (48 + 6*u + 8*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨(x - (48 + 6*u + 7*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step52 (u v : Int) :
    Block u v (48 + 6*u + 8*v) (49 + 6*u + 8*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨33, by decide, Or.inl ?_⟩)
  change x = 48 + 6*u + 8*v
  omega

private theorem step53 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (49 + 6*u + 8*v) (49 + 7*u + 8*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨(x - (49 + 6*u + 8*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

private theorem step54 (u v : Int) :
    Block u v (49 + 7*u + 8*v) (50 + 7*u + 8*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨22, by decide, Or.inr ?_⟩)
  change x = (14 + 2*u + 3*v) + (35 + 5*u + 5*v) + 0
  omega

private theorem step55 (u v : Int) :
    Block u v (50 + 7*u + 8*v) (51 + 7*u + 8*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨3, by decide, Or.inr ?_⟩)
  change x = (34 + 5*u + 5*v) + (16 + 2*u + 3*v) + 0
  omega

private theorem step56 (u v : Int) :
    Block u v (51 + 7*u + 8*v) (52 + 7*u + 8*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨20, by decide, Or.inr ?_⟩)
  change x = (32 + 4*u + 5*v) + (19 + 3*u + 3*v) + 0
  omega

private theorem step57 (u v : Int) :
    Block u v (52 + 7*u + 8*v) (53 + 7*u + 8*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨19, by decide, Or.inr ?_⟩)
  change x = (20 + 3*u + 3*v) + (32 + 4*u + 5*v) + 0
  omega

private theorem step58 (u v : Int) :
    Block u v (53 + 7*u + 8*v) (54 + 7*u + 8*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨24, by decide, Or.inr ?_⟩)
  change x = (31 + 4*u + 5*v) + (22 + 3*u + 3*v) + 0
  omega

private theorem step59 (u v : Int) :
    Block u v (54 + 7*u + 8*v) (55 + 7*u + 8*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨9, by decide, Or.inr ?_⟩)
  change x = (28 + 4*u + 4*v) + (26 + 3*u + 4*v) + 0
  omega

private theorem step60 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (55 + 7*u + 8*v) (55 + 7*u + 9*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨(x - (55 + 7*u + 8*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step61 (u v : Int) :
    Block u v (55 + 7*u + 9*v) (56 + 7*u + 9*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨28, by decide, Or.inl ?_⟩)
  change x = 55 + 7*u + 9*v
  omega

private theorem step62 (u v : Int) :
    Block u v (56 + 7*u + 9*v) (57 + 7*u + 9*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨31, by decide, Or.inl ?_⟩)
  change x = 56 + 7*u + 9*v
  omega

private theorem step63 (u v : Int) :
    Block u v (57 + 7*u + 9*v) (58 + 7*u + 9*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨4, by decide, Or.inr ?_⟩)
  change x = (16 + 2*u + 3*v) + (41 + 5*u + 6*v) + 0
  omega

private theorem step64 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (58 + 7*u + 9*v) (58 + 8*u + 9*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨u - 1 - (x - (58 + 7*u + 9*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

private theorem step65 (u v : Int) :
    Block u v (58 + 8*u + 9*v) (59 + 8*u + 9*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨8, by decide, Or.inr ?_⟩)
  change x = (30 + 4*u + 5*v) + (28 + 4*u + 4*v) + 0
  omega

private theorem step66 (u v : Int) :
    Block u v (59 + 8*u + 9*v) (60 + 8*u + 9*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨33, by decide, Or.inr ?_⟩)
  change x = (48 + 6*u + 8*v) + (11 + 2*u + 1*v) + 0
  omega

private theorem step67 (u v : Int) :
    Block u v (60 + 8*u + 9*v) (61 + 8*u + 9*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨32, by decide, Or.inr ?_⟩)
  change x = (12 + 2*u + 1*v) + (48 + 6*u + 8*v) + 0
  omega

private theorem step68 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (61 + 8*u + 9*v) (61 + 8*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨v - 1 - (x - (61 + 8*u + 9*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step69 (u v : Int) :
    Block u v (61 + 8*u + 10*v) (62 + 8*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨15, by decide, Or.inl ?_⟩)
  change x = 61 + 8*u + 10*v
  omega

private theorem step70 (u v : Int) :
    Block u v (62 + 8*u + 10*v) (63 + 8*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨13, by decide, Or.inl ?_⟩)
  change x = 62 + 8*u + 10*v
  omega

private theorem step71 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (63 + 8*u + 10*v) (63 + 9*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨(x - (63 + 8*u + 10*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

private theorem step72 (u v : Int) :
    Block u v (63 + 9*u + 10*v) (64 + 9*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨1, by decide, Or.inl ?_⟩)
  change x = 63 + 9*u + 10*v
  omega

private theorem step73 (u v : Int) :
    Block u v (64 + 9*u + 10*v) (65 + 9*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨18, by decide, Or.inr ?_⟩)
  change x = (44 + 6*u + 7*v) + (20 + 3*u + 3*v) + 0
  omega

private theorem step74 (u v : Int) :
    Block u v (65 + 9*u + 10*v) (66 + 9*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨28, by decide, Or.inr ?_⟩)
  change x = (55 + 7*u + 9*v) + (10 + 2*u + 1*v) + 0
  omega

private theorem step75 (u v : Int) :
    Block u v (66 + 9*u + 10*v) (67 + 9*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨23, by decide, Or.inr ?_⟩)
  change x = (35 + 5*u + 5*v) + (31 + 4*u + 5*v) + 0
  omega

private theorem step76 (u v : Int) :
    Block u v (67 + 9*u + 10*v) (68 + 9*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨25, by decide, Or.inr ?_⟩)
  change x = (22 + 3*u + 3*v) + (45 + 6*u + 7*v) + 0
  omega

private theorem step77 (u v : Int) :
    Block u v (68 + 9*u + 10*v) (69 + 9*u + 10*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨31, by decide, Or.inr ?_⟩)
  change x = (56 + 7*u + 9*v) + (12 + 2*u + 1*v) + 0
  omega

private theorem step78 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (69 + 9*u + 10*v) (69 + 9*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨v - 1 - (x - (69 + 9*u + 10*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step79 (u v : Int) :
    Block u v (69 + 9*u + 11*v) (70 + 9*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨26, by decide, Or.inr ?_⟩)
  change x = (45 + 6*u + 7*v) + (24 + 3*u + 4*v) + 0
  omega

private theorem step80 (u v : Int) :
    Block u v (70 + 9*u + 11*v) (71 + 9*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨7, by decide, Or.inr ?_⟩)
  change x = (40 + 5*u + 6*v) + (30 + 4*u + 5*v) + 0
  omega

private theorem step81 (u v : Int) :
    Block u v (71 + 9*u + 11*v) (72 + 9*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨0, by decide, Or.inr ?_⟩)
  change x = (8 + 0*u + 1*v) + (63 + 9*u + 10*v) + 0
  omega

private theorem step82 (u v : Int) :
    Block u v (72 + 9*u + 11*v) (73 + 9*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨1, by decide, Or.inr ?_⟩)
  change x = (63 + 9*u + 10*v) + (9 + 0*u + 1*v) + 0
  omega

private theorem step83 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (73 + 9*u + 11*v) (73 + 10*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨u - 1 - (x - (73 + 9*u + 11*v)) / 1, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

private theorem step84 (u v : Int) :
    Block u v (73 + 10*u + 11*v) (74 + 10*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨17, by decide, Or.inr ?_⟩)
  change x = (29 + 4*u + 4*v) + (44 + 6*u + 7*v) + 0
  omega

private theorem step85 (u v : Int) :
    Block u v (74 + 10*u + 11*v) (75 + 10*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨14, by decide, Or.inr ?_⟩)
  change x = (13 + 2*u + 1*v) + (61 + 8*u + 10*v) + 0
  omega

private theorem step86 (u v : Int) :
    Block u v (75 + 10*u + 11*v) (76 + 10*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨13, by decide, Or.inr ?_⟩)
  change x = (62 + 8*u + 10*v) + (13 + 2*u + 1*v) + 0
  omega

private theorem step87 (u v : Int) :
    Block u v (76 + 10*u + 11*v) (77 + 10*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨6, by decide, Or.inr ?_⟩)
  change x = (36 + 5*u + 5*v) + (40 + 5*u + 6*v) + 0
  omega

private theorem step88 (u v : Int) :
    Block u v (77 + 10*u + 11*v) (78 + 10*u + 11*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨5, by decide, Or.inr ?_⟩)
  change x = (41 + 5*u + 6*v) + (36 + 5*u + 5*v) + 0
  omega

private theorem step89 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (78 + 10*u + 11*v) (78 + 10*u + 13*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inr ⟨(x - (78 + 10*u + 11*v)) / 2, by omega, by omega, ?_⟩))
  unfold rowB
  dsimp only [row]
  omega

private theorem step90 (u v : Int) :
    Block u v (78 + 10*u + 13*v) (79 + 10*u + 13*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨15, by decide, Or.inr ?_⟩)
  change x = (61 + 8*u + 10*v) + (17 + 2*u + 3*v) + 0
  omega

private theorem step91 (u v : Int) :
    Block u v (79 + 10*u + 13*v) (80 + 10*u + 13*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨27, by decide, Or.inr ?_⟩)
  change x = (24 + 3*u + 4*v) + (55 + 7*u + 9*v) + 0
  omega

private theorem step92 (u v : Int) :
    Block u v (80 + 10*u + 13*v) (81 + 10*u + 13*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨12, by decide, Or.inr ?_⟩)
  change x = (18 + 2*u + 3*v) + (62 + 8*u + 10*v) + 0
  omega

private theorem step93 (u v : Int) :
    Block u v (81 + 10*u + 13*v) (82 + 10*u + 13*v) := by
  intro x lo hi
  refine Or.inr (Or.inl ⟨30, by decide, Or.inr ?_⟩)
  change x = (25 + 3*u + 4*v) + (56 + 7*u + 9*v) + 0
  omega

private theorem step94 (u v : Int) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Block u v (82 + 10*u + 13*v) (82 + 12*u + 13*v) := by
  intro x lo hi
  refine Or.inr (Or.inr (Or.inl ⟨(x - (82 + 10*u + 13*v)) / 2, by omega, by omega, ?_⟩))
  unfold rowA
  dsimp only [row]
  omega

/-- Coverage holds for every independent choice of the two nonnegative row counts. -/
theorem coverage (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) (x : Int)
    (lo : 7+v ≤ x) (hi : x ≤ 81+12*u+13*v) : Hit u v x := by
  have allMarks : Block u v (7+0*u+1*v) (82+12*u+13*v) :=
    (join (join (join (join (join (join (join (step0 u v) (step1 u v))
      (join (step2 u v) (step3 u v hu hv)))
      (join (join (step4 u v) (step5 u v))
      (join (step6 u v) (step7 u v))))
      (join (join (join (step8 u v hu hv) (step9 u v))
      (join (step10 u v) (step11 u v)))
      (join (join (step12 u v) (step13 u v))
      (join (step14 u v hu hv) (step15 u v)))))
      (join (join (join (join (step16 u v) (step17 u v))
      (join (step18 u v) (step19 u v)))
      (join (join (step20 u v hu hv) (step21 u v))
      (join (step22 u v) (step23 u v))))
      (join (join (join (step24 u v) (step25 u v hu hv))
      (join (step26 u v) (step27 u v)))
      (join (join (step28 u v hu hv) (step29 u v))
      (join (step30 u v) (step31 u v))))))
      (join (join (join (join (join (step32 u v) (step33 u v hu hv))
      (join (step34 u v) (step35 u v)))
      (join (join (step36 u v) (step37 u v hu hv))
      (join (step38 u v) (step39 u v))))
      (join (join (join (step40 u v) (step41 u v))
      (join (step42 u v) (step43 u v)))
      (join (join (step44 u v) (step45 u v hu hv))
      (join (step46 u v hu hv) (step47 u v)))))
      (join (join (join (join (step48 u v) (step49 u v))
      (join (step50 u v) (step51 u v hu hv)))
      (join (join (step52 u v) (step53 u v hu hv))
      (join (step54 u v) (step55 u v))))
      (join (join (join (step56 u v) (step57 u v))
      (join (step58 u v) (step59 u v)))
      (join (join (step60 u v hu hv) (step61 u v))
      (join (step62 u v) (step63 u v)))))))
      (join (join (join (join (join (step64 u v hu hv) (step65 u v))
      (join (step66 u v) (step67 u v)))
      (join (join (step68 u v hu hv) (step69 u v))
      (join (step70 u v) (step71 u v hu hv))))
      (join (join (join (step72 u v) (step73 u v))
      (join (step74 u v) (step75 u v)))
      (join (join (step76 u v) (step77 u v))
      (join (step78 u v hu hv) (step79 u v)))))
      (join (join (join (join (step80 u v) (step81 u v))
      (join (step82 u v) (step83 u v hu hv)))
      (join (join (step84 u v) (step85 u v))
      (join (step86 u v) (step87 u v))))
      (join (join (join (step88 u v) (step89 u v hu hv))
      (join (step90 u v) (step91 u v)))
      (join (join (step92 u v) (step93 u v)) (step94 u v hu hv))))))
  exact allMarks x (by omega) (by omega)

end NumberCube.TwoRows
