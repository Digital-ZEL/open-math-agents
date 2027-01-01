import Std
namespace TriangleEight

def graph : List (List Nat) := [[17], [10], [11], [23], [15], [26], [28], [16], [11, 22, 24], [16, 20, 24], [1, 21, 27], [2, 8, 20], [18, 28, 30], [21, 24, 29], [16, 22, 29], [4, 19, 30], [7, 9, 14], [0, 20, 26], [12, 25, 27], [15, 28, 31], [9, 11, 17], [10, 13, 25], [8, 14, 26], [3, 30, 31], [8, 9, 13], [18, 21, 31], [5, 17, 22], [10, 18, 29], [6, 12, 19], [13, 14, 27], [12, 15, 23], [19, 23, 25]]
def order : List Nat := [31, 30, 19, 12, 25, 18, 27, 21, 29, 28, 13, 24, 22, 14, 9, 8, 20, 26, 23, 17, 16, 15, 11, 10]
def adj (i : Nat) := graph[i]?.getD []
def vertices := List.range 32
def valid : Bool := vertices.all fun x =>
  let row := adj x
  row.eraseDups.length == row.length &&
    row.all (fun y => y < 32 && x != y && (adj y).contains x && (x >= 8 || y >= 8)) &&
    (if x < 8 then !row.isEmpty else row.length >= 3)
def step (s : List Nat) (x : Nat) : List Nat :=
  ((s ++ adj x).eraseDups).filter (fun y => y != x)

def small (past : List Nat) (active : List Nat) : List Nat → Bool
  | [] => active.length == 8
  | x::xs =>
    let next := (step active x).filter (fun y => !past.contains y)
    next.length ≤ 8 && small (x::past) next xs

def closed (s x : Nat) (visited : List Nat) : Nat → Bool
  | 0 => (adj x).contains s
  | d+1 => (adj x).any (fun y =>
    s < y && !visited.contains y && closed s y (y::visited) d)

def hasCycle (k : Nat) := vertices.any fun x => closed x x [x] (k-1)

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem certificate : graph.length = 32 ∧ valid = true ∧ order.length = 24 ∧
    order.eraseDups.length = 24 ∧ order.all (fun x => 8 ≤ x && x < 32) = true ∧
    small [] [] order = true ∧ hasCycle 3 = false ∧ hasCycle 4 = false ∧
    hasCycle 8 = false ∧ hasCycle 16 = false := by
  decide +kernel
end TriangleEight
