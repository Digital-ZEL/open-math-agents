import HalfFifteen
namespace NumberCube.Half.Chains
private def move (d : ℤ) (v : Row) : Row :=
  ⟨d+v.a, d+v.b, d+v.c, d+v.d, d+v.e, d+v.f⟩

private lemma moveMarks (t d x : ℤ) (v : Row) (h : x ∈ marks (t+d) v) :
    d+x ∈ marks t (move d v) := by
  simp only [marks,move,List.mem_cons,List.not_mem_nil,or_false] at h ⊢
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> omega
/-- Concatenate two adjacent target intervals, retaining all six-cycles. -/
theorem joinCovers (b p : ℕ) (t : ℤ) (left : Covers b t)
    (right : Covers p (t+12*(b:ℤ))) : Covers (b+p) t := by
  obtain ⟨L,hl⟩ := left
  obtain ⟨R,hr⟩ := right
  let W : Fin (b+p) → Row := fun i =>
    if h : i.val < b then L ⟨i.val,h⟩ else move (12*b) (R ⟨i.val-b,by omega⟩)
  refine ⟨W, ?_⟩
  intro x hx hu
  by_cases h : x < 12*(b:ℤ)
  · obtain ⟨i,hi⟩ := hl x hx h
    exact ⟨⟨i.val,by omega⟩, by simpa only [W,dif_pos i.isLt] using hi⟩
  · obtain ⟨i,hi⟩ := hr (x-12*b) (by omega) (by omega)
    have hm := moveMarks _ _ _ _ hi
    rw [add_sub_cancel] at hm
    refine ⟨⟨b+i.val,by omega⟩, ?_⟩
    simpa only [W,dif_neg (show ¬b+i.val < b by omega),Nat.add_sub_cancel_left] using hm

/-- A nonempty sequence of covers. The rightmost piece has positive length. -/
inductive Chain : ℕ → ℤ → Prop where
  | seed {q : ℕ} {t : ℤ} : 0 < q → 0 < t → t ≤ 3*(q:ℤ) → Covers q t → Chain q t
  | append {u v : ℕ} {t : ℤ} : Chain u t → 0 < v →
      t+12*(u:ℤ) ≤ 3*(v:ℤ) → Covers v (t+12*(u:ℤ)) → Chain (u+v) t

theorem valid {q : ℕ} {t : ℤ} (h : Chain q t) :
    0 < q ∧ 0 < t ∧ t ≤ 3*(q:ℤ) ∧ Covers q t := by
  induction h with
  | seed a b c d => exact ⟨a,b,c,d⟩
  | append _ a b c ih => exact ⟨by omega,ih.2.1,by omega,joinCovers _ _ _ ih.2.2.2 c⟩

/-- The upper bound used to prune the search loses no such decomposition. -/
theorem splitLimit {u v : ℕ} {t : ℤ} (h : Chain u t)
    (cap : t+12*(u:ℤ) ≤ 3*(v:ℤ)) : u ≤ (u+v-1)/5 := by
  have pos := (valid h).2.1
  omega

theorem optimal (k q h : ℕ) (a t : ℤ) (hc : Chain q t)
    (size : k*k = q*(2*h+1)) (start : endStart (k*2) a = (2*(h:ℤ)+1)*t-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded,start]
  apply assemble
  rw [size]
  exact multiply q h t (valid hc).2.2.2

end NumberCube.Half.Chains
