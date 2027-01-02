import Read64
namespace Forced64
open Read64 Link64 Policy Exchange7 Trace64

def must (R : Rows) (x : Nat) :=
  flag R x && (List.range R.length).any fun i =>
    pair Codec64.Row.edges R x i && (List.range R.length).any fun j =>
      decide (i ≠ j) && pair Codec64.Row.edges R x j

def chosen (R : Rows) (x : Nat) :=
  must R x && (List.range R.length).all fun i => !must R i || decide (x ≤ i)

variable {V : Type} (E : Rel V) (P : V → Prop) (B : Rel V)
theorem verified (G : Graph E) (a : Codec64.Layout (visible E P B))
    (idx : V → Nat) (labels : ∀ u : Known E P, idx u.val = (a.index u).val) :
    (∀ u : Known E P, must a.rows (idx u.val) = true ↔ forced E P u.val) ∧
    (∀ u : Known E P, chosen a.rows (idx u.val) = true ↔ first idx (forced E P) u.val) ∧
    ((List.range a.rows.length).any (must a.rows) = true ↔ ∃ u, forced E P u) := by
  classical
  let lab := fun x => if known E P x then idx x else a.rows.length
  have agree (x : Known E P) : lab x.val = idx x.val := by simp [lab,x.property]
  obtain ⟨liveAt,edgeAt,_⟩ := Read64.verified E P B G a lab
    (fun x => (agree x).trans (labels x)) (fun x h => by simp [lab,h])
  have pos (x : Known E P) : idx x.val < a.rows.length := by rw [labels]; exact Fin.isLt _
  have val (j : Fin a.rows.length) : idx (a.name j).val = j.val := by rw [labels,a.left]
  have edge (x y : Known E P) :
      pair Codec64.Row.edges a.rows (idx x.val) (idx y.val) = true ↔ old E P x.val y.val := by
    rw [← agree x,← agree y,edgeAt]
  have detect (x : Known E P) : must a.rows (idx x.val) = true ↔ forced E P x.val := by
    simp only [must,Bool.and_eq_true,List.any_eq_true,List.mem_range,decide_eq_true_eq]
    have stat := liveAt x.val
    rw [agree x] at stat
    rw [stat]
    constructor
    · rintro ⟨l,i,hi,ei,j,hj,ne,ej⟩
      let y := a.name ⟨i,hi⟩
      let z := a.name ⟨j,hj⟩
      have yi : idx y.val = i := val _
      have zj : idx z.val = j := val _
      rw [← yi] at ei
      rw [← zj] at ej
      have p := (edge x y).mp ei
      have q := (edge x z).mp ej
      exact ⟨l,y.val,z.val,p.2.resolve_left l.1,q.2.resolve_left l.1,
        fun e => ne (yi.symm.trans ((congrArg idx e).trans zj)),p.1,q.1⟩
    · rintro ⟨l,y,z,py,pz,ne,e,f⟩
      let u : Known E P := ⟨y,.inl py⟩
      let v : Known E P := ⟨z,.inl pz⟩
      have distinct : idx u.val ≠ idx v.val := by
        rw [labels,labels]
        intro h
        have p := congrArg a.name (Fin.ext h)
        rw [a.right,a.right] at p
        exact ne (congrArg Subtype.val p)
      exact ⟨l,_,pos u,(edge x u).mpr ⟨e,.inr py⟩,_,pos v,distinct,(edge x v).mpr ⟨f,.inr pz⟩⟩
  refine ⟨detect,?_,?_⟩
  · intro x
    simp only [chosen,Bool.and_eq_true,detect,List.all_eq_true,List.mem_range,
      Bool.or_eq_true,Bool.not_eq_true,decide_eq_true_eq]
    constructor
    · rintro ⟨h,all⟩
      refine ⟨h,fun y hy => ?_⟩
      let u : Known E P := ⟨y,.inr hy.1⟩
      exact (all _ (pos u)).resolve_left (by rw [(detect u).mpr hy]; decide)
    · rintro ⟨h,first⟩
      refine ⟨h,?_⟩
      intro i hi
      rw [← show idx (a.name ⟨i,hi⟩).val = i from val _]
      cases e : must a.rows (idx (a.name ⟨i,hi⟩).val) with
      | false => exact .inl rfl
      | true => exact .inr (first _ ((detect _).mp e))
  · simp only [List.any_eq_true,List.mem_range]
    constructor
    · rintro ⟨i,h,m⟩
      rw [← show idx (a.name ⟨i,h⟩).val = i from val _] at m
      exact ⟨_,(detect _).mp m⟩
    · rintro ⟨u,h⟩
      exact ⟨_,pos ⟨u,.inr h.1⟩,(detect ⟨u,.inr h.1⟩).mpr h⟩
end Forced64
