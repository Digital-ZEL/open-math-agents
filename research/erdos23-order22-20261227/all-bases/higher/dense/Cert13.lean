import Std

/-! A graph is encoded by thirteen consecutive thirteen-bit rows. The low bit of each
row represents vertex zero. All edge costs count ordered pairs. -/
namespace Core13
abbrev I := Fin 13
structure Row where
  g : Nat
  cuts : List (Nat × Nat)
  maxes : List Nat

def bit (m : Nat) (x : I) : Bool := m.testBit x.val
def edge (g : Nat) (x y : I) : Bool := g.testBit (13 * x.val + y.val)
def base (g s : Nat) : Nat :=
  ((List.finRange 13).map fun x =>
    ((List.finRange 13).map fun y =>
      if edge g x y && bit s x == bit s y then 1 else 0).sum).sum

def cnt (m : Nat) : Nat :=
  ((List.finRange 13).map fun i => if bit m i then 1 else 0).sum
def fee (m s : Nat) := min (cnt (m &&& s)) (1 + cnt (m &&& (8191 ^^^ s)))
def wt (r : Row) := (r.cuts.map Prod.snd).sum

def containsEdge (g j : Nat) : Bool := (List.finRange 13).any fun i =>
  bit j i && ((g >>> (13 * i.val)) &&& j != 0)

def covers (r : Row) := (List.range 8192).all fun j =>
  containsEdge r.g j || r.maxes.any (fun m => (j &&& m) == j)

def cert (r : Row) : Bool :=
  decide (0 < wt r) && covers r &&
  r.maxes.all fun m => decide ((r.cuts.map fun c =>
    c.2 * (base r.g c.1 + 16 * fee m c.1)).sum < 36 * wt r)

end Core13
