import Uni13B000
import Just13
namespace Core13.Universal
open Finset
set_option maxRecDepth 120000
set_option maxHeartbeats 500000000
theorem count : Uni13B000.length = 82 := by decide +kernel
theorem verified {α : Type} (N : Finset α) (sz : N.card = 8) (r : Row) (listed : r ∈ Uni13B000)
    (m : α → ℕ) (bound : ∀ i ∈ N, m i < 8192)
    (ind : ∀ i ∈ N, ∀ x y, bit (m i) x → bit (m i) y → edge r.g x y = false) :
    ∃ s : ℕ, base r.g s + 2 * ∑ i ∈ N, fee (m i) s < 36 :=
  average N sz r (Quick13.justify r (List.all_eq_true.mp Uni13B000_ok r listed)) m bound ind
end Core13.Universal
