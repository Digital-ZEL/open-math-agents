import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Data.List.Count
import Mathlib.Data.Fintype.Basic

/- A direct construction for the number cube problem (MO 162476).
A strip consists of ordinary arithmetic progressions, repetitions allowed.
At each symbol the counts in the three roles must cover 0, 1, 2. -/
namespace NumberCube
abbrev Triple (n : ℕ) := Fin n × Fin n × Fin n
abbrev Rows (n : ℕ) := List (Triple n)

def Fits {n : ℕ} (L : Rows n) : Prop :=
  ∀ x : Fin n, ∀ r : Fin 3,
    r.val = (L.map Prod.fst).count x ∨
    r.val = (L.map (fun p => p.2.1)).count x ∨
    r.val = (L.map (fun p => p.2.2)).count x

def Strip (n : ℕ) : Prop :=
  ∃ L : Rows n, Fits L ∧ ∀ p ∈ L, p.1.val + p.2.2.val = p.2.1.val + p.2.1.val

def Wheel (n : ℕ) : Prop :=
  ∃ L : Rows n, Fits L ∧ ∀ p ∈ L, p.1 + p.2.2 = p.2.1 + p.2.1

variable {n m : ℕ}

def liftRow (f : Fin n → Fin m) (p : Triple n) : Triple m :=
  (f p.1, f p.2.1, f p.2.2)

lemma apart (i : Fin n) (j : Fin m) : Fin.castAdd m i ≠ Fin.natAdd n j := by
  intro h
  have := congrArg Fin.val h
  simp only [Fin.val_castAdd, Fin.val_natAdd] at this
  omega

lemma leftCount (i : Fin n) (A : List (Fin n)) (B : List (Fin m)) :
    (A.map (Fin.castAdd m) ++ B.map (Fin.natAdd n)).count (Fin.castAdd m i) = A.count i := by
  rw [List.count_append, List.count_map_of_injective A _ (Fin.castAdd_injective n m)]
  have h : (B.map (Fin.natAdd n)).count (Fin.castAdd m i) = 0 := by
    apply List.count_eq_zero.mpr
    intro h
    obtain ⟨j, _, hj⟩ := List.mem_map.mp h
    exact apart i j hj.symm
  rw [h, Nat.add_zero]

lemma rightCount (j : Fin m) (A : List (Fin n)) (B : List (Fin m)) :
    (A.map (Fin.castAdd m) ++ B.map (Fin.natAdd n)).count (Fin.natAdd n j) = B.count j := by
  rw [List.count_append, List.count_map_of_injective B _ (Fin.natAdd_injective m n)]
  have h : (A.map (Fin.castAdd m)).count (Fin.natAdd n j) = 0 := by
    apply List.count_eq_zero.mpr
    intro h
    obtain ⟨i, _, hi⟩ := List.mem_map.mp h
    exact apart i j hi
  rw [h, Nat.zero_add]

theorem join (a : Strip n) (b : Strip m) : Strip (n + m) := by
  obtain ⟨A, ha, pa⟩ := a
  obtain ⟨B, hb, pb⟩ := b
  let l := Fin.castAdd (n:=n) m
  let r := Fin.natAdd (m:=m) n
  let L := A.map (liftRow l) ++ B.map (liftRow r)
  have role (f : Triple (n+m) → Fin (n+m)) (g : Triple n → Fin n) (h : Triple m → Fin m)
      (u : f ∘ liftRow l = l ∘ g) (v : f ∘ liftRow r = r ∘ h) :
      L.map f = (A.map g).map l ++ (B.map h).map r := by
    simp only [L, List.map_append, List.map_map, u, v]
  refine ⟨L, ?_, ?_⟩
  · intro i s
    rw [role Prod.fst Prod.fst Prod.fst rfl rfl,
        role (fun p => p.2.1) (fun p => p.2.1) (fun p => p.2.1) rfl rfl,
        role (fun p => p.2.2) (fun p => p.2.2) (fun p => p.2.2) rfl rfl]
    induction i using Fin.addCases with
    | left i => simpa only [l, r, leftCount] using ha i s
    | right j => simpa only [l, r, rightCount] using hb j s
  · intro p hp
    rcases List.mem_append.mp hp with h|h
    · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp h
      exact pa q hq
    · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp h
      have eq := pb q hq
      simp only [liftRow, r, Fin.val_natAdd]
      omega

lemma wrap (h : Strip n) : Wheel n := by
  obtain ⟨L, fit, ap⟩ := h
  refine ⟨L, fit, fun p hp => Fin.ext ?_⟩
  simp only [Fin.val_add, ap p hp]

-- Concrete witnesses

theorem seed3 : Wheel 3 := by
  refine ⟨[(1,0,2), (1,0,2), (2,1,0)], ?_⟩
  unfold Fits
  decide +kernel

theorem seed4 : Wheel 4 := by
  refine ⟨[(1,0,3), (2,0,2), (0,1,2), (3,1,3)], ?_⟩
  unfold Fits
  decide +kernel

theorem seed5 : Wheel 5 := by
  refine ⟨[(1,0,4), (2,0,3), (0,1,2), (4,1,3),
    (2,3,4)], ?_⟩
  unfold Fits
  decide +kernel

theorem seed6 : Strip 6 := by
  refine ⟨[(0,1,2), (0,1,2), (4,2,0), (1,3,5),
    (5,4,3), (5,4,3)], ?_⟩
  unfold Fits
  decide +kernel

theorem seed7 : Strip 7 := by
  refine ⟨[(0,1,2), (0,1,2), (6,3,0), (1,2,3),
    (5,4,3), (4,5,6), (4,5,6)], ?_⟩
  unfold Fits
  decide +kernel

theorem seed8 : Strip 8 := by
  refine ⟨[(0,1,2), (0,1,2), (6,3,0), (1,4,7),
    (2,3,4), (3,4,5), (5,6,7), (7,6,5)], ?_⟩
  unfold Fits
  decide +kernel

theorem seed9 : Strip 9 := by
  refine ⟨[(0,1,2), (0,1,2), (4,2,0), (1,3,5),
    (3,4,5), (3,5,7), (4,6,8), (8,7,6),
    (8,7,6)], ?_⟩
  unfold Fits
  decide +kernel

theorem seed10 : Strip 10 := by
  refine ⟨[(0,1,2), (0,1,2), (4,2,0), (1,3,5),
    (3,4,5), (3,6,9), (4,5,6), (8,7,6),
    (9,8,7), (9,8,7)], ?_⟩
  unfold Fits
  decide +kernel

theorem seed11 : Strip 11 := by
  refine ⟨[(0,1,2), (0,1,2), (4,2,0), (1,3,5),
    (3,4,5), (3,6,9), (4,7,10), (5,6,7),
    (6,7,8), (8,9,10), (10,9,8)], ?_⟩
  unfold Fits
  decide +kernel

theorem strips (n : ℕ) (hn : 6 ≤ n) : Strip n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h : n < 12
    · have hn' : n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9 ∨ n = 10 ∨ n = 11 := by omega
      rcases hn' with rfl | rfl | rfl | rfl | rfl | rfl
      · exact seed6
      · exact seed7
      · exact seed8
      · exact seed9
      · exact seed10
      · exact seed11
    · have e : n - 6 + 6 = n := by omega
      exact e ▸ join (ih (n-6) (by omega) (by omega)) seed6

theorem wheels (n : ℕ) (hn : 3 ≤ n) : Wheel n := by
  by_cases h : 6 ≤ n
  · exact wrap (strips n h)
  have : n = 3 ∨ n = 4 ∨ n = 5 := by omega
  rcases this with rfl | rfl | rfl
  · exact seed3
  · exact seed4
  · exact seed5

end NumberCube
