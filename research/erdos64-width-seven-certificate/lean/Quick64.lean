import Fast64
namespace Quick64
open Audit64 Link64 Read64 Raw64 Policy Targets

def row (r : Rows) (listed : List Move) (paths : List (Path r)) :=
  decide ((Byte64.front r).length ≤ 7) &&
  (Fast64.moves r).all (fun m => decide (m ∈ listed) || paths.any (excludes r m))

def layer (choose : Run64.Choices) (proofs : Evidence) (keys : List Key) :=
  keys.all fun k =>
    let r := (Codec64.parse k).rows
    row r (choose k) (proofs k r)

theorem sound (choose : Run64.Choices) (proofs : Evidence) (keys : List Key)
    (ok : layer choose proofs keys = true) : Audit64.layer choose proofs keys = true := by
  apply List.all_eq_true.mpr
  intro k hk
  obtain ⟨w,all⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok k hk)
  exact Bool.and_eq_true_iff.mpr ⟨w,List.all_eq_true.mpr fun m h =>
    List.all_eq_true.mp all m (Fast64.verified _ _ h)⟩

variable {V : Type} [Fintype V] {E : Rel V}
theorem verified [Nonempty V] (G : Graph E) (degree : ∀ u, num (E u) = 3)
    {n : Nat} (bags : Fin n → Finset V) (d : Bags.Decomp E 7 n bags)
    (layers : Layers) (choose : Run64.Choices) (proofs : Evidence)
    (cert : Cert64.Proofs) (last : Nat)
    (init : [] ∈ layers 0) (nt : nonterminal layers)
    (empty : ∀ i, last ≤ i → layers i = [])
    (all : ∀ i, i < last → Cert64.accepted layers (Run64.program choose) cert i = true)
    (audit : ∀ i, i < last → layer choose proofs (layers i) = true) : ¬ Trace64.avoids E := by
  exact Audit64.verified G degree bags d layers choose proofs cert last init nt empty all
    (fun i hi => sound choose proofs _ (audit i hi))
end Quick64
