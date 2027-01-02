import EightBridge
import Closure64
namespace AfterEight
open Bundle64 Joined64 Link64 Policy Trace64 Targets Remaining64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

theorem live7 : keys7.all activeKey = true := by decide +kernel

theorem closed {V : Type} [Fintype V] [Nonempty V] (E : Rel V) (G : Policy.Graph E)
    (degree : ∀ u, num (E u) = 3) {n : Nat} (bags : Fin n → Finset V)
    (d : Bags.Decomp E 7 n bags) (h : Closure64.closedOver keys8) : ¬ avoids E := by
  apply Closure64.verified E G degree bags d
  refine Closure64.prepend (b := keys2) (fun k hk => ⟨List.all_eq_true.mp fronts.1 k hk,step1 k hk⟩) ?_
  refine Closure64.prepend (b := keys3) (fun k hk => ⟨List.all_eq_true.mp fronts.2.1 k hk,step2 k hk⟩) ?_
  refine Closure64.prepend (b := keys4) (fun k hk => ⟨List.all_eq_true.mp fronts.2.2.1 k hk,step3 k hk⟩) ?_
  refine Closure64.prepend (b := keys5) (fun k hk => ⟨List.all_eq_true.mp fronts.2.2.2 k hk,step4 k hk⟩) ?_
  refine Closure64.prepend (b := keys6) (fun k hk => ⟨List.all_eq_true.mp Suffix64.live5 k hk,step5 k hk⟩) ?_
  refine Closure64.prepend (b := keys7) (fun k hk => ⟨List.all_eq_true.mp AfterSeven.live6 k hk,step6 k hk⟩) ?_
  refine Closure64.prepend (b := keys8) (fun k hk => ⟨List.all_eq_true.mp live7 k hk,step7 k hk⟩) ?_
  exact h

theorem verified {V : Type} [Fintype V] [Nonempty V] (E : Rel V) (G : Policy.Graph E)
    (degree : ∀ u, num (E u) = 3) {n : Nat} (bags : Fin n → Finset V)
    (d : Bags.Decomp E 7 n bags) (data : Evidence) (rest : List Page)
    (pass : check ((keys8,data)::rest) = true) : ¬ avoids E :=
  closed E G degree bags d (Closure64.ofCheck _ pass)

end AfterEight
