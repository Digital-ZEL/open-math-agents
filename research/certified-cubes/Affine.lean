import Distinct

/- A family of q+1 small cubes. Their combined multiset of line sums
   is the interval [0,12q+11]. The tile at index zero contains the
   only empty line. Each other tile is a labelled hexagon. -/
namespace NumberCube.Affine

def block (q r : ℕ) : Box 2 :=
  match r with
  | 0 => fun x y z =>
    if x = 0 then (if z = 0 then 0 else if y = 0 then 1 else 6*q+6)
    else if y = 0 then (if z = 0 then 2*q+2 else 3*q+2)
         else (if z = 0 then 7*q+8 else 2*q+3)
  | t+1 => fun x y z =>
    if x = 0 then
      if y = 0 then (if z = 0 then 0 else 2*(q-t))
      else (if z = 0 then 8*q+10+t else 2*q+3+t)
    else
      if y = 0 then (if z = 0 then 4*q+4+t else 6*q+8+t)
      else (if z = 0 then 2*(q-t)+1 else 0)

lemma mass (q r : ℕ) (hr : r ≤ q) : support (block q r) = 6 := by
  cases r with
  | zero => simp [support,live,Fin.sum_univ_two,block]
  | succ t =>
    have hn : 2*(q-t) ≠ 0 := by omega
    simp [support,live,Fin.sum_univ_two,block,hn]

def Hit (q k : ℕ) := ∃ r ≤ q, ∃ l, line (block q r) l = k

set_option maxHeartbeats 1500000 in
lemma interval (q k : ℕ) (hk : k < 12*q+12) : Hit q k := by
  by_cases h0 : k ≤ 0
  · refine ⟨0, by omega, (1,0,0), ?_⟩
    simp [line, block]
    omega
  by_cases h1 : k ≤ 1
  · refine ⟨0, by omega, (2,0,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h2 : k ≤ 2*q+1
  · clear h0
    by_cases he : k % 2 = 0
    · refine ⟨(q-k/2)+1, by omega, (2,0,0), ?_⟩
      simp [line, block, Fin.sum_univ_two]
      omega
    · refine ⟨(q-k/2)+1, by omega, (2,1,1), ?_⟩
      simp [line, block]
      omega
  by_cases h3 : k ≤ 2*q+2
  · clear h1
    refine ⟨0, by omega, (0,0,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h4 : k ≤ 3*q+2
  · clear h2
    refine ⟨(k-(2*q+3))+1, by omega, (0,1,1), ?_⟩
    simp [line, block]
    omega
  by_cases h5 : k ≤ 3*q+3
  · clear h3
    refine ⟨0, by omega, (0,0,1), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h6 : k ≤ 4*q+3
  · clear h4
    refine ⟨(4*q+3-k)+1, by omega, (1,0,1), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h7 : k ≤ 5*q+3
  · clear h5
    refine ⟨(k-(4*q+4))+1, by omega, (0,0,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h8 : k ≤ 5*q+4
  · clear h6
    refine ⟨0, by omega, (2,1,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h9 : k ≤ 5*q+5
  · clear h7
    refine ⟨0, by omega, (1,1,1), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h10 : k ≤ 6*q+5
  · clear h8
    refine ⟨(6*q+5-k)+1, by omega, (1,1,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h11 : k ≤ 6*q+6
  · clear h9
    refine ⟨0, by omega, (2,0,1), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h12 : k ≤ 6*q+7
  · clear h10
    refine ⟨0, by omega, (1,0,1), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h13 : k ≤ 7*q+7
  · clear h11
    refine ⟨(k-(6*q+8))+1, by omega, (1,1,1), ?_⟩
    simp [line, block]
    omega
  by_cases h14 : k ≤ 7*q+8
  · clear h12
    refine ⟨0, by omega, (0,1,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h15 : k ≤ 8*q+8
  · clear h13
    refine ⟨(8*q+8-k)+1, by omega, (0,0,1), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h16 : k ≤ 8*q+9
  · clear h14
    refine ⟨0, by omega, (0,1,1), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h17 : k ≤ 9*q+9
  · clear h15
    refine ⟨(k-(8*q+10))+1, by omega, (1,0,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h18 : k ≤ 9*q+10
  · clear h16
    refine ⟨0, by omega, (1,1,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h19 : k ≤ 9*q+11
  · clear h17
    refine ⟨0, by omega, (2,1,1), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  by_cases h20 : k ≤ 10*q+11
  · clear h18
    refine ⟨(10*q+11-k)+1, by omega, (0,1,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  -- The final 2q values alternate between two sum lines.
  clear h19
  by_cases he : k % 2 = 0
  · refine ⟨((k-(10*q+12))/2)+1, by omega, (2,1,0), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega
  · refine ⟨((k-(10*q+12))/2)+1, by omega, (2,0,1), ?_⟩
    simp [line, block, Fin.sum_univ_two]
    omega

end NumberCube.Affine
