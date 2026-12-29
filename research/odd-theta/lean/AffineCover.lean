import Std

/- A checker for integer intervals partitioned into isolated marks and
   arithmetical progressions. Counts u and v may be zero independently. -/
namespace NumberCube.AffineCover

structure Form where
  c : Int
  a : Int
  b : Int
deriving DecidableEq, Repr

def Form.val (p : Form) (u v : Int) := p.c + p.a*u + p.b*v

def plus (p q : Form) : Form := ⟨p.c+q.c, p.a+q.a, p.b+q.b⟩
def one : Form := ⟨1,0,0⟩
def axis (b : Bool) : Form := if b then ⟨0,0,1⟩ else ⟨0,1,0⟩
def count (b : Bool) (u v : Int) := if b then v else u

@[simp] theorem val_plus (p q : Form) (u v : Int) :
    (plus p q).val u v = p.val u v + q.val u v := by
  simp only [plus, Form.val, Int.add_mul]
  omega

@[simp] theorem val_one (u v : Int) : one.val u v = 1 := by simp [one, Form.val]
@[simp] theorem val_axis (b : Bool) (u v : Int) :
    (axis b).val u v = count b u v := by cases b <;> simp [axis, Form.val, count]

structure Run where
  start : Form
  step : Int
deriving DecidableEq, Repr

structure System where
  fixed : Nat → Form
  moving : Bool → Nat → Run
  nf : Nat
  nm : Nat

def Hit (S : System) (u v x : Int) : Prop :=
  (∃ i, i < S.nf ∧ x = (S.fixed i).val u v) ∨
  ∃ b k i, k < S.nm ∧ 0 ≤ i ∧ i < count b u v ∧
    x = (S.moving b k).start.val u v + (S.moving b k).step*i

inductive Tile where
  | point (k : Nat)
  | up (b : Bool) (k : Nat)
  | down (b : Bool) (k : Nat)
  | evenOdd (b : Bool) (k l : Nat)
  | reversed (b : Bool) (k l : Nat)

def next (x : Form) : Tile → Form
  | .point _ => plus x one
  | .up b _ | .down b _ => plus x (axis b)
  | .evenOdd b _ _ | .reversed b _ _ => plus (plus x (axis b)) (axis b)

def valid (S : System) (x : Form) : Tile → Bool
  | .point k => decide (k < S.nf ∧ S.fixed k = x)
  | .up b k => decide (k < S.nm ∧ S.moving b k = ⟨x,1⟩)
  | .down b k => decide (k < S.nm ∧ S.moving b k = ⟨plus (plus x (axis b)) ⟨-1,0,0⟩,-1⟩)
  | .evenOdd b k l => decide (k < S.nm ∧ l < S.nm ∧
      S.moving b k = ⟨x,2⟩ ∧ S.moving b l = ⟨plus x one,2⟩)
  | .reversed b k l =>
    let y := plus (plus x (axis b)) (axis b)
    decide (k < S.nm ∧ l < S.nm ∧
      S.moving b k = ⟨plus y ⟨-2,0,0⟩,-2⟩ ∧ S.moving b l = ⟨plus y ⟨-1,0,0⟩,-2⟩)

def check (S : System) (last : Form) : Form → List Tile → Bool
  | x, [] => decide (x = last)
  | x, t :: ts => valid S x t && check S last (next x t) ts

private theorem piece {S : System} {x : Form} {t : Tile} {u v z : Int}
    (h : valid S x t = true) (lo : x.val u v ≤ z) (hi : z < (next x t).val u v) :
    Hit S u v z := by
  cases t <;> simp only [next,val_plus,val_one,val_axis] at hi <;>
    simp only [valid,decide_eq_true_eq] at h
  · rename_i k
    exact Or.inl ⟨k,h.1,by rw [h.2]; omega⟩
  · rename_i b k
    refine Or.inr ⟨b,k,z-x.val u v,h.1,by omega,by omega,?_⟩
    rw [h.2]
    simp
    omega
  · rename_i b k
    refine Or.inr ⟨b,k,count b u v-1-(z-x.val u v),h.1,by omega,by omega,?_⟩
    rw [h.2]
    simp only [val_plus,val_axis]
    have a : (Form.mk (-1) 0 0).val u v = -1 := by simp [Form.val]
    rw [a]
    omega
  · rename_i b k l
    let i := (z-x.val u v)/2
    have h1 : 0 ≤ i := by unfold i; omega
    have h2 : i < count b u v := by unfold i; omega
    by_cases h3 : z = x.val u v + 2*i
    · refine Or.inr ⟨b,k,i,h.1,h1,h2,?_⟩
      rw [h.2.2.1]
      exact h3
    · refine Or.inr ⟨b,l,i,h.2.1,h1,h2,?_⟩
      rw [h.2.2.2]
      simp only [val_plus,val_one]
      unfold i at *
      omega
  · rename_i b k l
    let i := count b u v - 1 - (z-x.val u v)/2
    have h1 : 0 ≤ i := by unfold i; omega
    have h2 : i < count b u v := by unfold i; omega
    have a : (Form.mk (-2) 0 0).val u v = -2 := by simp [Form.val]
    have a' : (Form.mk (-1) 0 0).val u v = -1 := by simp [Form.val]
    by_cases h3 : z = x.val u v + 2*count b u v - 2 - 2*i
    · refine Or.inr ⟨b,k,i,h.1,h1,h2,?_⟩
      rw [h.2.2.1]
      simp only [val_plus,val_axis,a]
      omega
    · refine Or.inr ⟨b,l,i,h.2.1,h1,h2,?_⟩
      rw [h.2.2.2]
      simp only [val_plus,val_axis,a']
      unfold i at *
      omega

/-- A checked chain covers the whole half-open interval for arbitrary parameters. -/
theorem sound {S : System} {first last : Form} {steps : List Tile}
    (ok : check S last first steps = true) {u v z : Int}
    (lo : first.val u v ≤ z) (hi : z < last.val u v) : Hit S u v z := by
  induction steps generalizing first with
  | nil =>
      simp only [check,decide_eq_true_eq] at ok
      rw [ok] at lo
      omega
  | cons t ts ih =>
      simp only [check,Bool.and_eq_true] at ok
      by_cases h : z < (next first t).val u v
      · exact piece ok.1 lo h
      · exact ih ok.2 (by omega)

end NumberCube.AffineCover
