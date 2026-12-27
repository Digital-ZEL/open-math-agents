import TileDefs

namespace NumberCube.Geometry.TileCheck

/- Each projection has two slots for point indices. A singleton repeats
   its index, a doubleton puts the source of the directed edge first.
   No condition is needed on the slots of an unoccupied projection. -/
structure Data where
  x : ℕ → ℕ
  y : ℕ → ℕ
  z : ℕ → ℕ
  single : ℕ → ℕ
  edge : ℕ → ℕ
  first : ℕ → ℕ
  second : ℕ → ℕ

def field (bits packed i : ℕ) : ℕ :=
  Nat.land (Nat.shiftRight packed (i * bits)) (2^bits - 1)

def wrap (n : ℕ) [NeZero n] (a : ℕ) : Fin n :=
  ⟨a % n, Nat.mod_lt a (Nat.pos_of_ne_zero (NeZero.ne n))⟩

def vertex (n : ℕ) [NeZero n] (D : Data) (i : ℕ) : Pt (Fin n) :=
  (wrap n (D.x i), wrap n (D.y i), wrap n (D.z i))

def idx {n : ℕ} (d : Fin 3) (p : Fin n × Fin n) : ℕ :=
  (d.val*n+p.1.val)*n+p.2.val

variable {n s : ℕ}

def slots (D : Data) (d : Fin 3) (p : Fin n × Fin n) (i : ℕ) : Bool :=
  let k := idx d p
  (D.first k == i) || (D.second k == i)

def edgeOK (D : Data) (d : Fin 3) (p q : Pt (Fin n)) (i j : ℕ) : Bool :=
  let k := idx d (pr d p)
  (D.first k == i) && (D.second k == j) && decide (pr d q = pr d p)

lemma edge_sound (D : Data) (v : Fin s → Pt (Fin n))
    (h : ∀ (t : Fin s) d, slots D d (pr d (v t)) t.val = true)
    (i j : Fin s) (d : Fin 3)
    (he : edgeOK D d (v i) (v j) i.val j.val = true) : onLine v d i j := by
  simp only [edgeOK,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at he
  intro t
  constructor
  · intro e
    have ht := h t d
    simp only [slots,e,he.1.1,he.1.2,Bool.or_eq_true,beq_iff_eq] at ht
    exact ht.imp (fun f => Fin.ext f.symm) (fun f => Fin.ext f.symm)
  · rintro (rfl|rfl)
    · rfl
    · exact he.2

/- A balanced scan bounds recursion depth even for the largest center. -/
def scan (f : ℕ → Bool) : ℕ → ℕ → Bool
  | 0, a => f a
  | d+1, a => scan f d a && scan f d (a+2^d)

lemma scanned (f : ℕ → Bool) (d a k : ℕ) (lo : a ≤ k) (hi : k < a+2^d)
    (h : scan f d a = true) : f k = true := by
  induction d generalizing a with
  | zero =>
    simp only [pow_zero] at hi
    have : k = a := by omega
    subst k
    exact h
  | succ d ih =>
    rw [scan,Bool.and_eq_true] at h
    rw [pow_succ] at hi
    by_cases hm : k < a+2^d
    · exact ih a lo hm h.1
    · exact ih (a+2^d) (by omega) (by omega) h.2

lemma all_three {f : Fin 3 → Prop} (a : f 0) (b : f 1) (c : f 2) (d : Fin 3) : f d := by
  have hd : d = 0 ∨ d = 1 ∨ d = 2 := by omega
  rcases hd with rfl|rfl|rfl
  · exact a
  · exact b
  · exact c

variable [NeZero n] (D : Data) (next : Fin s → Fin s) (extra : Pt (Fin n) → Bool)

def atPoint (i : Fin s) : Bool :=
  let p := vertex n D i.val
  let j := next i
  let checkDir := fun d => slots D d (pr d p) i.val
  checkDir 0 && checkDir 1 && checkDir 2 &&
    edgeOK D (wrap 3 (D.single i.val)) p p i.val i.val &&
    edgeOK D (wrap 3 (D.edge i.val)) p (vertex n D j.val) i.val j.val &&
    extra p

def check (depth : ℕ) : Bool :=
  decide (s ≤ 2^depth) &&
  scan (fun i => if h : i < s then atPoint D next extra ⟨i,h⟩ else true) depth 0

theorem sound (depth : ℕ) (hc : check D next extra depth = true) :
    ∃ v : Fin s → Pt (Fin n), IsRing v next ∧ ∀ i, extra (v i) = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq] at hc
  have h (i : Fin s) : atPoint D next extra i = true := by
    simpa only [dif_pos i.isLt] using scanned _ _ _ i.val (Nat.zero_le _) (by omega) hc.2
  simp only [atPoint,Bool.and_eq_true] at h
  let v := fun i : Fin s => vertex n D i.val
  have hs : ∀ (t : Fin s) d, slots D d (pr d (v t)) t.val = true := by
    intro t
    have h3 := (h t).1.1.1
    exact all_three h3.1.1 h3.1.2 h3.2
  refine ⟨v,?_,fun i => (h i).2⟩
  intro i
  exact ⟨⟨_,edge_sound D v hs i i _ (h i).1.1.2⟩,⟨_,edge_sound D v hs i (next i) _ (h i).1.2⟩⟩

end NumberCube.Geometry.TileCheck
