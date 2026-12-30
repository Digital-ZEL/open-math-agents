namespace Routes
def A : List (List Nat) := [[3,8],[4,7]]
def B : List Nat := [2,9]
def E : List Nat := [4,5,6,7]
def G : List Nat := [3,4,5,6,7]
def Y : List Nat := [5,6]
def endings : List (List Nat) := [B,[3,8],[4,7],Y,E]

def shift (s : Nat) (xs : List Nat) : Nat :=
  xs.foldl (fun t x => t ||| (s <<< x)) 0
def sums (xs : List (List Nat)) : Nat := xs.foldl shift 1
def hit (s : Nat) : Bool := [4,8,16,32,64,128].any (fun x => s.testBit x)
def words : Nat → Bool → List (List (List Nat))
  | 0, _ => [[]]
  | n+1, first => (if first then A else [B]).flatMap fun x =>
    (words n (!first)).map (fun w => x :: w)

def exception (w : List (List Nat)) (e g : Nat) (y : List Nat) : Bool :=
  y == Y && ((w == [] && e == 1 && g == 0) ||
    (w == [B] && e+g == 1) || (w == [[4,7]] && e == 2 && g == 0))

def test (w : List (List Nat)) : Bool :=
  (List.range (w.length+2)).all fun e =>
    (List.range 6).all fun g =>
      let s := sums (w ++ List.replicate e E ++ List.replicate g G)
      endings.all fun y =>
        (e+g == 0 && (y != E || w.isEmpty)) ||
        (hit (shift s y) != exception w e g y)

set_option maxRecDepth 16384
set_option maxHeartbeats 24000000
theorem certificate :
    ((List.range 6).all fun n => (words n true ++ words n false).all test) = true ∧
    hit (sums [E,B]) = true ∧
    hit (sums [E,Y,[4,7]]) = true ∧
    hit (sums [E,Y,Y]) = true ∧
    hit (sums [B,B,E,E,Y]) = true ∧
    hit (sums [[3,8],B,E,E,Y]) = true ∧
    ((List.range 6).all fun i => (sums [E,[3,8],B]).testBit (14+i)) = true := by
  decide +kernel
end Routes
#print axioms Routes.certificate
