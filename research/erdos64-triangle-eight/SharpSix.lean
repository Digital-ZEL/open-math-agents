import Std
namespace SharpSix

def graph : List (List Nat) := [[1, 10, 24], [0, 4, 22], [4, 13, 21], [4, 18, 24], [1, 2, 3], [8, 14, 20], [16, 20, 24], [9, 11, 20], [5, 18, 19], [7, 12, 19], [0, 21, 23], [7, 14, 15], [9, 17, 22], [2, 17, 38], [5, 11, 17], [11, 21, 22], [6, 19, 23], [12, 13, 14], [3, 8, 23], [8, 9, 16], [5, 6, 7], [2, 10, 15], [1, 12, 15], [10, 16, 18], [0, 3, 6], [26, 35, 49], [25, 29, 47], [29, 38, 46], [29, 43, 49], [26, 27, 28], [33, 39, 45], [41, 45, 49], [34, 36, 45], [30, 43, 44], [32, 37, 44], [25, 46, 48], [32, 39, 40], [34, 42, 47], [13, 27, 42], [30, 36, 42], [36, 46, 47], [31, 44, 48], [37, 38, 39], [28, 33, 48], [33, 34, 41], [30, 31, 32], [27, 35, 40], [26, 37, 40], [35, 41, 43], [25, 28, 31]]
def order : List Nat := [23, 20, 16, 8, 19, 18, 7, 5, 14, 9, 12, 11, 15, 10, 24, 22, 21, 17, 6, 4, 3, 2, 1, 0, 13, 29, 38, 27, 26, 49, 25, 46, 40, 47, 37, 42, 39, 36, 28, 34, 33, 44, 45, 32, 30, 31, 48, 41, 43, 35]
def witness : List Nat := [0,24,3,18,8,19,16,6,20,5,14,17,13,2,4,1]
def adj (i : Nat) := graph[i]?.getD []
def vertices := List.range 50

def cubic : Bool := vertices.all fun x =>
  let row := adj x
  row.length == 3 && row.eraseDups.length == 3 &&
    row.all (fun y => y < 50 && x != y && (adj y).contains x)

def step (s : List Nat) (x : Nat) : List Nat :=
  ((s ++ adj x).eraseDups).filter (fun y => y != x)

def small (past : List Nat) (active : List Nat) : List Nat → Bool
  | [] => active.isEmpty
  | x::xs =>
    let next := (step active x).filter (fun y => !past.contains y)
    next.length ≤ 6 && small (x::past) next xs

def closed (s x : Nat) (visited : List Nat) : Nat → Bool
  | 0 => (adj x).contains s
  | d+1 => (adj x).any (fun y =>
    s < y && !visited.contains y && closed s y (y::visited) d)

def hasCycle (k : Nat) := vertices.any fun x => closed x x [x] (k-1)
def valid16 := witness.eraseDups.length == 16 &&
  (witness.zip (witness.tail ++ [0])).all (fun t => (adj t.1).contains t.2)

set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
theorem certificate : graph.length = 50 ∧ cubic = true ∧ order.length = 50 ∧
    vertices.all (fun x => order.contains x) = true ∧ small [] [] order = true ∧
    witness.length = 16 ∧ valid16 = true ∧ hasCycle 3 = false ∧ hasCycle 4 = false ∧ hasCycle 8 = false := by
  decide +kernel
end SharpSix
