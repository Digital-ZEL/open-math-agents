import Quick64
namespace Edge64
open Link64 Raw64 Cert64 Policy Targets Trace64

structure Ticket where
  dest : Nat
  perm : List Nat
  inv : List Nat

def atIdx {n : Nat} (p : List Nat) (i : Fin n) : Fin n :=
  let j := p.getD i.val n
  if h : j < n then ⟨j,h⟩ else i

def link (n : Nat) (t : Ticket) : Link n := ⟨t.dest,atIdx t.perm,atIdx t.inv⟩

def good (n : Nat) (p : List Nat) :=
  decide (p.length = n) && p.all (fun x => decide (x < n))

def test (next : List Key) (k : Key) (m : Move) (t : Ticket) :=
  let c := build k m
  good c.1 t.perm && good c.1 t.inv && checkOne next c (link c.1 t)

def check (next : List Key) (k : Key) : List Move → List Ticket → Bool
  | [],[] => true
  | m::ms,t::ts => test next k m t && check next k ms ts
  | _,_ => false

theorem hit {next : List Key} {k : Key} {ms : List Move} {ts : List Ticket}
    (ok : check next k ms ts = true) (m : Move) (h : m ∈ ms) :
    ∃ t, checkOne next (build k m) (link (build k m).1 t) = true := by
  induction ms generalizing ts with
  | nil => simp at h
  | cons a l ih =>
    cases ts with
    | nil => simp [check] at ok
    | cons t tail =>
      obtain ⟨aok,lok⟩ := Bool.and_eq_true_iff.mp ok
      rcases List.mem_cons.mp h with rfl|mem
      · exact ⟨t,(Bool.and_eq_true_iff.mp aok).2⟩
      · exact ih lok mem

abbrev Closed (next : List Key) (k : Key) (ms : List Move) :=
  ∀ c ∈ ms.map (build k), ∃ (j : Fin next.length) (a : Codec64.Layout (Witness64.graph c.2)),
    Codec64.encode a.rows = next.get j

theorem verified {next : List Key} {k : Key} {ms : List Move} {ts : List Ticket}
    (ok : check next k ms ts = true) : Closed next k ms := by
  intro c mem
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp mem
  obtain ⟨t,g⟩ := hit ok m hm
  unfold checkOne at g
  split at g
  next h =>
    obtain ⟨a,e⟩ := Witness64.verified _ _ _ _ g
    exact ⟨⟨_,h⟩,a,e⟩
  next => contradiction

end Edge64
