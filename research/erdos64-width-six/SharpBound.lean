import Std
namespace SharpBound

def graph : List (List Nat) := [[1, 31, 36], [0, 3, 36], [3, 34, 50], [1, 2, 35], [27, 36, 55], [10, 28, 29], [14, 17, 40], [15, 16, 41], [19, 29, 40], [18, 28, 41], [5, 30, 46], [31, 35, 47], [21, 38, 40], [22, 39, 41], [6, 15, 17], [7, 14, 16], [7, 15, 18], [6, 14, 19], [9, 16, 28], [8, 17, 29], [27, 37, 46], [12, 32, 38], [13, 33, 39], [32, 45, 48], [33, 44, 49], [26, 44, 50], [25, 45, 50], [4, 20, 46], [5, 9, 18], [5, 8, 19], [10, 37, 47], [0, 11, 35], [21, 23, 48], [22, 24, 49], [2, 44, 45], [3, 11, 31], [0, 1, 4], [20, 30, 47], [12, 21, 42], [13, 22, 43], [6, 8, 12], [7, 9, 13], [38, 48, 93], [39, 49, 94], [24, 25, 34], [23, 26, 34], [10, 20, 27], [11, 30, 37], [23, 32, 42], [24, 33, 43], [2, 25, 26], [52, 82, 87], [51, 54, 87], [54, 85, 101], [52, 53, 86], [4, 78, 87], [61, 79, 80], [65, 68, 91], [66, 67, 92], [70, 80, 91], [69, 79, 92], [56, 81, 97], [82, 86, 98], [72, 89, 91], [73, 90, 92], [57, 66, 68], [58, 65, 67], [58, 66, 69], [57, 65, 70], [60, 67, 79], [59, 68, 80], [78, 88, 97], [63, 83, 89], [64, 84, 90], [83, 96, 99], [84, 95, 100], [77, 95, 101], [76, 96, 101], [55, 71, 97], [56, 60, 69], [56, 59, 70], [61, 88, 98], [51, 62, 86], [72, 74, 99], [73, 75, 100], [53, 95, 96], [54, 62, 82], [51, 52, 55], [71, 81, 98], [63, 72, 93], [64, 73, 94], [57, 59, 63], [58, 60, 64], [42, 89, 99], [43, 90, 100], [75, 76, 85], [74, 77, 85], [61, 71, 78], [62, 81, 88], [74, 83, 93], [75, 84, 94], [53, 76, 77]]
def order : List Nat := [18, 9, 16, 7, 28, 15, 14, 17, 19, 29, 8, 6, 41, 13, 39, 22, 33, 49, 40, 12, 38, 21, 32, 48, 24, 23, 45, 44, 26, 25, 50, 34, 5, 10, 30, 37, 46, 20, 47, 2, 11, 35, 31, 27, 36, 1, 0, 3, 4, 42, 43, 87, 52, 55, 51, 86, 82, 54, 62, 78, 71, 88, 98, 81, 97, 61, 53, 101, 76, 77, 85, 96, 95, 99, 74, 83, 93, 89, 72, 63, 100, 75, 84, 94, 90, 73, 64, 91, 80, 59, 70, 68, 57, 65, 56, 58, 66, 92, 69, 60, 67, 79]
def witness : List Nat := [0, 1, 3, 2, 34, 44, 24, 33, 22, 13, 39, 43, 94, 90, 64, 73, 84, 75, 95, 76, 77, 96, 85, 53, 54, 86, 82, 51, 87, 55, 4, 36]
def adj (i : Nat) := graph[i]?.getD []
def vertices := List.range 102

def cubic : Bool := vertices.all fun x =>
  let row := adj x
  row.length == 3 && row.eraseDups.length == 3 &&
    row.all (fun y => y < 102 && x != y && (adj y).contains x)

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
def valid32 := witness.eraseDups.length == 32 &&
  (witness.zip (witness.tail ++ [0])).all (fun t => (adj t.1).contains t.2)

set_option maxRecDepth 10000
set_option maxHeartbeats 100000000
theorem certificate : graph.length = 102 ∧ cubic = true ∧ order.length = 102 ∧
    vertices.all (fun x => order.contains x) = true ∧ small [] [] order = true ∧
    witness.length = 32 ∧ valid32 = true ∧ hasCycle 16 = false ∧ hasCycle 4 = false ∧ hasCycle 8 = false := by
  decide +kernel
end SharpBound
