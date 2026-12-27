import Masks

namespace NumberCube.Three

/-- Once two layers cover the nine sites, a single overlap at (r,s)
    determines the second layer from the first. -/
def partner (b : Mask) (r s : Fin 3) : Mask :=
  fun i j => (!b i j) || (i == r && j == s)

local instance (a b c : Mask) : Decidable (needs a b c) := by unfold needs; infer_instance

/- Of the two covering layers, at least one has an unaccompanied
   singleton in one of its in-plane directions. -/
set_option maxHeartbeats 10000000 in
lemma no_partner : ∀ b : Mask, ok b → ∀ r s, b r s = true →
    ok (partner b r s) → ∀ a ∈ table4,
    needs b a (partner b r s) → needs (partner b r s) a b → False := by
  decide +kernel

end NumberCube.Three
