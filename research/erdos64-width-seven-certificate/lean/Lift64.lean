import Bundle64

namespace Lift64
open Bundle64 Link64

/-- Only the child key is significant.  A larger page may place it at any index. -/
theorem transfer {k : Key} {a b : List Key} {m : Raw64.Move} {t : Ticket}
    (sub : ∀ x ∈ a, x ∈ b) (pass : link k a m t = true) :
    ∃ j, link k b m {t with dest := j} = true := by
  unfold link Cert64.checkOne at pass
  split at pass
  next h =>
    obtain ⟨j,hj,eq⟩ := List.getElem_of_mem (sub _ (List.getElem_mem h))
    refine ⟨j,?_⟩
    unfold link Cert64.checkOne
    rw [dif_pos hj,eq]
    exact pass
  next => contradiction

/-- A local certificate extends to any page containing its child keys. -/
theorem promote {k : Key} {a b : List Key}
    (sub : ∀ x ∈ a, x ∈ b) (ok : ready k a) : ready k b := by
  refine ⟨ok.1,?_⟩
  intro m hm
  rcases ok.2 m hm with ⟨t,pass⟩ | bad
  · obtain ⟨j,h⟩ := transfer sub pass
    exact Or.inl ⟨_,h⟩
  · exact Or.inr bad

end Lift64
