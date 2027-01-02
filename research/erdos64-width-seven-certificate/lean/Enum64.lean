import Byte64
namespace Enum64
open Link64 Policy Omit64 Byte64
abbrev Quad := Codec64.Byte × Codec64.Byte × Codec64.Byte × Codec64.Byte

def read (r : Read64.Rows) (q : Quad) : Raw64.Move :=
  decode r q.1.val (BitVec.ofNat 8 q.2.1.val) q.2.2.1.val q.2.2.2.val

def small (n : Nat) := (List.finRange 256).filter (fun i => decide (i.val < n))
def domain (r : Read64.Rows) : List Quad :=
  let k := (front r).length
  (small (r.length+1)).flatMap (fun p =>
    (small (2^k)).flatMap (fun b =>
      (small (k+1)).flatMap (fun s =>
        (small 4).map (fun f => (p,b,s,f)))))

variable {V : Type} [Fintype V] (E : Rel V) (layers : Layers)
theorem verified (i : Nat) (s : Key × (V → Nat)) (Q : V → Prop) (B : Rel V)
    (v : V) (sk A : V → Prop) (f : Nat)
    (represents : rep E layers i s Q B)
    (width : (front (Codec64.parse s.1).rows).length ≤ 7)
    (c : candidate E Q B s.2 v sk A f 7) :
    ∃ q ∈ domain (Codec64.parse s.1).rows, read (Codec64.parse s.1).rows q =
      record E Q s.2 v sk A f (Codec64.parse s.1).rows.length := by
  obtain ⟨_,a,eq,labelsOK⟩ := represents
  rw [← eq,Codec64.roundtrip] at width ⊢
  change (front a.rows).length ≤ 7 at width
  obtain ⟨p,b,t,hp,hb,ht,hf,he⟩ := Byte64.verified a s.2 v sk A labelsOK width f c
  have bound := a.bound
  let q : Quad := (⟨p,by omega⟩,⟨b.toNat,b.isLt⟩,⟨t,by omega⟩,⟨f,by omega⟩)
  refine ⟨q,?_,?_⟩
  · refine List.mem_flatMap.mpr ⟨q.1,?_,List.mem_flatMap.mpr ⟨q.2.1,?_,
      List.mem_flatMap.mpr ⟨q.2.2.1,?_,List.mem_map.mpr ⟨q.2.2.2,?_,rfl⟩⟩⟩⟩
    all_goals simp only [small,List.mem_filter,List.mem_finRange,true_and,decide_eq_true_iff,q]
    all_goals first | exact hb | omega
  · simpa [read,q] using he
end Enum64
