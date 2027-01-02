import Std
namespace Codec64
abbrev Byte := Fin 256
abbrev Index := Fin 126
structure Row where
  active : Bool
  edges : List Index
  bans : List Index
structure Acc where
  edges : List Index
  bans : List Index
  rows : List Row

def edge (i : Index) : Byte := ⟨4+i.val, by omega⟩
def ban (i : Index) : Byte := ⟨130+i.val, by omega⟩
def header (b : Bool) : Byte := if b then 1 else 0

def readByte (b : Byte) (s : Acc) : Acc :=
  if h : b.val < 4 then ⟨[],[], ⟨b.val != 0,s.edges,s.bans⟩::s.rows⟩
  else if k : b.val < 130 then
    {s with edges := ⟨b.val-4,by omega⟩::s.edges}
  else {s with bans := ⟨b.val-130,by omega⟩::s.bans}

def encode (rs : List Row) := rs.flatMap fun r =>
  header r.active :: (r.edges.map edge ++ r.bans.map ban)

def parse (bs : List Byte) := bs.foldr readByte ⟨[],[],[]⟩

theorem edges (l : List Index) (s : Acc) :
    (l.map edge).foldr readByte s = {s with edges := l ++ s.edges} := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [List.map_cons,List.foldr_cons,ih,readByte,edge]
    rw [dif_neg (by omega),dif_pos (by omega)]
    simp

theorem bans (l : List Index) (s : Acc) :
    (l.map ban).foldr readByte s = {s with bans := l ++ s.bans} := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [List.map_cons,List.foldr_cons,ih,readByte,ban]
    rw [dif_neg (by omega),dif_neg (by omega)]
    simp

theorem roundtrip (rs : List Row) : parse (encode rs) = ⟨[],[],rs⟩ := by
  unfold parse encode
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    simp only [List.flatMap_cons,List.cons_append,List.foldr_cons,List.foldr_append,ih,bans,edges,List.append_nil]
    cases r with
    | mk b e f => cases b <;> rfl

structure Graph (V : Type) where
  active : V → Bool
  edge : V → V → Prop
  ban : V → V → Prop

/-- A labeling and its upper-triangle record, before serialization. -/
structure Layout {V : Type} (G : Graph V) where
  rows : List Row
  bound : rows.length ≤ 126
  name : Fin rows.length → V
  index : V → Fin rows.length
  left : ∀ i, index (name i) = i
  right : ∀ v, name (index v) = v
  status : ∀ i, G.active (name i) = (rows.get i).active
  adj : ∀ i j, G.edge (name i) (name j) ↔
    (i.val < j.val ∧ ⟨i.val,by omega⟩ ∈ (rows.get j).edges) ∨
    (j.val < i.val ∧ ⟨j.val,by omega⟩ ∈ (rows.get i).edges)
  forbidden : ∀ i j, G.ban (name i) (name j) ↔
    (i.val < j.val ∧ ⟨i.val,by omega⟩ ∈ (rows.get j).bans) ∨
    (j.val < i.val ∧ ⟨j.val,by omega⟩ ∈ (rows.get i).bans)

variable {V W : Type} {G : Graph V} {H : Graph W}
def isomorphic (G : Graph V) (H : Graph W) :=
  ∃ (f : V → W) (g : W → V), (∀ v, g (f v) = v) ∧ (∀ w, f (g w) = w) ∧
    (∀ v, G.active v = H.active (f v)) ∧
    (∀ v u, G.edge v u ↔ H.edge (f v) (f u)) ∧
    (∀ v u, G.ban v u ↔ H.ban (f v) (f u))

theorem verified (a : Layout G) (b : Layout H)
    (eq : encode a.rows = encode b.rows) : isomorphic G H := by
  have h := congrArg (fun bs => (parse bs).rows) eq
  simp only [roundtrip] at h
  cases a with
  | mk x _ p i pi ip s e d =>
    cases b with
    | mk y _ q j qj jq t f k =>
      change x = y at h
      subst y
      refine ⟨fun v => q (i v),fun w => p (j w),?_,?_,?_,?_,?_⟩
      · intro v; simp [qj,ip]
      · intro w; simp [pi,jq]
      · intro v; simpa only [ip] using (s (i v)).trans (t (i v)).symm
      · intro v u; simpa only [ip] using (e (i v) (i u)).trans (f (i v) (i u)).symm
      · intro v u; simpa only [ip] using (d (i v) (i u)).trans (k (i v) (i u)).symm
end Codec64
