import FlatCovers

namespace NumberCube.FlatCovers

/-- Twice the exclusive upper endpoint minus one. -/
def endpoint (q : ℕ) (t : ℤ) : ℤ := 2*t + 24*(q:ℤ) - 1

private lemma step (u r h : ℕ) (t a : ℤ) :
    endpoint (u + r*(2*h+1)) t = (2*(h:ℤ)+1) * endpoint r a ↔
    t + 12*(u:ℤ) = (2*(h:ℤ)+1)*a - h := by
  unfold endpoint
  push_cast
  constructor <;> intro e <;> linarith

/-- Strip the final dilated seed using only the upper endpoint.
    The seed predicate may include arbitrary parity and size restrictions. -/
theorem lastSeed (S : ℕ → ℤ → Prop) (q : ℕ) (t : ℤ) :
    Tree S q t ↔ ∃ (u r h : ℕ) (a : ℤ),
      q = u + r*(2*h+1) ∧ S r a ∧
      endpoint q t = (2*(h:ℤ)+1) * endpoint r a ∧
      (u = 0 ∨ Tree S u t) := by
  rw [normalization]
  constructor
  · intro f
    cases f with
    | one p =>
      cases p with
      | @mk r a h ha =>
        refine ⟨0,r,h,a,by simp,ha,?_,Or.inl rfl⟩
        simpa using (step 0 r h ((2*(h:ℤ)+1)*a-h) a).mpr (by simp)
    | @more u v s l p =>
      generalize e : t + 12*(u:ℤ) = x at p
      cases p with
      | @mk r a h ha =>
        exact ⟨u,r,h,a,rfl,ha,(step u r h t a).mpr e,
          Or.inr ((normalization S u t).mpr l)⟩
  · rintro ⟨u,r,h,a,rfl,ha,eq,pre⟩
    have last : Piece S (r*(2*h+1)) (t+12*(u:ℤ)) := by
      rw [(step u r h t a).mp eq]
      exact .mk h ha
    rcases pre with rfl | f
    · simp only [Nat.cast_zero, mul_zero, add_zero] at last
      rw [zero_add]
      exact .one last
    · exact .more ((normalization S u t).mp f) last

end NumberCube.FlatCovers
