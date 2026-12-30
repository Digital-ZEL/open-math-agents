namespace Unified
def a : List (List Nat) := [[3,8],[4,7],[2,5,9],[2,6,9],[4,5,6,7,8,9]]
def b : List (List Nat) := [[2,9],[3,6,7,8]]
def e : List Nat := [4,5,6,7]
def g : List Nat := [3,4,5,6,7]
def y : List (List Nat) := [[2,9],[3,8],[4,7],[5,6]]
def shift (x : Nat) (c : List Nat) : Nat :=
  c.foldl (fun s k => s ||| (x <<< k)) 0
def hit (x : Nat) : Bool :=
  [4,8,16,32,64,128,256].any fun i => x.testBit i
def cover (xs zs : List Nat) (tagged : Bool) : Bool :=
  xs.all fun t => a.all fun u => b.all fun v =>
    let z := shift (shift t u) v
    (if tagged then zs.any (fun k => k &&& z == k) else true) &&
    (v != [2,9] || zs.any fun k => k &&& (shift z e) == k)
def plain (xs zs : List Nat) : Bool :=
  xs.all fun t => a.all fun u => b.all fun v =>
    let z := shift (shift t u) v
    zs.any fun k => k &&& z == k

def check (xs : List Nat) (zero tagged : Bool) : Bool :=
  xs.all fun t => ([[0]] ++ a ++ b).all fun u =>
    [false,true].all fun early =>
      [false,true].all fun extra =>
        (extra && u != [2,9]) ||
        let v := shift t u
        let w := if early then shift v e else v
        let x := if extra then shift w e else w
        (List.range 5).all fun k =>
          let z := (List.replicate k g).foldl shift x
          let h := tagged || early || extra || k != 0
          (y ++ [e]).all fun c =>
            (!h && (c != e || (zero && u == [0]))) ||
            (zero && c == [5,6] &&
              ((u == [0] && early && k == 0) ||
               (u == [2,9] && k + early.toNat + extra.toNat == 1))) ||
            hit (shift z c)
set_option maxRecDepth 16384
set_option maxHeartbeats 32000000
def p0 : List Nat := [1]
def q0 : List Nat := []
def p1 : List Nat := [64640, 74304, 118336, 136224, 280720, 297232]
def q1 : List Nat := [16776192, 32497152]
def p2 : List Nat := [2147368960, 4294909952, 4937519104, 10044131328, 15569111040, 17873142784, 19750085632, 20561732608, 37944513024, 40176542208, 73859909888, 79000342784]
def q2 : List Nat := [549755682816, 4260607279104, 140737487306752]
def p3 : List Nat := [70368729497600, 140737481015296, 281474973040640, 324139489689600, 667394898001920, 1296557963542528, 1316643525951488, 1365264453664768, 2342738939904000, 4977896043724800, 5186231854317568, 5266574121123840, 5407865694208000, 19366364933033984, 20744927417274368]
def q3 : List Nat := [18014398492704768, 4611686018293170176, 1180591620716337561600]
def p4 : List Nat := [2305843007334645760, 4611686017487863808, 9223372036385013760, 21247344735856623616, 84989378945880162304, 87477919159800561664, 89619221208339841024, 172575668185847562240, 307067763157390852096, 339957515783597195264, 359057884647284277248, 652480946629689999360, 690302672761124290560, 1359830063134391140352, 1417930044468908785664, 5076848993986872410112, 5439320252537564626944]
def q4 : List Nat := [590295810356558168064, 151115727451811466969088, 38685626227667996151644160, 9903520314283041099681366016]
theorem coverage :
  p0 = [1] ∧
  q0 = [] ∧
  check p0 true false = true ∧
  check q0 true true = true ∧
  plain p0 p1 = true ∧
  cover p0 q1 false = true ∧
  cover q0 q1 true = true ∧
  check p1 false false = true ∧
  check q1 false true = true ∧
  plain p1 p2 = true ∧
  cover p1 q2 false = true ∧
  cover q1 q2 true = true ∧
  check p2 false false = true ∧
  check q2 false true = true ∧
  plain p2 p3 = true ∧
  cover p2 q3 false = true ∧
  cover q2 q3 true = true ∧
  check p3 false false = true ∧
  check q3 false true = true ∧
  plain p3 p4 = true ∧
  cover p3 q4 false = true ∧
  cover q3 q4 true = true ∧
  check p4 false false = true ∧
  check q4 false true = true := by
  decide +kernel

def dist (i : Nat) := min (i%9) (9-i%9)
def arcs (d : Nat) := [d+1,10-d]
def block (u : List Nat) := shift (shift 1 e) u
def contains (s lo hi : Nat) : Bool :=
  (List.range (hi+1-lo)).all fun i => s.testBit (lo+i)
def revisit (d : Nat) : Bool :=
  let s := block (arcs d) ||| shift (block (arcs (d-1))) [5,6] |||
    shift (block (arcs (dist (d+1)))) [5,6]
  contains s (d+5) (24-d)
def bypass (d : Nat) : Bool :=
  let s := block (arcs d) ||| shift (block (arcs (dist (4-d)))) [2,9] |||
    shift (block (arcs (dist (4+d)))) [2,9]
  if d == 3 then contains s 8 19 && contains s 21 25
  else contains s (d+5) (22+d)
theorem certificate :
    (
  p0 = [1] ∧
  q0 = [] ∧
  check p0 true false = true ∧
  check q0 true true = true ∧
  plain p0 p1 = true ∧
  cover p0 q1 false = true ∧
  cover q0 q1 true = true ∧
  check p1 false false = true ∧
  check q1 false true = true ∧
  plain p1 p2 = true ∧
  cover p1 q2 false = true ∧
  cover q1 q2 true = true ∧
  check p2 false false = true ∧
  check q2 false true = true ∧
  plain p2 p3 = true ∧
  cover p2 q3 false = true ∧
  cover q2 q3 true = true ∧
  check p3 false false = true ∧
  check q3 false true = true ∧
  plain p3 p4 = true ∧
  cover p3 q4 false = true ∧
  cover q3 q4 true = true ∧
  check p4 false false = true ∧
  check q4 false true = true) ∧
    [2,3,4].all revisit = true ∧ [1,2,3].all bypass = true ∧
    hit (block [2,9]) = true ∧
    hit (shift (block [5,6]) [4,7]) = true ∧
    hit (shift (block [5,6]) [5,6]) = true ∧
    [[2,5,9],[2,6,9],[3,6,7,8]].all (fun c =>
      hit (shift (shift (shift 1 g) [5,6]) c)) = true ∧
    contains (shift (block [3,8]) [2,9]) 14 19 = true := by
  exact ⟨coverage, by decide +kernel⟩
end Unified
#print axioms Unified.certificate
