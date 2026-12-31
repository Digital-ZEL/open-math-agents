namespace Phase48

-- One row per retained state of weight 24, using its two full sets.
def pairs : List (List Nat × List Nat) := [
  ([2, 6, 7, 9, 10, 11, 12, 13, 19, 21, 22, 24, 25, 26, 27, 28, 29], [4, 5, 11, 12, 14, 15, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]),
  ([4, 5, 11, 12, 14, 15, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26], [2, 6, 7, 9, 10, 11, 12, 13, 19, 21, 22, 24, 25, 26, 27, 28, 29]),
  ([5, 6, 8, 9, 10, 11, 12, 18, 20, 21, 23, 24, 25, 26, 27, 28, 31], [5, 6, 9, 12, 13, 15, 16, 18, 19, 20, 21, 22, 23, 24, 26, 27]),
  ([5, 6, 8, 9, 11, 12, 15, 18, 19, 21, 22, 23, 24, 25, 26, 27, 28], [5, 7, 8, 10, 11, 14, 17, 18, 20, 21, 22, 23, 24, 25, 26, 27]),
  ([5, 6, 9, 12, 13, 15, 16, 18, 19, 20, 21, 22, 23, 24, 26, 27], [5, 6, 8, 9, 10, 11, 12, 18, 20, 21, 23, 24, 25, 26, 27, 28, 31]),
  ([5, 7, 8, 10, 11, 14, 17, 18, 20, 21, 22, 23, 24, 25, 26, 27], [5, 6, 8, 9, 11, 12, 15, 18, 19, 21, 22, 23, 24, 25, 26, 27, 28])
]

def hit (A : List Nat) (offset : Nat) : Bool :=
  A.any fun x => A.any fun y =>
    let t := (x+y+offset)%96
    t == 32 || t == 64

def covers (s : List Nat × List Nat) (p : Nat) : Bool :=
  hit s.1 (2*p) || hit s.2 (144-2*p)

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
theorem certificate :
    pairs.length = 6 ∧
    pairs.all (fun s => (List.range 48).all (covers s)) = true ∧
    covers ([1],[1]) 0 = false := by
  decide +kernel
end Phase48
#print axioms Phase48.certificate
