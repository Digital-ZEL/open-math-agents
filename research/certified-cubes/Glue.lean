import TileDefs
import Mathlib.Logic.Function.Basic
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.EquivFin

/- Joining details independent of the particular coordinates. Each tile
retains its singleton and double lines if different tiles never share
two fixed coordinates in a projection. -/
namespace NumberCube.Geometry
variable {A B I J T : Type}

def act (x y z : A → B) (p : Pt A) : Pt B := (x p.1,y p.2.1,z p.2.2)

theorem inject_proj {x y z : A → B} (hx : Function.Injective x)
    (hy : Function.Injective y) (hz : Function.Injective z)
    (p q : Pt A) (d : Fin 3) :
    pr d (act x y z p) = pr d (act x y z q) ↔ pr d p = pr d q := by
  unfold pr
  split_ifs <;> simp [Prod.ext_iff,act,hx.eq_iff,hy.eq_iff,hz.eq_iff]

theorem transform {x y z : A → B} (hx : Function.Injective x)
    (hy : Function.Injective y) (hz : Function.Injective z)
    {v : I → Pt A} {s : I → I} (hv : IsRing v s) :
    IsRing (fun i => act x y z (v i)) s := by
  intro i
  rcases hv i with ⟨⟨d,hd⟩,⟨e,he⟩⟩
  exact ⟨⟨d,fun t => (inject_proj hx hy hz _ _ _).trans (hd t)⟩,
    ⟨e,fun t => (inject_proj hx hy hz _ _ _).trans (he t)⟩⟩

theorem act_proj (f : A → B) (p : Pt A) (d : Fin 3) :
    pr d (act f f f p) = (f (pr d p).1, f (pr d p).2) := by
  unfold pr
  split_ifs <;> rfl

theorem glue {v : I → Pt A} {s : I → I} (hv : IsRing v s)
    {u : J → Pt A} {t : J → J} (hu : IsRing u t)
    (sep : ∀ i j d, pr d (v i) ≠ pr d (u j)) :
    IsRing (Sum.elim v u) (Sum.map s t) := by
  have left (i j : I) (d : Fin 3) (h : onLine v d i j) :
      onLine (Sum.elim v u) d (.inl i) (.inl j) := by
    rintro (a|b)
    · simpa using h a
    · simp [Ne.symm (sep i b d)]
  have right (i j : J) (d : Fin 3) (h : onLine u d i j) :
      onLine (Sum.elim v u) d (.inr i) (.inr j) := by
    rintro (a|b)
    · simp [sep a i d]
    · simpa using h b
  rintro (i|j)
  · rcases hv i with ⟨⟨d,hd⟩,⟨e,he⟩⟩
    exact ⟨⟨d,left _ _ d hd⟩, ⟨e,left _ _ e he⟩⟩
  · rcases hu j with ⟨⟨d,hd⟩,⟨e,he⟩⟩
    exact ⟨⟨d,right _ _ d hd⟩, ⟨e,right _ _ e he⟩⟩

def beside (T : Type) (s : I → I) : T × I → T × I := fun p => (p.1,s p.2)

theorem group {v : T → I → Pt A} {s : I → I} (hv : ∀ t, IsRing (v t) s)
    (sep : ∀ t i u j d, pr d (v t i) = pr d (v u j) → t = u) :
    IsRing (fun p : T × I => v p.1 p.2) (beside T s) := by
  have aux (a : T) (i j : I) (d : Fin 3) (h : onLine (v a) d i j) :
      onLine (fun p : T × I => v p.1 p.2) d (a,i) (a,j) := by
    rintro ⟨b,k⟩
    by_cases he : b = a
    · subst b
      simpa using h k
    · have ne : pr d (v b k) ≠ pr d (v a i) := fun hh => he (sep _ _ _ _ _ hh)
      simp [he,ne]
  rintro ⟨a,i⟩
  rcases hv a i with ⟨⟨d,hd⟩,⟨e,he⟩⟩
  exact ⟨⟨d,aux a _ _ d hd⟩,⟨e,aux a _ _ e he⟩⟩

end NumberCube.Geometry
