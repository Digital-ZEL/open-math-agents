namespace NineSites

def options : List (List Nat) := [[1],[2],[4],[3,5]]

def safe (b : List Nat) : List (List Nat) → Nat → Bool
  | [], _ => true
  | a :: rest, d =>
    b.all (fun x => a.all (fun y => !([4,8,16].contains (x+y+d)))) &&
    safe b rest (d+1)

def existsWord (choices : List (List Nat)) : Nat → List (List Nat) → Bool
  | 0, _ => true
  | n+1, prev => choices.any (fun b => safe b prev 1 && existsWord choices n (b::prev))

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
theorem certificate : existsWord options 9 [] = false ∧ existsWord options 8 [] = true ∧
    existsWord [[1],[2]] 5 [] = false := by
  decide

end NineSites
#print axioms NineSites.certificate
