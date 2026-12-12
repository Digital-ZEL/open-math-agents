import Ten
/-! Backward bounds for induced sets when all degrees are at most six. -/
namespace SparseHalf
open Finset SimpleGraph
open scoped Classical
variable {V : Type*} {G : SimpleGraph V} {W A B : Finset V}

def FloorAt (G : SimpleGraph V) (W : Finset V) (k b : ℕ) : Prop :=
  ∀ A ⊆ W, A.card = k → 2*b ≤ e G A A

lemma floorTen (size : W.card = 22) (tri : G.CliqueFree 3) (bad : ¬ Half G W) :
    FloorAt G W 10 6 := by
  intro A aw a10
  have : 5 < (G.induce (A : Set V)).edgeFinset.card :=
    lt_of_not_ge fun h => bad (ten_to_half size tri aw a10 h)
  rw [edge_count]
  omega

lemma crossFloor {k b : ℕ} (next : FloorAt G W (k+1) b) (aw : A ⊆ W)
    (ak : A.card = k) (x : V) (hx : x ∈ W \ A) :
    2*b ≤ e G A A + 2*d G A x := by
  obtain ⟨xw,out⟩ := mem_sdiff.mp hx
  have h := next (insert x A) (insert_subset xw aw) (by rw [card_insert_of_notMem out,ak])
  rwa [insertE G out] at h

lemma cutCap (cap : ∀ i ∈ W, d G W i ≤ 6) (aw : A ⊆ W) :
    e G A A + e G (W \ A) A ≤ A.card * 6 := by
  rw [swap G (W \ A),e,e,← sum_add_distrib]
  simpa only [sum_const,smul_eq_mul] using sum_le_sum
    (s:=A) (fun i hi => (splitDegree G aw i).le.trans (cap i (aw hi)))

/-- Any ten-set of cost six forces global regularity if there is no sparse half. -/
lemma regularOfSix (size : W.card = 22) (bad : ¬ Half G W)
    (cap : ∀ i ∈ W, d G W i ≤ 6) (aw : A ⊆ W) (a10 : A.card = 10)
    (a6 : e G A A = 12) : ∀ i ∈ W, d G W i = 6 := by
  classical
  let B := W \ A
  have b12 : B.card = 12 := by unfold B; rw [card_sdiff_of_subset aw,size,a10]
  have lower : FloorAt G W 11 10 := fun S sw k => dense_of_no_half bad S sw k.ge
  have cross : 48 ≤ e G B A := by
    have l := sum_le_sum (s:=B) (fun x hx => show 4 ≤ d G A x from by
      have := crossFloor (k:=10) lower aw a10 x hx
      omega)
    rw [sum_const,smul_eq_mul,b12] at l
    exact l
  have b : 24 ≤ e G B B :=
    gain (t:=2) (dense_of_no_half bad) 20 (fun S h k => dense_of_no_half bad S h (by omega))
      (by decide) B sdiff_subset b12.ge
  have total := unionE G (show Disjoint A B from disjoint_sdiff_self_right)
  rw [show A ∪ B = W from union_sdiff_of_subset aw,swap G A B] at total
  intro i iw
  have rest := sum_le_sum (s:=W.erase i) (fun j h => cap j (mem_of_mem_erase h))
  rw [sum_const,smul_eq_mul,card_erase_of_mem iw,size] at rest
  unfold e at total cross b a6
  rw [← add_sum_erase W (d G W) iw] at total
  have := cap i iw
  omega

lemma nineBound (size : W.card = 22) (cap : ∀ i ∈ W, d G W i ≤ 6)
    {b : ℕ} (lo : 6 ≤ b) (next : FloorAt G W 10 b) :
    FloorAt G W 9 (b-3) := by
  classical
  intro A aw a9
  let B := W \ A
  have b13 : B.card = 13 := by unfold B; rw [card_sdiff_of_subset aw,size,a9]
  have z := sum_le_sum (s:=B) (crossFloor (k:=9) next aw a9)
  rw [sum_add_distrib,sum_const,sum_const,smul_eq_mul,smul_eq_mul,b13,← mul_sum] at z
  have bound := cutCap cap aw
  rw [a9] at bound
  unfold e at bound
  unfold B at z
  have eq := edge_count G A
  unfold e at eq z ⊢
  omega

lemma sixProfile (size : W.card = 22) (tri : G.CliqueFree 3)
    (cap : ∀ i ∈ W, d G W i ≤ 6) (bad : ¬ Half G W) :
    FloorAt G W 9 3 ∧ ((∀ i ∈ W, d G W i = 6) ∨
      (FloorAt G W 10 7 ∧ FloorAt G W 9 4)) := by
  have t := floorTen size tri bad
  refine ⟨nineBound size cap (b:=6) (by decide) t,?_⟩
  by_cases reg : ∀ i ∈ W, d G W i = 6
  · exact Or.inl reg
  have strong : FloorAt G W 10 7 := by
    intro A aw a10
    have l := t A aw a10
    have h : e G A A ≠ 12 := fun eq => reg (regularOfSix size bad cap aw a10 eq)
    rw [edge_count] at h l ⊢
    omega
  exact Or.inr ⟨strong,nineBound size cap (b:=7) (by decide) strong⟩
end SparseHalf
