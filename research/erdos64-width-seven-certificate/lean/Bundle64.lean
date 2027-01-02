import Quick64
namespace Bundle64
open scoped Classical
open Link64 Policy Trace64 Targets Successor64 Exchange7 Omit64

structure Ticket where
  dest : Nat
  perm : List Nat
  inv : List Nat

def cvt {n : Nat} (l : List Nat) (i : Fin n) : Fin n :=
  ⟨(l.getD i.val 0)%n,Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩

def link (k : Key) (next : List Key) (m : Raw64.Move) (t : Ticket) :=
  Cert64.checkOne next (Raw64.build k m) ⟨t.dest,cvt t.perm,cvt t.inv⟩

def ready (k : Key) (next : List Key) :=
  let r := (Codec64.parse k).rows
  (Byte64.front r).length ≤ 7 ∧
    ∀ m ∈ Fast64.moves r, (∃ t, link k next m t = true) ∨
      (∃ path, Audit64.excludes r m path = true)

def test (k : Key) (next : List Key) (xs : List (Raw64.Move × Ticket)) :=
  xs.all fun p => link k next p.1 p.2

theorem bundle (k : Key) (next : List Key) (xs : List (Raw64.Move × Ticket))
    (paths : List (Audit64.Path (Codec64.parse k).rows))
    (coverage : Quick64.row (Codec64.parse k).rows (xs.map Prod.fst) paths = true)
    (links : test k next xs = true) : ready k next := by
  obtain ⟨w,h⟩ := Bool.and_eq_true_iff.mp coverage
  refine ⟨of_decide_eq_true w,?_⟩
  intro m hm
  rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp h m hm) with mem|bad
  · obtain ⟨⟨u,t⟩,ht,rfl⟩ := List.mem_map.mp (of_decide_eq_true mem)
    exact .inl ⟨t,List.all_eq_true.mp links _ ht⟩
  · obtain ⟨p,_,hp⟩ := List.any_eq_true.mp bad
    exact .inr ⟨p,hp⟩

theorem verified {V : Type} [Fintype V] [Nonempty V] (E : Rel V) (G : Policy.Graph E)
    (degree : ∀ u, num (E u) = 3) {n : Nat} (bags : Fin n → Finset V)
    (d : Bags.Decomp E 7 n bags) (layers : Layers)
    (init : [] ∈ layers 0) (nt : nonterminal layers)
    (all : ∀ i k, k ∈ layers i → ready k (layers (i+1))) : ¬ avoids E := by
  intro clean
  refine Dispatch64.verified E 7 (rep E layers) Prod.snd False G degree bags d (root E init)
    (fun _ _ _ _ h => indices E h) ?_ (fun _ _ _ _ h => active E nt h) (fun h => h) clean
  intro i s Q B x sk lo hi kept st em _ _ _ _ _ _
  obtain ⟨width,ok⟩ := all i s.1 kept.1
  have c := needed G st em (indices E kept).2
  have mem := Eligible64.verified G layers i s x sk _ _ kept width c
  have hit := ok _ (Fast64.verified _ _ mem)
  obtain ⟨_,layout,enc,lab⟩ := kept
  rcases hit with ⟨t,good⟩|bad
  case inr =>
    rw [← enc,Codec64.roundtrip] at bad
    obtain ⟨p,h⟩ := bad
    exact .inl (safe (Trace64.sound E G clean Q x st.1) (Audit64.reject layout s.2 lab x sk _ _ c p h))
  unfold link at good
  rw [← enc,Codec64.roundtrip] at good
  unfold Cert64.checkOne at good
  split at good
  next h =>
    obtain ⟨a,key⟩ := Witness64.verified _ _ _ _ good
    have iso := Raw64.verified E Q B x sk G layout s.2 lab
    obtain ⟨b,r⟩ := transport iso a
    let label : V → Nat := fun y => if h : known E (add Q x) y then (b.index ⟨y,h⟩).val else 0
    refine .inr ⟨(_,label),List.getElem_mem h,b,?_,?_⟩
    · rw [r]; exact key
    · intro u; simp only [label,dif_pos u.property]
  next => contradiction
end Bundle64
