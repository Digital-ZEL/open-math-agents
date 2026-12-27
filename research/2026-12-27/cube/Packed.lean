import Density

/- Repeat selected progressions to reduce the number of occupied cells.
L keeps multiplicities. K only needs to cover the distinct rows. -/
namespace NumberCube
open Finset
variable {n m : ℕ}

def Packed (n : ℕ) : Prop :=
  ∃ L K : Rows n, Fits L ∧
    (∀ p ∈ L, p.1.val + p.2.2.val = p.2.1.val + p.2.1.val) ∧
    (∀ p ∈ L, p ∈ K) ∧ K.length + n / 3 ≤ n

lemma packJoin (a : Packed n) (b : Packed 6) : Packed (n+6) := by
  obtain ⟨A,U,ha,pa,ca,la⟩ := a
  obtain ⟨B,V,hb,pb,cb,lb⟩ := b
  let l := Fin.castAdd (n:=n) 6
  let r := Fin.natAdd (m:=6) n
  let L := A.map (liftRow l) ++ B.map (liftRow r)
  have role (f : Triple (n+6) → Fin (n+6)) (g : Triple n → Fin n) (h : Triple 6 → Fin 6)
      (u : f ∘ liftRow l = l ∘ g) (v : f ∘ liftRow r = r ∘ h) :
      L.map f = (A.map g).map l ++ (B.map h).map r := by
    simp only [L, List.map_append, List.map_map, u, v]
  refine ⟨L, U.map (liftRow l) ++ V.map (liftRow r), ?_, ?_, ?_, ?_⟩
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

  · intro p hp
    rcases List.mem_append.mp hp with h|h
    · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp h
      exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨q,ca q hq,rfl⟩))
    · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp h
      exact List.mem_append.mpr (.inr (List.mem_map.mpr ⟨q,cb q hq,rfl⟩))
  · simp only [List.length_append,List.length_map]
    omega

theorem pack6 : Packed 6 := by
  refine ⟨[(0,1,2), (3,4,5), (0,1,2), (3,4,5),
    (4,2,0), (5,3,1)],
    [(0,1,2), (3,4,5), (4,2,0), (5,3,1)], ?_⟩
  unfold Fits
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals decide +kernel

theorem pack7 : Packed 7 := by
  refine ⟨[(0,1,2), (4,5,6), (0,1,2), (4,5,6),
    (6,3,0), (1,2,3), (5,4,3)],
    [(0,1,2), (4,5,6), (6,3,0), (1,2,3),
    (5,4,3)], ?_⟩
  unfold Fits
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals decide +kernel

theorem pack8 : Packed 8 := by
  refine ⟨[(0,1,2), (5,6,7), (0,1,2), (5,6,7),
    (6,3,0), (7,4,1), (2,3,4), (3,4,5)],
    [(0,1,2), (5,6,7), (6,3,0), (7,4,1),
    (2,3,4), (3,4,5)], ?_⟩
  unfold Fits
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals decide +kernel

theorem pack9 : Packed 9 := by
  refine ⟨[(0,1,2), (3,5,7), (8,6,4), (0,1,2),
    (3,5,7), (8,6,4), (4,2,0), (1,3,5),
    (6,7,8)],
    [(0,1,2), (3,5,7), (8,6,4), (4,2,0),
    (1,3,5), (6,7,8)], ?_⟩
  unfold Fits
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals decide +kernel

theorem pack10 : Packed 10 := by
  refine ⟨[(0,1,2), (3,4,5), (6,7,8), (0,1,2),
    (3,4,5), (6,7,8), (4,2,0), (1,5,9),
    (9,6,3), (7,8,9)],
    [(0,1,2), (3,4,5), (6,7,8), (4,2,0),
    (1,5,9), (9,6,3), (7,8,9)], ?_⟩
  unfold Fits
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals decide +kernel

theorem pack11 : Packed 11 := by
  refine ⟨[(0,1,2), (5,7,9), (10,8,6), (0,1,2),
    (5,7,9), (10,8,6), (6,3,0), (1,4,7),
    (2,3,4), (3,4,5), (8,9,10)],
    [(0,1,2), (5,7,9), (10,8,6), (6,3,0),
    (1,4,7), (2,3,4), (3,4,5), (8,9,10)], ?_⟩
  unfold Fits
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals decide +kernel

theorem packed (n : ℕ) (hn : 6 ≤ n) : Packed n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h : n < 12
    · have hn' : n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9 ∨ n = 10 ∨ n = 11 := by omega
      rcases hn' with rfl | rfl | rfl | rfl | rfl | rfl
      · exact pack6
      · exact pack7
      · exact pack8
      · exact pack9
      · exact pack10
      · exact pack11
    · have e : n - 6 + 6 = n := by omega
      exact e ▸ packJoin (ih (n-6) (by omega) (by omega)) pack6

end NumberCube
