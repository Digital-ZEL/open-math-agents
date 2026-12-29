import KeyGroups
/-! Disjoint root sets suffice to merge verified parent tables. -/
namespace MergeKeys
open KeyGroups
def projects (ps rs : List Nat) :=
  ps.all (fun p => rs.contains (p % 2^55))

theorem separate {a b ra rb : List Nat} (left : projects a ra = true)
    (right : projects b rb = true) (apart : ra.Disjoint rb) : a.Disjoint b := by
  intro p h k
  exact apart (List.contains_iff_mem.mp (List.all_eq_true.mp left p h))
    (List.contains_iff_mem.mp (List.all_eq_true.mp right p k))

theorem merge {x y : List Group} {a b : List Nat}
    (nx : (x.map Prod.fst).Nodup) (ny : (y.map Prod.fst).Nodup)
    (left : projects (x.map Prod.fst) a = true)
    (right : projects (y.map Prod.fst) b = true) (apart : a.Disjoint b)
    (fx : x.all fits = true) (fy : y.all fits = true) :
    ((x ++ y).map Prod.fst).Nodup ∧ ((x ++ y).flatMap Prod.snd).Nodup ∧
    (x ++ y).all fits = true := by
  have np : ((x ++ y).map Prod.fst).Nodup := by
    rw [List.map_append]
    exact List.nodup_append.mpr ⟨nx,ny,List.disjoint_iff_ne.mp (separate left right apart)⟩
  have ok : (x ++ y).all fits = true := by rw [List.all_append,fx,fy]; rfl
  exact ⟨np,distinct _ np ok,ok⟩
end MergeKeys
