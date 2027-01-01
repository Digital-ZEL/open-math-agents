import Std
namespace WidthFive

def graph : List (List Nat) := [
 [1,2,6],[0,2,4],[0,1,20],[4,5,6],[3,5,1],[4,3,27],[0,3,13],
 [8,9,13],[7,9,11],[7,8,16],[11,12,13],[10,12,8],[11,10,23],[7,10,6],
 [15,16,20],[14,16,18],[14,15,9],[18,19,20],[17,19,15],[18,17,26],[14,17,2],
 [22,23,27],[21,23,25],[21,22,12],[25,26,27],[24,26,22],[25,24,19],[21,24,5]]

def order : List Nat := [0,1,2,4,3,5,6,13,7,8,9,10,11,12,16,14,15,20,17,18,19,23,21,22,25,24,26,27]
def witness : List Nat := [0,1,2,20,14,15,18,17,19,26,25,24,27,5,3,6]
def adj (i : Nat) := graph[i]?.getD []
def vertices := List.range 28

def cubic : Bool := vertices.all fun x =>
  let row := adj x
  row.length == 3 && row.eraseDups.length == 3 &&
    row.all (fun y => y < 28 && x != y && (adj y).contains x)

def step (s : List Nat) (x : Nat) : List Nat :=
  ((s ++ adj x).eraseDups).filter (fun y => y != x)

def small (past : List Nat) (active : List Nat) : List Nat → Bool
  | [] => active.isEmpty
  | x::xs =>
    let next := (step active x).filter (fun y => !past.contains y)
    next.length ≤ 5 && small (x::past) next xs

def closed (s x : Nat) (visited : List Nat) : Nat → Bool
  | 0 => (adj x).contains s
  | d+1 => (adj x).any (fun y =>
    s < y && !visited.contains y && closed s y (y::visited) d)

def hasCycle (k : Nat) := vertices.any fun x => closed x x [x] (k-1)
def valid16 := witness.eraseDups.length == 16 &&
  (witness.zip (witness.tail ++ [0])).all (fun t => (adj t.1).contains t.2)

set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
theorem certificate : graph.length = 28 ∧ cubic = true ∧ order.length = 28 ∧
    vertices.all (fun x => order.contains x) = true ∧ small [] [] order = true ∧
    witness.length = 16 ∧ valid16 = true ∧ hasCycle 4 = false ∧ hasCycle 8 = false := by
  decide +kernel
end WidthFive
