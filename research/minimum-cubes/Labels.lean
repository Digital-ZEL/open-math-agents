import Bands

/- Allocate a disjoint interval of indices to each cycle. Use odd cell labels,
   so that the lines meeting two cells have even sums. Transposing the final
   two indices of each even cycle prevents a collision with the closing edge. -/
namespace NumberCube.Bands

def slot (r i : ℕ) : ℕ :=
  if r % 2 = 1 then i
  else if i+2=r then i+1 else if i+1=r then i-1 else i

def nextIndex (r i : ℕ) : ℕ := if i+1=r then 0 else i+1

def label (b r i : ℕ) : ℕ := 2*(b+slot r i)+1

def edge (b r i : ℕ) : ℕ := label b r i + label b r (nextIndex r i)

lemma label_range (b r i : ℕ) (hr : 3 ≤ r) (hi : i < r) :
    2*b < label b r i ∧ label b r i < 2*(b+r) := by
  unfold label slot
  split_ifs <;> omega

lemma edge_range (b r i : ℕ) (hr : 3 ≤ r) (hi : i < r) :
    4*b < edge b r i ∧ edge b r i < 4*(b+r) := by
  have hn : nextIndex r i < r := by unfold nextIndex; split <;> omega
  have := label_range b r i hr hi
  have := label_range b r _ hr hn
  unfold edge
  omega

lemma vertex_inj (b r i j : ℕ) (hr : 3 ≤ r) (hi : i < r) (hj : j < r)
    (h : label b r i = label b r j) : i = j := by
  unfold label slot at h
  split_ifs at h <;> omega

def edgeCode (r i : ℕ) : ℕ :=
  if i+1=r then (if r%2=1 then r-1 else r-2)
  else if r%2=0 ∧ i+3=r then 2*r-4 else 2*i+1

lemma code (b r i : ℕ) (hr : 3 ≤ r) (_hi : i < r) :
    edge b r i = 4*b+2+2*edgeCode r i := by
  unfold edge label nextIndex slot edgeCode
  split_ifs <;> omega

lemma edge_inj (b r i j : ℕ) (hr : 3 ≤ r) (hi : i < r) (hj : j < r)
    (h : edge b r i = edge b r j) : i = j := by
  rw [code b r i hr hi,code b r j hr hj] at h
  unfold edgeCode at h
  split_ifs at h <;> omega

theorem separated (b r : ℕ) (hr : 3 ≤ r) :
    Function.Injective (fun i : Fin r => label b r i) ∧
    Function.Injective (fun i : Fin r => edge b r i) ∧
    (∀ i : Fin r, 2*b < label b r i ∧ label b r i < 2*(b+r)) ∧
    (∀ i : Fin r, 4*b < edge b r i ∧ edge b r i < 4*(b+r)) ∧
    (∀ i b' r' j, label b r i ≠ edge b' r' j) := by
  refine ⟨fun i j h => Fin.ext (vertex_inj b r _ _ hr i.isLt j.isLt h),
    fun i j h => Fin.ext (edge_inj b r _ _ hr i.isLt j.isLt h),
    fun i => label_range b r _ hr i.isLt, fun i => edge_range b r _ hr i.isLt, ?_⟩
  intro i b' r' j
  unfold edge label
  omega

end NumberCube.Bands
