import UniformStarts

namespace NumberCube.MarkedLines
open OddLabels Geometry Sparse

/-- In the first placement two edges gain the inserted value.
In the second placement two singleton weights lose it. The displayed
vertex labels are the singleton line sums before those two deductions. -/
def change (alt : Bool) (m i : ℕ) : ℤ :=
  if alt then (if 3 ≤ i ∧ i ≤ 6 then -(m:ℤ) else 0)
  else if i = 29 ∨ i = 34 then (m:ℤ) else 0

def Labeled (j q m : ℕ) : Prop :=
  ∃ alt : Bool, ∃ w : ℕ → ℤ, ∀ x : ℤ, (m:ℤ) < x → x ≤ m+74+24*j+12*q →
    ∃ i < 37+12*j+6*q,
      w i = x ∨ w i + w (cycleStep j i) + change alt m i = x

def Good (p : Pattern) (M : ℕ) : Prop :=
  (p.b+p.c+1 = p.e+p.f ∨ p.e+p.f+1 = p.b+p.c) ∧
  1 ≤ p.a+2 ∧ p.a+2 ≤ p.b ∧ p.b ≤ p.a+p.b+1 ∧ p.a+p.b+1 ≤ p.e ∧ p.e ≤ p.a+p.e+2 ∧ p.a+p.e+2 ≤ p.f ∧ p.f ≤ p.a+p.f+1 ∧ p.a+p.f+1 ≤ p.c ∧ p.c ≤ p.a+p.c+2 ∧ p.a+p.c+2 ≤ start p ∧ start p ≤ M+1

instance (p : Pattern) (M : ℕ) : Decidable (Good p M) := by unfold Good; infer_instance

set_option maxHeartbeats 4000000 in
private lemma runs (p : Pattern) (M Q k : ℕ) (h : Good p M)
    (lo : 1 ≤ k) (hi : k ≤ 12*Q+M) :
    (∃ u : ℕ, 1 ≤ u ∧ u ≤ M ∧ slope p u * Q + u = k) ∨
    ∃ t < Q, k ∈ spectrum (hex p Q t) := by
  have gap (u : ℕ) (hu : 1 ≤ u) (hv : u ≤ M) (he : slope p u * Q + u = k) :
      (∃ v : ℕ, 1 ≤ v ∧ v ≤ M ∧ slope p v * Q + v = k) ∨
        ∃ t < Q, k ∈ spectrum (hex p Q t) :=
    Or.inl ⟨u,hu,hv,he⟩
  have pick (t : ℕ) (ht : t < Q) (he :
      let A := 2*(Q-t)+p.a
      let B := 2*Q+p.b+t
      let C := 8*Q+p.c+t
      let D := A+1
      let E := 4*Q+p.e+t
      let F := 6*Q+p.f+t
      k = A ∨ k = B ∨ k = C ∨ k = D ∨ k = E ∨ k = F ∨
      k = A+B ∨ k = B+C ∨ k = C+D ∨ k = D+E ∨ k = E+F ∨ k = F+A) :
      (∃ v : ℕ, 1 ≤ v ∧ v ≤ M ∧ slope p v * Q + v = k) ∨
      ∃ t < Q, k ∈ spectrum (hex p Q t) := by
    refine Or.inr ⟨t,ht,?_⟩
    simp only [spectrum,hex,List.drop_succ_cons,List.drop_zero,List.take_succ_cons,
      List.take_zero,List.cons_append,List.nil_append,List.zipWith_cons_cons,
      List.zipWith_nil_left,List.mem_cons,List.not_mem_nil,or_false]
    exact he
  have bounds : 1 ≤ p.a+2 ∧ p.a+2 ≤ p.b ∧ p.b ≤ p.a+p.b+1 ∧ p.a+p.b+1 ≤ p.e ∧ p.e ≤ p.a+p.e+2 ∧ p.a+p.e+2 ≤ p.f ∧ p.f ≤ p.a+p.f+1 ∧ p.a+p.f+1 ≤ p.c ∧ p.c ≤ p.a+p.c+2 ∧ p.a+p.c+2 ≤ start p ∧ start p ≤ M+1 := by
    exact h.2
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

private theorem read_entry {α : Type} [Inhabited α] {xs : List α} {j : ℕ}
    (hj : j < xs.length) : xs.getD j default = xs[j] := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj]
  rfl

/-- A cyclic spectrum is read by a vertex index, with wraparound for the last edge. -/
private theorem spectrum_entry {α : Type} [Add α] [Inhabited α]
    (xs : List α) (k : α) (hk : k ∈ spectrum xs) :
    ∃ j < xs.length, xs.getD j default = k ∨
      xs.getD j default + xs.getD ((j+1)%xs.length) default = k := by
  rcases List.mem_append.mp hk with hv | he
  · obtain ⟨j,hj,h⟩ := List.mem_iff_getElem.mp hv
    exact ⟨j,hj,Or.inl ((read_entry hj).trans h)⟩
  obtain ⟨j,hj,h⟩ := List.mem_iff_getElem.mp he
  have hj' : j < xs.length := by
    rw [List.length_zipWith] at hj
    omega
  refine ⟨j,hj',Or.inr ?_⟩
  rw [List.getElem_zipWith] at h
  rw [read_entry hj']
  by_cases hmid : j+1 < xs.length
  · have hm : j < (xs.drop 1).length := by rw [List.length_drop]; omega
    rw [List.getElem_append_left hm, List.getElem_drop] at h
    rw [Nat.mod_eq_of_lt hmid, read_entry hmid]
    simpa only [Nat.add_comm 1 j] using h
  · have hend : j+1 = xs.length := by omega
    have hn : (xs.drop 1).length ≤ j := by rw [List.length_drop]; omega
    have hz : j - (xs.drop 1).length = 0 := by rw [List.length_drop]; omega
    have hpos : 0 < xs.length := by omega
    rw [List.getElem_append_right hn, List.getElem_take] at h
    rw [hend, Nat.mod_self, read_entry hpos]
    simpa only [hz] using h

private theorem hexWeights (p : Pattern) (Q : ℕ) :
    ∃ w : ℕ → ℕ, ∀ t < Q, ∀ k ∈ spectrum (hex p Q t),
      ∃ j < 6, w (6*t+j) = k ∨ w (6*t+j) + w (6*t+(j+1)%6) = k := by
  let w := fun i : ℕ => (hex p Q (i/6)).getD (i%6) default
  refine ⟨w, ?_⟩
  intro t _ k hk
  obtain ⟨j,hj,h⟩ := spectrum_entry _ k hk
  have hlen : (hex p Q t).length = 6 := rfl
  rw [hlen] at hj h
  have read (m : ℕ) (hm : m < 6) : w (6*t+m) = (hex p Q t).getD m default := by
    dsimp only [w]
    rw [show (6*t+m)/6 = t by omega, show (6*t+m)%6 = m by omega]
  refine ⟨j,hj,?_⟩
  rw [read j hj, read ((j+1)%6) (by omega)]
  exact h

/-- Two fields per vertex represent an affine function of the number of hexagons. -/
abbrev Pair := ℕ × ℤ
def readPair (U V i : ℕ) : Pair := (field 4 U i, field 8 V i)
def want (p : Pattern) (x : ℕ) : Pair := (slope p x, x)
def trial (alt : Bool) (j m U V ptr : ℕ) (p : Pattern) (t : ℕ) : Bool :=
  let i := field 7 ptr t
  let w := readPair U V
  let z := want p (m+1+t)
  decide (i < 37+12*j) &&
    (decide (w i = z) || decide (w i + w (cycleStep j i) + (0,change alt m i) = z))

def value (q : ℕ) (v : Pair) : ℤ := (v.1:ℤ)*q+v.2

private lemma linear (q : ℕ) (v z : Pair) (d : ℤ) :
    value q v + value q z + d = value q (v+z+(0,d)) := by
  simp [value]
  ring

/-- A finite pointer certificate proves the labeling for every number of hexagons. -/
theorem seedComplete (alt : Bool) (j m U V ptr : ℕ) (p : Pattern)
    (B : m < p.a+2) (g : Good p (m+74+24*j))
    (cert : allBelow 8 (74+24*j) (trial alt j m U V ptr p) = true) (q : ℕ) :
    Labeled j q m := by
  obtain ⟨h,hh⟩ := hexWeights p q
  let f := readPair U V
  let w := fun i => if i < 37+12*j then value q (f i) else (h (i-(37+12*j)):ℤ)
  refine ⟨alt,w,?_⟩
  intro x lo hi
  obtain ⟨u,hu,ht,he⟩|⟨t,ht,he⟩ := runs p (m+74+24*j) q x.toNat g (by omega) (by omega)
  · have low : m < u := by
      by_contra! H
      rw [show slope p u = 0 by unfold slope; rw [if_pos (by omega)]] at he
      omega
    let a := u-(m+1)
    have eq : m+1+a = u := by unfold a; omega
    have h0 := allBelow_ok cert a (by unfold a; omega)
    simp only [trial,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,eq] at h0
    let i := field 7 ptr a
    have hi' : i < 37+12*j := h0.1
    have ev : value q (want p u) = x := by
      have V0 := congrArg (fun z : ℕ => (z:ℤ)) he
      simpa [value,want,Int.toNat_of_nonneg (show 0 ≤ x by omega)] using V0
    refine ⟨i,by omega,?_⟩
    simp only [w, if_pos hi', if_pos (short_next j i hi')]
    rcases h0.2 with ha|ha
    · exact Or.inl ((congrArg (value q) ha).trans ev)
    · exact Or.inr ((linear _ _ _ _).trans ((congrArg (value q) ha).trans ev))
  · obtain ⟨u,hu,hs⟩ := hh t ht _ he
    refine ⟨37+12*j+(6*t+u),by omega,?_⟩
    have read (v : ℕ) : w (37+12*j+v) = h v := by
      rw [show w (37+12*j+v) = _ from if_neg (show ¬37+12*j+v < 37+12*j by omega)]
      simp
    rw [long_next j t u hu,read,read]
    have zero : change alt m (37+12*j+(6*t+u)) = 0 := by
      unfold change
      split_ifs <;> omega
    rw [zero]
    rcases hs with hs|hs <;> omega

end NumberCube.MarkedLines
