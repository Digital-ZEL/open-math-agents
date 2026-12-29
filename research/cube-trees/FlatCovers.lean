import HalfFifteen

namespace NumberCube.FlatCovers

variable (S : ℕ → ℤ → Prop)

/-- Allow both arbitrary parenthesization and dilation of any subtree. -/
inductive Tree : ℕ → ℤ → Prop where
  | seed {q t} : S q t → Tree q t
  | scale {q t} (h : ℕ) : Tree q t → Tree (q*(2*h+1)) ((2*(h:ℤ)+1)*t-h)
  | join {u v t} : Tree u t → Tree v (t+12*(u:ℤ)) → Tree (u+v) t

/-- A single seed with its own odd dilation. -/
inductive Piece : ℕ → ℤ → Prop where
  | mk {q t} (h : ℕ) : S q t → Piece (q*(2*h+1)) ((2*(h:ℤ)+1)*t-h)

/-- Left-associated concatenation with no internal dilations. -/
inductive Flat : ℕ → ℤ → Prop where
  | one {q t} : Piece S q t → Flat q t
  | more {u v t} : Flat u t → Piece S v (t+12*(u:ℤ)) → Flat (u+v) t

variable {S} {u v q : ℕ} {t : ℤ}

lemma pieceScale (p : Piece S q t) (h : ℕ) :
    Piece S (q*(2*h+1)) ((2*(h:ℤ)+1)*t-h) := by
  cases p with
  | @mk n a g ha =>
    convert Piece.mk (S := S) (g+h+2*g*h) ha using 1 <;> push_cast <;> ring

lemma flatScale (f : Flat S q t) (h : ℕ) :
    Flat S (q*(2*h+1)) ((2*(h:ℤ)+1)*t-h) := by
  induction f with
  | one p => exact .one (pieceScale p h)
  | @more a b s _ p ih =>
    rw [Nat.add_mul]
    apply Flat.more ih
    convert pieceScale p h using 1
    push_cast
    ring

lemma flatJoin (l : Flat S u t) (r : Flat S v (t+12*(u:ℤ))) :
    Flat S (u+v) t := by
  generalize e : t+12*(u:ℤ) = s at r
  induction r with
  | one p => rw [← e] at p; exact .more l p
  | @more a b x _ p ih =>
    rw [← Nat.add_assoc]
    apply Flat.more (ih e)
    convert p using 1
    omega

lemma pieceTree (p : Piece S q t) : Tree S q t := by
  cases p with
  | mk h a => exact .scale h (.seed a)

/-- The two recurrences have identical coverage for any seed predicate. -/
theorem normalization (S : ℕ → ℤ → Prop) (q : ℕ) (t : ℤ) :
    Tree S q t ↔ Flat S q t := by
  constructor
  · intro h
    induction h with
    | seed a => exact .one (by simpa using Piece.mk (S := S) 0 a)
    | scale h _ ih => exact flatScale ih h
    | join _ _ l r => exact flatJoin l r
  · intro h
    induction h with
    | one p => exact pieceTree p
    | more _ p ih => exact .join ih (pieceTree p)

end NumberCube.FlatCovers
