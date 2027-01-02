import SixBridge
namespace Suffix64
open Bundle64 Joined64 Link64 Policy Trace64 Targets Remaining64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

def levels (xs : List Page) : Layers
  | 0 => keys0
  | 1 => keys1
  | 2 => keys2
  | 3 => keys3
  | 4 => keys4
  | 5 => keys5
  | i+6 => keys xs i

theorem live5 : keys5.all activeKey = true := by decide +kernel

theorem verified {V : Type} [Fintype V] [Nonempty V] (E : Rel V) (G : Policy.Graph E)
    (degree : ∀ u, num (E u) = 3) {n : Nat} (bags : Fin n → Finset V)
    (d : Bags.Decomp E 7 n bags) (data : Evidence) (rest : List Page)
    (pass : check ((keys6,data)::rest) = true) : ¬ avoids E := by
  let xs := (keys6,data)::rest
  apply Bundle64.verified E G degree bags d (Suffix64.levels xs) (by change [] ∈ keys0; decide)
  · intro i k mem nz
    have live : activeKey k = true := by
      match i with
      | 0 => exact (nz rfl).elim
      | 1 => exact List.all_eq_true.mp fronts.1 k mem
      | 2 => exact List.all_eq_true.mp fronts.2.1 k mem
      | 3 => exact List.all_eq_true.mp fronts.2.2.1 k mem
      | 4 => exact List.all_eq_true.mp fronts.2.2.2 k mem
      | 5 => exact List.all_eq_true.mp live5 k mem
      | i+6 => exact (sound xs pass i k mem).1
    obtain ⟨j,_,act⟩ := List.any_eq_true.mp live
    exact ⟨j,act⟩
  · intro i k mem
    match i with
    | 0 => exact step0 k mem
    | 1 => exact step1 k mem
    | 2 => exact step2 k mem
    | 3 => exact step3 k mem
    | 4 => exact step4 k mem
    | 5 => exact step5 k mem
    | i+6 => exact (sound xs pass i k mem).2
end Suffix64
