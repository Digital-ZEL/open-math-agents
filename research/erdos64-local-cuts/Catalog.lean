import Std
namespace Catalog

abbrev Graph := List (List Nat)
def data : List (Graph × List Nat × List Nat) := [
  ([[3], [3], [3], [0, 1, 2]], [3], [2, 2, 2]),
  ([[5], [4], [3], [2, 4, 5], [1, 3, 5], [0, 3, 4]], [5, 4, 3], [3, 3, 3]),
  ([[9], [8], [7], [5, 8, 9], [6, 7, 9], [3, 6, 8], [4, 5, 7], [2, 4, 6], [1, 3, 5], [0, 3, 4]], [9, 8, 6, 7, 5, 4, 3], [4, 4, 5]),
  ([[9], [8], [7], [7, 8, 9], [5, 6, 9], [4, 6, 8], [4, 5, 7], [2, 3, 6], [1, 3, 5], [0, 3, 4]], [9, 8, 6, 7, 5, 4, 3], [4, 4, 4]),
  ([[10], [9], [8], [6, 7, 10], [5, 6, 9], [4, 6, 8], [3, 4, 5], [3, 8, 9, 10], [2, 5, 7], [1, 4, 7], [0, 3, 7]], [10, 9, 7, 8, 6, 5, 4, 3], [4, 4, 4]),
  ([[10], [9], [8], [6, 9, 10], [5, 7, 10], [4, 7, 9], [3, 7, 8], [4, 5, 6, 8], [2, 6, 7], [1, 3, 5], [0, 3, 4]], [10, 7, 6, 9, 8, 5, 4, 3], [4, 5, 5]),
  ([[17], [16], [15], [10, 12, 17], [9, 11, 16], [8, 14, 17], [7, 13, 16], [6, 13, 15], [5, 14, 15], [4, 11, 13], [3, 12, 14], [4, 9, 12], [3, 10, 11], [6, 7, 9], [5, 8, 10], [2, 7, 8], [1, 4, 6], [0, 3, 5]], [14, 12, 11, 10, 9, 13, 8, 7, 17, 6, 16, 15, 5, 4, 3], [7, 5, 5])]

def adj (g : Graph) (x : Nat) := g[x]?.getD []

def walk (g : Graph) (x y : Nat) (seen : List Nat) : Nat → Bool
  | 0 => x == y
  | d+1 => x != y && (adj g x).any fun z =>
      !seen.contains z && walk g z y (z::seen) d

def paths (g : Graph) (x y d : Nat) := walk g x y [x] d

def narrow (g : Graph) (past active : List Nat) : List Nat → Bool
  | [] => active.length == 3
  | x::xs =>
    let next := (active ++ adj g x).eraseDups.filter fun y => y != x && !past.contains y
    next.length ≤ 6 && narrow g (x::past) next xs

def verify (t : Graph × List Nat × List Nat) : Bool :=
  let (g, seq, starts) := t
  let vs := List.range g.length
  let internal := vs.drop 3
  seq.length == internal.length && internal.all (fun x => seq.contains x) && narrow g [] [] seq &&
  (vs.all fun x =>
    let row := adj g x
    row.eraseDups == row &&
    (if x < 3 then row.length == 1 && row.all (fun y => y ≥ 3) else row.length ≥ 3) &&
    row.all fun y => y < g.length && y != x && (adj g y).contains x &&
      ([3,7,15].all fun d => !paths g x y d)) &&
  (internal.all fun x => internal.all fun y =>
    x ≥ y || (adj g x).contains y || [3,7,15].any (paths g x y)) &&
  starts.length == 3 &&
  ([(0,1),(0,2),(1,2)].zip starts).all fun ((x,y),lo) =>
    (List.range g.length).all fun d =>
      paths g x y d == decide (lo ≤ d ∧ d ≤ g.length - 2)

set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
theorem certificate : data.map (fun t => t.1.length - 3) = [1,3,7,7,8,8,15] ∧
    data.all verify = true := by
  decide +kernel
end Catalog
