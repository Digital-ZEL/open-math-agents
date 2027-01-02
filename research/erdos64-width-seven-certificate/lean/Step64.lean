import Edge64
namespace Step64
open scoped Classical
open Link64 Raw64 Policy Targets Trace64 Omit64 Exchange7 Successor64 Audit64

def covered (next : List Key) (k : Key) :=
  ∃ (ms : List Move) (ps : List (Path (Codec64.parse k).rows)),
    Quick64.row (Codec64.parse k).rows ms ps = true ∧ Edge64.Closed next k ms

def advance (current next : List Key) := ∀ k ∈ current, covered next k

variable {V : Type} [Fintype V] {E : Rel V}
theorem verified [Nonempty V] (G : Graph E) (degree : ∀ u, num (E u) = 3)
    {n : Nat} (bags : Fin n → Finset V) (d : Bags.Decomp E 7 n bags)
    (layers : Layers) (init : [] ∈ layers 0) (nt : nonterminal layers)
    (all : ∀ i, advance (layers i) (layers (i+1))) : ¬ avoids E := by
  intro clean
  apply Dispatch64.verified E 7 (rep E layers) Prod.snd False G degree bags d (root E init)
    (fun _ _ _ _ h => indices E h) _ (fun _ _ _ _ h => active E nt h) (fun h => h) clean
  intro i s Q B x sk lo hi kept st em _ _ _ _ _ _
  right
  obtain ⟨ms,ps,ok,closed⟩ := all i s.1 kept.1
  obtain ⟨width,moves⟩ := Bool.and_eq_true_iff.mp ok
  have c := Omit64.needed G st em (indices E kept).2
  have mem := Fast64.verified _ _ (Eligible64.verified G layers i s x sk _ _ kept
    (of_decide_eq_true width) c)
  have res := List.all_eq_true.mp moves _ mem
  obtain ⟨_,layout,eq,lab⟩ := kept
  have hit : description E Q x sk s.2 (Codec64.parse s.1).rows.length ∈ ms := by
    rcases Bool.or_eq_true_iff.mp res with listed|exc
    · exact of_decide_eq_true listed
    obtain ⟨p,_,h⟩ := List.any_eq_true.mp exc
    apply False.elim
    apply Omit64.safe (Trace64.sound E G clean Q x st.1)
    have rows : (Codec64.parse s.1).rows = layout.rows := by rw [← eq,Codec64.roundtrip]
    have aux : ∀ (r : Read64.Rows), r = layout.rows → ∀ p : Path r,
        excludes r (record E Q s.2 x sk (target E Q x) (num (born E Q x)) r.length) p = true →
        obstruction E Q x (target E Q x) := by
      rintro _ rfl p hp
      exact Audit64.reject layout s.2 lab x sk _ _ c p hp
    exact aux _ rows p h
  rw [← eq,Codec64.roundtrip] at hit
  rw [← eq] at closed
  let m := description E Q x sk s.2 layout.rows.length
  let k := Codec64.encode layout.rows
  obtain ⟨j,b,e⟩ := closed (build k m) (List.mem_map.mpr ⟨m,hit,rfl⟩)
  obtain ⟨a,rows⟩ := transport (Raw64.verified E Q B x sk G layout s.2 lab) b
  let label := fun y => if h : known E (add Q x) y then (a.index ⟨y,h⟩).val else 0
  refine ⟨((layers (i+1)).get j,label),List.get_mem _ _,a,?_,?_⟩
  · exact (congrArg Codec64.encode rows).trans e
  · intro y
    simp only [label,dif_pos y.property]
end Step64
