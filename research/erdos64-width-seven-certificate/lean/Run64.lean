import Raw64
namespace Run64
open Link64 Policy Trace64 Targets Successor64 Raw64 Cert64
abbrev Choices := Key → List Move
def program (choose : Choices) : Program := fun k => (choose k).map (build k)
variable {V : Type} [Fintype V] (E : Rel V) (w : Nat) (layers : Layers) (choose : Choices)

-- Only the required move descriptor has to be listed. No isomorphism
-- or output graph is supplied by the selection hypothesis.
def includes :=
  ∀ i s Q B x skip lo hi,
    rep E layers i s Q B →
    step E Q B s.2 x skip →
    emits E Q x B skip w →
    Dispatch64.call E Q s.2 x skip lo hi →
    lo ≤ num (born E Q x) → num (born E Q x) ≤ hi →
    Cache64.clear E Q x →
    Mask64.Visits (mask s.2 (Pivot64.possible E Q B x skip lo))
      (mask s.2 (target E Q x)) (mask s.2 (Pivot64.possible E Q B x skip lo)) →
    (∀ u, Pivot64.possible E Q B x skip lo u →
      ((mask s.2 (target E Q x)).getLsbD (s.2 u) = true ↔ target E Q x u)) →
    description E Q x skip s.2 (Codec64.parse s.1).rows.length ∈ choose s.1

theorem run (G : Graph E) (selects : includes E w layers choose) :
    generates E w layers (generated (program choose)) := by
  intro i s Q B x sk lo hi kept st em c a b clear vis correct
  have hit := selects i s Q B x sk lo hi kept st em c a b clear vis correct
  obtain ⟨_,layout,eq,labels⟩ := kept
  rw [← eq,Codec64.roundtrip] at hit
  let m := description E Q x sk s.2 layout.rows.length
  let k := Codec64.encode layout.rows
  refine ⟨(build k m).1,_,⟨(build k m).2,?_,rfl⟩,Raw64.verified E Q B x sk G layout s.2 labels⟩
  rw [← eq]
  exact List.mem_map.mpr ⟨m,hit,rfl⟩

theorem verified [Nonempty V] (G : Graph E) (degree : ∀ u, num (E u) = 3)
    {n : Nat} (bags : Fin n → Finset V) (d : Bags.Decomp E w n bags)
    (cert : Proofs) (last : Nat)
    (init : [] ∈ layers 0) (nt : nonterminal layers)
    (empty : ∀ i, last ≤ i → layers i = [])
    (all : ∀ i, i < last → accepted layers (program choose) cert i = true)
    (selects : includes E w layers choose) : ¬ avoids E :=
  Cert64.verified E G degree bags d layers (program choose) cert last init nt empty all
    (run E w layers choose G selects)
end Run64
