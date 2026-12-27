import Mathlib.Tactic.IntervalCases
import Mathlib.Data.List.Basic

/- Each pair (u,v) stands for uQ+v. The exceptional cycles are read
in cyclic order. Each contributes all vertices and all adjacent sums. -/
namespace NumberCube.OddLabels
abbrev Form := ℕ × ℕ

def spectrum {α : Type} [Add α] (xs : List α) : List α :=
  xs ++ List.zipWith (· + ·) xs (xs.drop 1 ++ xs.take 1)

def eval (Q : ℕ) (x : Form) : ℕ := x.1 * Q + x.2

structure Pattern where
  a : ℕ
  b : ℕ
  c : ℕ
  e : ℕ
  f : ℕ
  rows : List (List Form)

def seed (p : Pattern) := p.rows.flatMap spectrum

def hex (p : Pattern) (Q t : ℕ) :=
  let A := 2*(Q-t)+p.a
  [A, 2*Q+p.b+t, 8*Q+p.c+t, A+1, 4*Q+p.e+t, 6*Q+p.f+t]

def Attained (p : Pattern) (Q k : ℕ) : Prop :=
  (∃ v ∈ seed p, eval Q v = k) ∨ ∃ t < Q, k ∈ spectrum (hex p Q t)

def start (p : Pattern) := min (p.b+p.c) (p.e+p.f)

def slope (p : Pattern) (u : ℕ) : ℕ :=
  if u < p.a+2 then 0 else
  if u < p.b then 2 else
  if u < p.a+p.b+1 then 3 else
  if u < p.e then 4 else
  if u < p.a+p.e+2 then 5 else
  if u < p.f then 6 else
  if u < p.a+p.f+1 then 7 else
  if u < p.c then 8 else
  if u < p.a+p.c+2 then 9 else
  if u < start p then 10 else
  12


def Fits (p : Pattern) (j : ℕ) : Prop :=
  ((p.b+p.c+1 = p.e+p.f ∨ p.e+p.f+1 = p.b+p.c) ∧
  ((p.rows.map List.length = [22,15] ++ List.replicate (3*j) 4) ∧
  (1 ≤ p.a+2 ∧ p.a+2 ≤ p.b ∧ p.b ≤ p.a+p.b+1 ∧ p.a+p.b+1 ≤ p.e ∧ p.e ≤ p.a+p.e+2 ∧ p.a+p.e+2 ≤ p.f ∧ p.f ≤ p.a+p.f+1 ∧ p.a+p.f+1 ≤ p.c ∧ p.c ≤ p.a+p.c+2 ∧ p.a+p.c+2 ≤ start p ∧ start p ≤ 75+24*j)) ∧
  (∀ i : Fin (74+24*j), (slope p (i.val+1),i.val+1) ∈ seed p))

instance (p : Pattern) (j : ℕ) : Decidable (Fits p j) := by unfold Fits; infer_instance

set_option maxHeartbeats 3000000 in
lemma fill (p : Pattern) (j : ℕ) (h : Fits p j) (Q k : ℕ)
    (lo : 1 ≤ k) (hi : k ≤ 12*Q+74+24*j) : Attained p Q k := by
  have gap (u : ℕ) (hu : 1 ≤ u) (hv : u ≤ 74+24*j) (he : slope p u * Q + u = k) :
      Attained p Q k := by
    have hm := h.2.2 ⟨u-1,by omega⟩
    rw [show (⟨u-1,by omega⟩ : Fin (74+24*j)).val + 1 = u by simp; omega] at hm
    exact Or.inl ⟨_,hm,he⟩
  have pick (t : ℕ) (ht : t < Q) (he :
      let A := 2*(Q-t)+p.a
      let B := 2*Q+p.b+t
      let C := 8*Q+p.c+t
      let D := A+1
      let E := 4*Q+p.e+t
      let F := 6*Q+p.f+t
      k = A ∨ k = B ∨ k = C ∨ k = D ∨ k = E ∨ k = F ∨
      k = A+B ∨ k = B+C ∨ k = C+D ∨ k = D+E ∨ k = E+F ∨ k = F+A) :
      Attained p Q k := by
    refine Or.inr ⟨t,ht,?_⟩
    simp only [spectrum,hex,List.drop_succ_cons,List.drop_zero,List.take_succ_cons,
      List.take_zero,List.cons_append,List.nil_append,List.zipWith_cons_cons,
      List.zipWith_nil_left,List.mem_cons,List.not_mem_nil,or_false]
    exact he
  have bounds : 1 ≤ p.a+2 ∧ p.a+2 ≤ p.b ∧ p.b ≤ p.a+p.b+1 ∧ p.a+p.b+1 ≤ p.e ∧ p.e ≤ p.a+p.e+2 ∧ p.a+p.e+2 ≤ p.f ∧ p.f ≤ p.a+p.f+1 ∧ p.a+p.f+1 ≤ p.c ∧ p.c ≤ p.a+p.c+2 ∧ p.a+p.c+2 ≤ start p ∧ start p ≤ 75+24*j := by
    exact h.2.1.2
  by_cases g0 : k < 0*Q+(p.a+2)
  · refine gap (k-0*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h0 : k < 2*Q+(p.a+2)
  · refine pick (Q-1-(k-(p.a+2))/2) (by omega) ?_
    dsimp only
    omega
  by_cases g1 : k < 2*Q+(p.b)
  · refine gap (k-2*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h1 : k < 3*Q+(p.b)
  · refine pick (k-(2*Q+(p.b))) (by omega) ?_
    dsimp only
    omega
  clear h0 g0
  by_cases g2 : k < 3*Q+(p.a+p.b+1)
  · refine gap (k-3*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h2 : k < 4*Q+(p.a+p.b+1)
  · refine pick (4*Q+(p.a+p.b+1)-1-k) (by omega) ?_
    dsimp only
    omega
  clear h1 g1
  by_cases g3 : k < 4*Q+(p.e)
  · refine gap (k-4*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h3 : k < 5*Q+(p.e)
  · refine pick (k-(4*Q+(p.e))) (by omega) ?_
    dsimp only
    omega
  clear h2 g2
  by_cases g4 : k < 5*Q+(p.a+p.e+2)
  · refine gap (k-5*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h4 : k < 6*Q+(p.a+p.e+2)
  · refine pick (6*Q+(p.a+p.e+2)-1-k) (by omega) ?_
    dsimp only
    omega
  clear h3 g3
  by_cases g5 : k < 6*Q+(p.f)
  · refine gap (k-6*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h5 : k < 7*Q+(p.f)
  · refine pick (k-(6*Q+(p.f))) (by omega) ?_
    dsimp only
    omega
  clear h4 g4
  by_cases g6 : k < 7*Q+(p.a+p.f+1)
  · refine gap (k-7*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h6 : k < 8*Q+(p.a+p.f+1)
  · refine pick (8*Q+(p.a+p.f+1)-1-k) (by omega) ?_
    dsimp only
    omega
  clear h5 g5
  by_cases g7 : k < 8*Q+(p.c)
  · refine gap (k-8*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h7 : k < 9*Q+(p.c)
  · refine pick (k-(8*Q+(p.c))) (by omega) ?_
    dsimp only
    omega
  clear h6 g6
  by_cases g8 : k < 9*Q+(p.a+p.c+2)
  · refine gap (k-9*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h8 : k < 10*Q+(p.a+p.c+2)
  · refine pick (10*Q+(p.a+p.c+2)-1-k) (by omega) ?_
    dsimp only
    omega
  clear h7 g7
  by_cases g9 : k < 10*Q+(start p)
  · refine gap (k-10*Q) (by omega) (by omega) ?_
    unfold slope
    split_ifs <;> omega
  by_cases h9 : k < 12*Q+(start p)
  · refine pick ((k-(10*Q+start p))/2) (by omega) ?_
    dsimp only
    have hh := h.1
    unfold start at *
    omega
  clear h8 g8
  refine gap (k-12*Q) (by omega) (by omega) ?_
  unfold slope
  split_ifs <;> omega

end NumberCube.OddLabels
